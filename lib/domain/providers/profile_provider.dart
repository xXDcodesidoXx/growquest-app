import 'dart:io';
import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/local/app_database.dart';
import '../../core/constants/xp_constants.dart';
import 'database_provider.dart';
import 'auth_provider.dart';

final profileProvider = StreamProvider<ProfileData?>((ref) {
  final db = ref.watch(databaseProvider);
  return db.profileDao.watchProfile();
});

final currentLevelProvider = Provider<int>((ref) {
  final profile = ref.watch(profileProvider).valueOrNull;
  if (profile == null) return 1;
  return XpConstants.levelFromXp(profile.totalXpLifetime);
});

final xpProgressProvider = Provider<({int current, int required, double percent})>((ref) {
  final profile = ref.watch(profileProvider).valueOrNull;
  if (profile == null) return (current: 0, required: 100, percent: 0.0);

  final totalXp = profile.totalXpLifetime;
  final level = XpConstants.levelFromXp(totalXp);
  final xpAtStart = XpConstants.xpAtLevelStart(level);
  final xpNeeded = XpConstants.xpToNextLevel(level);
  final xpInLevel = totalXp - xpAtStart;
  final percent = (xpInLevel / xpNeeded).clamp(0.0, 1.0);

  return (current: xpInLevel, required: xpNeeded, percent: percent);
});

final profileServiceProvider = Provider<ProfileService>((ref) {
  final db = ref.watch(databaseProvider);
  final auth = ref.watch(firebaseAuthProvider);
  return ProfileService(db, auth);
});

class ProfileService {
  final AppDatabase _db;
  final FirebaseAuth _auth;
  final _firestore = FirebaseFirestore.instance;
  final _storage = FirebaseStorage.instance;

  ProfileService(this._db, this._auth);

  Future<bool> hasProfile() async {
    final profile = await _db.profileDao.getProfile();
    return profile != null;
  }

  /// Checks if a username is already taken in the cloud database
  Future<bool> isUsernameAvailable(String username) async {
    if (username.length < 3) return false;
    final query = await _firestore
        .collection('usernames')
        .doc(username.toLowerCase())
        .get();
    return !query.exists;
  }

  Future<void> createProfile({
    required String username,
    required String displayName,
    String? avatarUrl,
  }) async {
    final user = _auth.currentUser;
    if (user == null) throw Exception('No authenticated user');

    String finalAvatarUrl = avatarUrl ?? '';
    
    // If it's a local file, upload it to Storage
    if (avatarUrl != null && File(avatarUrl).existsSync()) {
      final ref = _storage.ref().child('avatars/${user.uid}.jpg');
      await ref.putFile(File(avatarUrl));
      finalAvatarUrl = await ref.getDownloadURL();
    }

    final friendCode = _generateFriendCode();
    final now = DateTime.now();
    final currentMonthYear = now.year * 100 + now.month;

    final profileCompanion = ProfileCompanion.insert(
      username: username.toLowerCase(),
      displayName: Value(displayName),
      avatarUrl: Value(finalAvatarUrl),
      friendCode: friendCode,
      currentMonthYear: currentMonthYear,
    );

    // 1. Save locally
    await _db.profileDao.createProfile(profileCompanion);

    // 2. Save to Cloud Firestore
    await _firestore.collection('users').doc(user.uid).set({
      'username': username.toLowerCase(),
      'displayName': displayName,
      'avatarUrl': finalAvatarUrl,
      'friendCode': friendCode,
      'totalXp': 0,
      'globalStreak': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });

    // 3. Reserve the username
    await _firestore.collection('usernames').doc(username.toLowerCase()).set({
      'uid': user.uid,
    });
  }

  /// Synchronizes the cloud profile with the local database
  Future<void> syncProfile() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final cloudDoc = await _firestore.collection('users').doc(user.uid).get();
    if (!cloudDoc.exists) return;

    final data = cloudDoc.data()!;
    final localDoc = await _db.profileDao.getProfile();

    final profileCompanion = ProfileCompanion.insert(
      username: data['username'] as String,
      displayName: Value(data['displayName'] as String),
      avatarUrl: Value(data['avatarUrl'] as String?),
      friendCode: data['friendCode'] as String,
      totalXpLifetime: Value(data['totalXp'] as int? ?? 0),
      globalStreak: Value(data['globalStreak'] as int? ?? 0),
      currentMonthYear: DateTime.now().year * 100 + DateTime.now().month,
    );

    if (localDoc == null) {
      await _db.profileDao.createProfile(profileCompanion);
    } else {
      await _db.profileDao.updateProfile(profileCompanion.copyWith(id: Value(localDoc.id)));
    }
  }

  String _generateFriendCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rand = DateTime.now().millisecondsSinceEpoch;
    final code = StringBuffer('GQ-');
    for (int i = 0; i < 4; i++) {
      code.write(chars[(rand >> (i * 2)) % chars.length]);
    }
    return code.toString();
  }
}

final monthlyResetProvider = FutureProvider<void>((ref) async {
  final db = ref.watch(databaseProvider);
  final profile = await db.profileDao.getProfile();
  if (profile == null) return;

  final now = DateTime.now();
  final currentMonthYear = now.year * 100 + now.month;
  if (profile.currentMonthYear != currentMonthYear) {
    await db.profileDao.saveCurrentMonthToHistory();
    await db.profileDao.resetMonthlyXp(currentMonthYear);
  }
});
