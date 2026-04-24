import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'splash_page.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://ezaokebvyasmlhctnorm.supabase.co',
    anonKey: 'sb_publishable_-q7UwhQZPuD7QOz8wPWcrQ_Akq-fxuN',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bank Sampah',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3DA9FC),
          primary: const Color(0xFF3DA9FC),
          secondary: const Color(0xFF094067),
          surface: const Color(0xFFFFFFFE),
          background: const Color(0xFFD8EEFE),
        ),
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFD8EEFE),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFFFFFFFE),
          foregroundColor: const Color(0xFF094067),
          elevation: 0,
          titleTextStyle: GoogleFonts.inter(
            color: const Color(0xFF094067),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const SplashPage(),
    );
  }
}

