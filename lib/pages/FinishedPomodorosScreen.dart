import 'package:flutter/material.dart';
import 'dart:async';
import 'package:pomo_timer/pages/home.dart';

class FinishedPomodorosScreen extends StatefulWidget {
  const FinishedPomodorosScreen({super.key});

  @override
  State<FinishedPomodorosScreen> createState() => _FinishedPomodorosScreenState();
}

class _FinishedPomodorosScreenState extends State<FinishedPomodorosScreen>
    with SingleTickerProviderStateMixin {
  double _scale = 0.8;
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Trigger pop-in animation
    Timer(const Duration(milliseconds: 200), () {
      setState(() {
        _scale = 1.0;
        _opacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundColor = Color(0xFFFFEEE4);
    const Color textColor = Color(0xFFE5734A);
    const Color buttonShadowColor = Color(0xFFC76239);

    const TextStyle pixelStyle = TextStyle(
      fontFamily: 'PixelFont', // make sure you have this font in pubspec.yaml
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: textColor,
    );

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: AnimatedScale(
          scale: _scale,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutBack,
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 700),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // --- Header Text ---
                Text(
                  'You Finished All\nPomodoros!',
                  textAlign: TextAlign.center,
                  style: pixelStyle.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 40),

                // --- Pixel Character Image ---
                Image.asset(
                  'images/pixel_girl.png',
                  height: 150,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 60),

                // --- Continue Button ---
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => const Homescreen()),
                    );
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Red pixel-style button
                      Image.asset(
                        'images/red_button.png',
                        height: 100,
                      ),
                      // Text on top
                      Text(
                        'Continue',
                        style: pixelStyle.copyWith(
                          color: Colors.white,
                          fontSize: 24,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
