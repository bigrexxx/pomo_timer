import 'package:flutter/material.dart';
import 'package:pomo_timer/pages/ActivePage.dart';
import 'package:pomo_timer/pages/home.dart';

class EndSessionConfirmationScreen extends StatelessWidget {
  const EndSessionConfirmationScreen({super.key});

  // Theme colors
  final Color backgroundColor = const Color(0xFFFAEBE6);
  final Color orangeColor = const Color(0xFFF99D79);
  final Color redColor = const Color(0xFFE56969);
  final Color darkTextColor = const Color(0xFF635654);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                'Are You Sure You Want To End Your Session?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'YourPixelFont',
                  fontSize: 18,
                  height: 1.5,
                  color: orangeColor,
                ),
              ),
            ),

            const SizedBox(height: 50),

            // Pixel character
            _buildCryingPixelCharacter(),

            const SizedBox(height: 80),

            // Continue button
            _buildActionButton(
              'Continue',
              orangeColor,
              orangeColor,
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => Activepage()),
                );
              },
            ),

            const SizedBox(height: 20),

            // Quit button
            _buildActionButton(
              'Quit',
              redColor,
              redColor,
              onTap: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => Homescreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable pixel-style action button
  Widget _buildActionButton(
      String text,
      Color fillColor,
      Color shadowColor, {
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        height: 60,
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: shadowColor.withOpacity(0.8),
            width: 3,
          ),
          boxShadow: [
            BoxShadow(
              color: shadowColor.withOpacity(0.9),
              offset: const Offset(4, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'YourPixelFont',
            ),
          ),
        ),
      ),
    );
  }

  /// Pixel character image container
  Widget _buildCryingPixelCharacter() {
    return Container(
      width: 120,
      height: 140,
      decoration: BoxDecoration(
        color: darkTextColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Image.asset(
          'images/endsesion.png',
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
