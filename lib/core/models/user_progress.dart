import 'package:hive/hive.dart';

part 'user_progress.g.dart';

@HiveType(typeId: 2)
class UserProgress extends HiveObject {
  @HiveField(0)
  late int currentStreak;

  @HiveField(1)
  late int longestStreak;

  @HiveField(2)
  late int dailyGoal; // cards per day

  @HiveField(3)
  late int cardsReviewedToday;

  @HiveField(4)
  late int totalMastered;

  @HiveField(5)
  late DateTime lastStudyDate;

  @HiveField(6)
  late List<int> weeklyReviewCounts; // last 7 days

  UserProgress({
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.dailyGoal = 20,
    this.cardsReviewedToday = 0,
    this.totalMastered = 0,
    DateTime? lastStudyDate,
    List<int>? weeklyReviewCounts,
  })  : lastStudyDate = lastStudyDate ?? DateTime.now(),
        weeklyReviewCounts = weeklyReviewCounts ?? List.filled(7, 0);
}
