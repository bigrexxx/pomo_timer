import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pomo_timer/pages/home.dart'; // Assuming you have a HomePage widget here

// --- Constants and Enums ---
enum SessionType {
  work,
  shortBreak,
  longBreak,
}

const int workDuration = 25 * 60;
const int shortBreakDuration = 5 * 60;
const int longBreakDuration = 15 * 60;
const int pomodorosBeforeLongBreak = 4;

// Custom colors for pixel aesthetic
const Color primaryOrange = Color(0xFFF99D79);
const Color backgroundLight = Color(0xFFFAEBE6);
const Color secondaryGreen = Color(0xFF90DB83);
const Color darkText = Color(0xFF635654);

void main() {
  runApp(const PomodoroApp());
}

class PomodoroApp extends StatelessWidget {
  const PomodoroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pixel Pomodoro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'monospace',
        primarySwatch: Colors.deepOrange,
        scaffoldBackgroundColor: backgroundLight,
        useMaterial3: false,
      ),
      home: const WelcomeSplashPage(),
    );
  }
}

// --- Welcome Splash Page ---
class WelcomeSplashPage extends StatefulWidget {
  const WelcomeSplashPage({super.key});

  @override
  State<WelcomeSplashPage> createState() => _WelcomeSplashPageState();
}

class _WelcomeSplashPageState extends State<WelcomeSplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();

    // --- BOUNCE ANIMATION SETUP ---
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _bounceAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );

    _controller.forward(); // Start animation

    // Navigate to HomePage after 3 seconds
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const Homescreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Make layout responsive
    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = screenWidth * 0.25; // 25% of screen width
    final spacing = screenWidth * 0.1;

    return Scaffold(
      backgroundColor: backgroundLight,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ScaleTransition(
              scale: _bounceAnimation,
              child: _buildPixelOrange(iconSize),
            ),
            SizedBox(height: spacing),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'ORANGE',
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  letterSpacing: 8,
                  color: primaryOrange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                'POMODORO',
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  letterSpacing: 8,
                  color: secondaryGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPixelOrange(double size) {
    // Replace this with your Image.asset() when ready
    return Container(
      width: size,
      height: size * 0.75,
      decoration: BoxDecoration(
        color: primaryOrange,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: darkText.withOpacity(0.4),
            offset: const Offset(5, 5),
            blurRadius: 8,
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: size * 0.5,
          height: size * 0.5,
          decoration: BoxDecoration(
            color: backgroundLight,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
