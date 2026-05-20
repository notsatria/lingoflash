import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/models/flash_card.dart';
import 'core/models/deck.dart';
import 'core/models/user_progress.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(FlashCardAdapter());
  Hive.registerAdapter(DeckAdapter());
  Hive.registerAdapter(UserProgressAdapter());
  runApp(const LingoFlashApp());
}
