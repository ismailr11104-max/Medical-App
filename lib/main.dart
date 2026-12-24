import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:medical_app/core/services/local_storage_service/shared_preferences.dart';
import 'package:medical_app/core/theme/app_theme.dart';
import 'package:medical_app/feature/splash/splash_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/di/injection_container.dart';
import 'core/helper_functions/on_generate_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await Supabase.initialize(
    url: dotenv.env['SUPABASEURL']!,
    publishableKey: dotenv.env['SUPABASEKEY']!,
  );
  await serviceLocator();
  await PrefsManager().init();
  runApp(
    DevicePreview(
      enabled: true,
      builder: (BuildContext context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      onGenerateRoute: onGenerateRoutes,
      home: SplashPage(),
    );
  }
}
