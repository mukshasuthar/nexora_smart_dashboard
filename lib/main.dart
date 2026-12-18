import 'package:flutter/material.dart';
import 'package:nexora_smart_dashboard/app/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences? prefs;
  try {
    prefs = await SharedPreferences.getInstance();
  } catch (_) {
  }
  runApp(NexoraApp(prefs: prefs));
}
