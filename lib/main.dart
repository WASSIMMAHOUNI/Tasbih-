import 'package:flutter/material.dart';
import 'home.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() async {
  // 1. Ensure the binding is initialized before doing async work
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // 2. Keep the splash screen on-screen until we tell it to leave
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // 3. Initialize Hive and Open Box
  await Hive.initFlutter();
  await Hive.openBox('tasbihBox');

  // 4. Run the app
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _initialization();
  }

  void _initialization() async {
    // Here you can add any extra loading time if needed (e.g., 1-2 seconds)
    // or simply remove the splash immediately since Hive is already open.
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tasbih Tracker',
      theme: ThemeData(
        // Tip: Since your splash is dark green, consider matching your theme
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D3B2E)),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}