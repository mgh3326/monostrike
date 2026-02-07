import 'package:flutter/material.dart';
import 'app.dart';
import 'services/sound_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SoundService().init();
  runApp(const App());
}
