import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/surah_provider.dart';
import 'providers/quran_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SurahProvider()),
        ChangeNotifierProvider(create: (_) => QuranProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuraFlutter',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B4242), // Hijau Islami yang adem
          primary: const Color(0xFF1B4242),
          secondary: const Color(0xFF5C8374),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
