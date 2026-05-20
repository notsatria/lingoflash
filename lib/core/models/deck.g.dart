// GENERATED CODE - hand-written TypeAdapter (no build_runner)
part of 'deck.dart';

class DeckAdapter extends TypeAdapter<Deck> {
  @override
  final int typeId = 1;

  @override
  Deck read(BinaryReader reader) {
    return Deck(
      id: reader.readString(),
      title: reader.readString(),
      category: reader.readString(),
      description: reader.readString(),
      totalCards: reader.readInt(),
      masteredCards: reader.readInt(),
      isCustom: reader.readBool(),
    );
  }

  @override
  void write(BinaryWriter writer, Deck obj) {
    writer
      ..writeString(obj.id)
      ..writeString(obj.title)
      ..writeString(obj.category)
      ..writeString(obj.description)
      ..writeInt(obj.totalCards)
      ..writeInt(obj.masteredCards)
      ..writeBool(obj.isCustom);
  }
}
