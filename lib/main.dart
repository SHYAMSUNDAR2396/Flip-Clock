import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'providers/settings_provider.dart';
import 'services/feedback_manager.dart';
import 'screens/clock_screen.dart';
import 'screens/pomodoro_screen.dart';
import 'screens/stopwatch_screen.dart';
import 'widgets/nav_rail.dart';

final settingsProvider = SettingsProvider();

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Keep the app awake
  WakelockPlus.enable();

  settingsProvider.addListener(() {
    FeedbackManager.updateSettings(
      settingsProvider.soundEnabled, 
      settingsProvider.hapticsEnabled
    );
  });

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeRight,
    DeviceOrientation.landscapeLeft,
  ]).then((_) {
    runApp(const FlipClockApp());
  });
}

class FlipClockApp extends StatelessWidget {
  const FlipClockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tactical Flip Clock',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF000000), // Primary black
        cardColor: const Color(0xFF1E1E1E), // Card black
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        textTheme: TextTheme(
          displayLarge: GoogleFonts.plusJakartaSans(
            color: const Color(0xFFE2E2E2),
            fontWeight: FontWeight.w800,
          ),
          labelMedium: GoogleFonts.inter(
            color: const Color(0xFFC6C6C6),
            letterSpacing: 1.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const MainShell(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ClockScreen(),
    const PomodoroScreen(),
    const StopwatchScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          CustomNavRail(
            selectedIndex: _currentIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: _screens,
            ),
          ),
        ],
      ),
    );
  }
}
