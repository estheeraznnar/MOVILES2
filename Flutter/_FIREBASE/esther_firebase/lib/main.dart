import 'package:esther_firebase/proveder/auth_provider.dart';
import 'package:esther_firebase/screens/home_screen.dart';
import 'package:esther_firebase/screens/login_screen.dart';
import 'package:esther_firebase/screens/register_screen.dart';
import 'package:esther_firebase/screens/wrapper.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // FIREBASE - ANALYTICS
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  // Me creo un evento con Analytics
  await analytics.logEvent(
    name: "super_prueba",
    parameters: {'timestamp': DateTime.now().toIso8601String()},
  );

  // CRASHLYTICS - Forzamos un error para mostrarlo en el panel
  //FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  //FirebaseCrashlytics.instance.crash();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => AuthProvider())],
      child: MaterialApp(
        title: 'Firebase App',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/' :(context) => WrapperScreen(),
          '/login' :(context) => LoginScreen(),
          '/home' :(context) => HomeScreen(),
          '/register' :(context) => RegisterScreen()
        },
      ),
    );
  }
}
