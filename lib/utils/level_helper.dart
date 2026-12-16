/// Shared gamification level & achievement progress helpers matching
/// IFTHAR's existing point thresholds and achievement requirements.
class LevelHelper {
  LevelHelper._();

  static String getLevel(int points) {
    if (points >= 500) return 'Ramadan Food Master';
    if (points >= 300) return 'Culinary Adventurer';
    if (points >= 150) return 'Takjil Hunter';
    if (points >= 50) return 'Snack Explorer';
    return 'Takjil Beginner';
  }

  static int getLevelIndex(int points) {
    if (points >= 500) return 5;
    if (points >= 300) return 4;
    if (points >= 150) return 3;
    if (points >= 50) return 2;
    return 1;
  }

  static int getCurrentTarget(int points) {
    if (points >= 500) return 500;
    if (points >= 300) return 300;
    if (points >= 150) return 150;
    if (points >= 50) return 50;
    return 0;
  }

  static int getNextTarget(int points) {
    if (points < 50) return 50;
    if (points < 150) return 150;
    if (points < 300) return 300;
    if (points < 500) return 500;
    return 500;
  }

  static double getProgress(int points) {
    if (points >= 500) return 1.0;

    final currentTarget = getCurrentTarget(points);
    final nextTarget = getNextTarget(points);
    final range = nextTarget - currentTarget;

    if (range <= 0) return 1.0;

    return ((points - currentTarget) / range).clamp(0.0, 1.0);
  }

  /// Mirrors the exact requirements used in `AchievementProvider.checkAchievements`.
  static int getAchievementTarget(String code) {
    switch (code) {
      case 'first_bite':
        return 1;
      case 'sweet_explorer':
        return 5;
      case 'savory_hunter':
        return 10;
      case 'halfway_hunter':
        return 15;
      case 'master_hunter':
        return 30;
      default:
        return 1;
    }
  }
}
