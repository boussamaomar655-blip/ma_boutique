import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';
import 'home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  final bool connecte = prefs.getBool('connecte') ?? false;

  runApp(MyApp(connecte: connecte));
}

class MyApp extends StatelessWidget {
  final bool connecte;

  const MyApp({
    super.key,
    required this.connecte,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ma Boutique',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
      ),
      home: connecte
          ? const HomePage()
          : const LoginPage(),
    );
  }
}