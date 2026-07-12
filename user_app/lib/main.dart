import 'package:flutter/material.dart';

import 'app.dart';
import 'firebase_init.dart';
import 'services/app_settings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseInit.ensureInitialized();
  await AppSettingsController.instance.load();
  runApp(const UserApp());
}
