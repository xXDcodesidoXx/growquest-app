import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/local/app_database.dart';
import '../../../domain/providers/database_provider.dart';

const _icons = [
  '🎯', '🏃', '📚', '🧘', '🎓', '🥗', '💧', '😴',
  '🎨', '🎵', '💼', '🌿', '🏋️', '🚴', '🤸',
];
const _colors = [
  '#6C63FF', '#FF6B35', '#4FC3F7', '#9C27B0', '#4CAF50',
  '#FFD700', '#03A9F4', '#3F51B5', '#E91E63', '#FF9800',
];

class AddActivitySheet extends ConsumerStatefulWidget {
  final Activity? activity;
  const AddActivitySheet({super.key, this.activity});

  @override
  ConsumerState<AddActivitySheet> createState() => _AddActivitySheetState();
}

class _AddActivitySheetState extends ConsumerState<AddActivitySheet> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  late int _difficulty;
  late String _selectedIcon;
  late String _selectedColor;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.activity?.name ?? '';
    _descController.text = widget.activity?.description ?? '';
    _difficulty = widget.activity?.difficulty ?? 2;
    _selectedIcon = widget.activity?.icon ?? '🎯';
    _selectedColor = widget.activity?.colorHex ?? '#6C63FF';
  }

  // XP is now derived from difficulty
  int get _xpValue => _difficulty * 10;

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Color _difficultyColor(int d) {
    switch (d) {
      case 1:
        return AppColors.diffEasy;
      case 2:
        return AppColors.diffMedium;
      case 3:
        return AppColors.diffHard;
      case 4:
        return AppColors.diffExpert;
      case 5:
        return AppColors.diffLegendary;
      default:
        return AppColors.primary;
    }
  }

  String _difficultyLabel(int d) {
    switch (d) {
      case 1:
        return 'Fácil';
      case 2:
        return 'Normal';
      case 3:
        return 'Difícil';
      case 4:
        return 'Experto';
      case 5:
        return 'Legendario';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.activity != null;
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: AppColors.divider,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            Text(
              isEditing ? 'Editar actividad' : 'Nueva actividad',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),

            // Name field
            _buildTextField(
              controller: _nameController,
              label: 'Nombre *',
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 12),

            // Description field
            _buildTextField(
              controller: _descController,
              label: 'Descripción (opcional)',
              maxLines: 2,
            ),
            const SizedBox(height: 20),

            // Icon picker
            const _SectionLabel(label: 'Icono'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _icons.map((icon) {
                final selected = icon == _selectedIcon;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIcon = icon),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.primary.withValues(alpha: 0.2)
                          : AppColors.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : AppColors.borderSubtle,
                        width: selected ? 2 : 1,
                      ),
                      boxShadow: selected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.3),
                                blurRadius: 8,
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(icon, style: const TextStyle(fontSize: 22)),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),

            // Color picker
            const _SectionLabel(label: 'Color'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _colors.map((hex) {
                final color =
                    Color(int.parse(hex.replaceFirst('#', '0xFF')));
                final selected = hex == _selectedColor;
                return GestureDetector(
                  onTap: () => setState(() => _selectedColor = hex),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: selected ? 40 : 36,
                    height: selected ? 40 : 36,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: selected
                          ? Border.all(color: Colors.white, width: 2.5)
                          : null,
                      boxShadow: selected
                          ? [
                              BoxShadow(
                                color: color.withValues(alpha: 0.5),
                                blurRadius: 10,
                              ),
                            ]
                          : null,
                    ),
                    child: selected
                        ? const Icon(Icons.check,
                            color: Colors.white, size: 18)
                        : null,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Difficulty selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const _SectionLabel(label: 'Dificultad'),
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    color: _difficultyColor(_difficulty),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                  child: Text(_difficultyLabel(_difficulty)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, (i) {
                final level = i + 1;
                final color = _difficultyColor(level);
                final isSelected = _difficulty == level;
                return GestureDetector(
                  onTap: () => setState(() => _difficulty = level),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: isSelected ? 52 : 44,
                    height: isSelected ? 52 : 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected
                          ? color
                          : color.withValues(alpha: 0.15),
                      border: Border.all(
                        color: color,
                        width: isSelected ? 2 : 1,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: color.withValues(alpha: 0.45),
                                blurRadius: 12,
                              ),
                            ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        '$level',
                        style: TextStyle(
                          color: isSelected ? Colors.white : color,
                          fontWeight: FontWeight.w700,
                          fontSize: isSelected ? 20 : 16,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 20),

            // XP preview
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.xpGold.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.xpGold.withValues(alpha: 0.25),
                ),
              ),
              child: Row(
                children: [
                  const Text('⚡', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  const Text(
                    'XP base por registro:',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                  const Spacer(),
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: const TextStyle(
                      color: AppColors.xpGold,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                    child: Text('+$_xpValue XP'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Save button
            GestureDetector(
              onTap: _loading ? null : _save,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 54,
                decoration: BoxDecoration(
                  gradient: _loading
                      ? null
                      : const LinearGradient(
                          colors: [AppColors.primaryDark, AppColors.primary],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                  color: _loading ? AppColors.surfaceVariant : null,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: _loading
                      ? null
                      : [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.4),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                ),
                child: Center(
                  child: _loading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        )
                      : Text(
                          isEditing ? 'Guardar cambios' : 'Crear actividad',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      textCapitalization: textCapitalization,
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.textMuted),
        filled: true,
        fillColor: AppColors.surfaceVariant,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    setState(() => _loading = true);
    try {
      final db = ref.read(databaseProvider);
      
      if (widget.activity != null) {
        // Mode edit
        await db.activitiesDao.updateActivity(ActivitiesCompanion(
          id: Value(widget.activity!.id),
          name: Value(name),
          description: Value(_descController.text.trim().isEmpty
              ? null
              : _descController.text.trim()),
          icon: Value(_selectedIcon),
          colorHex: Value(_selectedColor),
          difficulty: Value(_difficulty),
          xpValue: Value(_xpValue),
        ));
      } else {
        // Mode create
        await db.activitiesDao.insertActivity(ActivitiesCompanion.insert(
          name: name,
          description: Value(_descController.text.trim().isEmpty
              ? null
              : _descController.text.trim()),
          icon: Value(_selectedIcon),
          colorHex: Value(_selectedColor),
          difficulty: Value(_difficulty),
          xpValue: Value(_xpValue),
        ));
      }
      
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }
}

// ---------------------------------------------------------------------------
// Small helper widget
// ---------------------------------------------------------------------------

class _SectionLabel extends StatelessWidget {
  final String label;

  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
