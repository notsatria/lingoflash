// GENERATED CODE - hand-written TypeAdapter (no build_runner)
part of 'user_progress.dart';

class UserProgressAdapter extends TypeAdapter<UserProgress> {
  @override
  final int typeId = 2;

  @override
  UserProgress read(BinaryReader reader) {
    return UserProgress(
      currentStreak: reader.readInt(),
      longestStreak: reader.readInt(),
      dailyGoal: reader.readInt(),
      cardsReviewedToday: reader.readInt(),
      totalMastered: reader.readInt(),
      lastStudyDate: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      weeklyReviewCounts: reader.readIntList(),
    );
  }

  @override
  void write(BinaryWriter writer, UserProgress obj) {
    writer
      ..writeInt(obj.currentStreak)
      ..writeInt(obj.longestStreak)
      ..writeInt(obj.dailyGoal)
      ..writeInt(obj.cardsReviewedToday)
      ..writeInt(obj.totalMastered)
      ..writeInt(obj.lastStudyDate.millisecondsSinceEpoch)
      ..writeIntList(obj.weeklyReviewCounts);
  }
}
