import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:synapse/config/theme.dart';
import 'package:synapse/firebase_options.dart';
import 'package:synapse/providers/auth_provider.dart';
import 'package:synapse/providers/chat_provider.dart';
import 'package:synapse/providers/settings_provider.dart';
import 'package:synapse/providers/theme_provider.dart';
import 'package:synapse/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool firebaseReady = false;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseReady = true;
  } catch (e) {
    debugPrint('Firebase init failed (running in demo mode): $e');
  }

  final themeProvider = ThemeProvider();
  await themeProvider.init();

  final settingsProvider = SettingsProvider();
  await settingsProvider.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeProvider),
        ChangeNotifierProvider.value(value: settingsProvider),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(firebaseReady)..checkAuthState(),
        ),
        ChangeNotifierProxyProvider<SettingsProvider, ChatProvider>(
          create: (ctx) => ChatProvider(ctx.read<SettingsProvider>()),
          update: (_, settings, prev) => prev ?? ChatProvider(settings),
        ),
      ],
      child: const SynapseApp(),
    ),
  );
}

class SynapseApp extends StatelessWidget {
  const SynapseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Synapse',
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,
      theme: SynapseTheme.light.copyWith(
        textTheme: GoogleFonts.interTextTheme(SynapseTheme.light.textTheme),
      ),
      darkTheme: SynapseTheme.dark.copyWith(
        textTheme: GoogleFonts.interTextTheme(SynapseTheme.dark.textTheme),
      ),
      home: const SplashScreen(),
    );
  }
}