import 'package:hive/hive.dart';

part 'flash_card.g.dart';

@HiveType(typeId: 0)
class FlashCard extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String deckId;

  @HiveField(2)
  late String front;

  @HiveField(3)
  late String back;

  @HiveField(4)
  late double easeFactor; // SM-2 ease factor, default 2.5

  @HiveField(5)
  late int interval; // days until next review

  @HiveField(6)
  late int repetitions;

  @HiveField(7)
  late DateTime nextReview;

  @HiveField(8)
  late bool isMastered;

  FlashCard({
    required this.id,
    required this.deckId,
    required this.front,
    required this.back,
    this.easeFactor = 2.5,
    this.interval = 1,
    this.repetitions = 0,
    DateTime? nextReview,
    this.isMastered = false,
  }) : nextReview = nextReview ?? DateTime.now();
}
