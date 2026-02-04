
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:hive_ce_flutter/hive_ce_flutter.dart';


import 'di.dart';
import 'firebase_options.dart';
import 'infrastructure/repositories/settings_repository_impl.dart';
import 'my_app.dart';
import 'presentation/shared/usage_dialogs/usage_dialogs.dart';

// -----------------------------------------------------
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  if (kDebugMode) {
    if (Platform.isAndroid) {
      await FirebaseAuth.instance.useAuthEmulator('10.0.2.2', 9099);
    } else {
      await FirebaseAuth.instance.useAuthEmulator('localhost', 9099);
    }
  }


  await Hive.initFlutter();
  // Hive.registerAdapter(FavoriteTypeAdapter());
  // Hive.registerAdapter(FavoriteAdapter());
  
  await SettingsRepositoryImpl().init();
  // await SettingsService.delete(AppConst.token);
  // await SettingsService().clearAll();

  UsageDialogs().usagePlatformDialogType = UsagePlatformDialogType.native;

  runApp( dependencyInjection(const MyApp()) );
}
// -----------------------------------------------------
