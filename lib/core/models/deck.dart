import 'package:hive/hive.dart';

part 'deck.g.dart';

@HiveType(typeId: 1)
class Deck extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String title;

  @HiveField(2)
  late String category; // travel, business, culinary, general

  @HiveField(3)
  late String description;

  @HiveField(4)
  late int totalCards;

  @HiveField(5)
  late int masteredCards;

  @HiveField(6)
  late bool isCustom;

  Deck({
    required this.id,
    required this.title,
    required this.category,
    this.description = '',
    this.totalCards = 0,
    this.masteredCards = 0,
    this.isCustom = false,
  });

  double get masteryPercent =>
      totalCards == 0 ? 0 : masteredCards / totalCards;
}
