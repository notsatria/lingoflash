// GENERATED CODE - hand-written TypeAdapter (no build_runner)
part of 'flash_card.dart';

class FlashCardAdapter extends TypeAdapter<FlashCard> {
  @override
  final int typeId = 0;

  @override
  FlashCard read(BinaryReader reader) {
    return FlashCard(
      id: reader.readString(),
      deckId: reader.readString(),
      front: reader.readString(),
      back: reader.readString(),
      easeFactor: reader.readDouble(),
      interval: reader.readInt(),
      repetitions: reader.readInt(),
      nextReview: DateTime.fromMillisecondsSinceEpoch(reader.readInt()),
      isMastered: reader.readBool(),
    );
  }

  @override
  void write(BinaryWriter writer, FlashCard obj) {
    writer
      ..writeString(obj.id)
      ..writeString(obj.deckId)
      ..writeString(obj.front)
      ..writeString(obj.back)
      ..writeDouble(obj.easeFactor)
      ..writeInt(obj.interval)
      ..writeInt(obj.repetitions)
      ..writeInt(obj.nextReview.millisecondsSinceEpoch)
      ..writeBool(obj.isMastered);
  }
}
