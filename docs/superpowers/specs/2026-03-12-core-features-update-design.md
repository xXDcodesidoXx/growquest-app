# Design Spec: GrowQuest Core Features Update (Profile, XP, Activities, Stats, Social)

Comprehensive update to improve user identity, data persistence, and social interaction in the GrowQuest app.

## 1. Profile Setup Flow & Identity

### Goal
Ensure every user has a complete profile (username, display name, avatar) before using the app.

### Components
- **Setup Screen (`/setup-profile`)**:
    - Stepped UI (or single scrollable form) to collect profile info.
    - **Avatar Picker**: Grid of 12 premium preset avatars + option to pick from gallery (`image_picker`).
    - **Username Validation**: Check Firestore `users` collection for duplicates.
- **Router Logic**:
    - Update `AppRoutes` and `GoRouter` redirect logic to check if a local profile exists.
    - If authenticated but no profile: redirect to `/setup-profile`.

### Data Flow
1. User authenticates (Google/Email).
2. Router redirects to `/setup-profile`.
3. User completes setup.
4. App saves to local Drift `Profile` table.
5. App creates/updates document in Firestore `users/{uid}`.

## 2. Monthly XP Reset & History

### Goal
Implement automated monthly resets and capture historical data for statistics and user motivation.

### Logic
- **Trigger**: Detected on app start or background-to-foreground transition when current month != `profile.currentMonthYear`.
- **Monthly Summary Modal**:
    - High-quality bottom sheet showing previous month's stats (Total XP, Level Reached, Streaks).
    - "New Month Started" animation.
- **Data Migration**:
    - Move current `monthlyXp` and related stats to `MonthlyHistory` table.
    - Reset `monthlyXp` to 0 and update `currentMonthYear`.

## 3. Activities Management (CRUD)

### Goal
Finish the TODOs for editing and deleting activities.

### Implementation
- **Edit**: Re-purpose `AddActivitySheet` for editing existing activities.
- **Soft Delete**:
    - Add `isDeleted` (boolean) field to `Activities` table.
    - Update `activitiesDao` queries to exclude deleted activities.
    - Ensures past `ActivityLogs` remain valid for statistics.

## 4. Real Stats Data & Monthly History

### Goal
Replace placeholder charts with real user data from local SQLite database.

### Integration
- **Weekly Bar Chart**: Use `activityLogsDao` to fetch logs for the last 7 days.
- **Monthly Accumulated XP Chart**:
    - Fetch all logs for the current month.
    - Pre-calculate cumulative XP sum for each day to create a rising line.
- **Monthly History Screen**:
    - Scrollable list in Stats screen reading from `MonthlyHistory` table.
    - Display month name, year, and total XP earned.

## 5. Social Integration (Firestore)

### Goal
Make the social tab functional for finding and sharing with friends.

### Features
- **Friend Search**:
    - Search by exact Friend Code (`HABT-XXXX`).
    - Search by partial Username matching using Firestore queries.
- **Friend Code Sharing**:
    - Use `share_plus` to open native share sheet with formatted message & code.
    - Clipboard fallback.
- **Feed (Partial)**:
    - Display mock activity feed but structure the data model to fetch from a `social_feed` collection in the future.

## 6. Premium Animations & Micro-interactions

### Goal
Enhance the "feel" of the app through smooth visual feedback.

### Key Animations
- **XP Bar**:
    - Fluid progress transition using `TweenAnimationBuilder`.
    - **Gold Pulse**: Emit a glow effect from the bar when gaining XP.
    - **Level Up**: Particle explosion effect and smooth wrap-around to 0 progress.
- **Activity Feedback**:
    - **Success Check**: Button transforms into a checkmark icon.
    - **XP Float**: "Floating text" animation (`+50 XP`) that rises from the activity card and fades out.

## Testing Strategy
- **Manual**:
    - Test setup flow with new accounts.
    - Force system date change to verify monthly reset.
    - Verify charts reflect manual activity logging immediately.
- **Automated**:
    - Unit tests for XP calculation and Level conversion.
    - DAOs tests for soft deletion correctly filtering queries.
