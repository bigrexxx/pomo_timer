import 'package:flutter/material.dart';
import 'package:pomo_timer/pages/ActivePage.dart';
import 'package:pomo_timer/pages/CustomTimePage.dart';
import 'package:pomo_timer/pages/CycleSelectionScreen.dart';
import 'package:pomo_timer/pages/StatisticsPage.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen>
    with SingleTickerProviderStateMixin {
  // --- COLORS & STYLE ---
  static const Color _backgroundColor = Color(0xFFFAEBE6);
  static const Color _orangeColor = Color(0xFFF99D79);
  static const Color _darkTextColor = Color(0xFF635654);
  static const String _fontFamily = 'PixelatedFont';

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Subtle bounce animation for the central icon
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOutCubic,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // --- BUILD METHOD ---
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: <Widget>[
              // HEADER
              Text(
                'Welcome Back!',
                style: TextStyle(
                  fontFamily: _fontFamily,
                  fontSize: screenWidth * 0.07,
                  fontWeight: FontWeight.bold,
                  color: _orangeColor,
                ),
              ),

              const SizedBox(height: 30),

              // STATS CONTAINER
              _buildStatsContainer(screenWidth),

              const SizedBox(height: 40),

              // CENTER ANIMATED AREA
              ScaleTransition(
                scale: _scaleAnimation,
                child: _buildImageArea(screenWidth),
              ),

              const SizedBox(height: 50),

              // BUTTONS
              _buildMainButtons(screenWidth),
            ],
          ),
        ),
      ),
    );
  }

  // --- MAIN BUTTONS SECTION ---
  Widget _buildMainButtons(double screenWidth) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const CycleSelectionScreen()),
            );
          },
          child: _buildTimerButton(
            'Preset Timers',
            _orangeColor,
            _darkTextColor,
            isPrimary: true,
            screenWidth: screenWidth,
          ),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const CustomCycleSettingPage()),
            );
          },
          child: _buildTimerButton(
            'Custom Timer',
            _orangeColor.withOpacity(0.6),
            _darkTextColor,
            isPrimary: false,
            screenWidth: screenWidth,
          ),
        ),
      ],
    );
  }

  // --- STATS CONTAINER ---
  Widget _buildStatsContainer(double screenWidth) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _darkTextColor.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          // TOP ROW OF STATS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('Pomodoros\nCompleted', '4'),
              _buildStatItem('Total\nFocus', '2h 0min'),
              _buildStatItem('Breaks\nTaken', '3'),
            ],
          ),
          const SizedBox(height: 20),

          // VIEW STATS BUTTON
          ElevatedButton(
            onPressed: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const StatisticsPage()),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _orangeColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text(
              'View All Stats',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: _fontFamily,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- SINGLE STAT ITEM ---
  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _darkTextColor.withOpacity(0.7),
            fontSize: 13,
            fontFamily: _fontFamily,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            color: _darkTextColor,
            fontSize: 26,
            fontWeight: FontWeight.bold,
            fontFamily: _fontFamily,
          ),
        ),
      ],
    );
  }

  // --- ANIMATED CIRCLE AREA ---
  Widget _buildImageArea(double screenWidth) {
    final size = screenWidth * 0.55;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: _orangeColor.withOpacity(0.3), width: 4),
        color: _orangeColor.withOpacity(0.07),
        boxShadow: [
          BoxShadow(
            color: _orangeColor.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: size * 0.55,
          height: size * 0.55,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _orangeColor.withOpacity(0.4),
          ),
          child: const Icon(
            Icons.play_arrow_rounded,
            color: Colors.white,
            size: 60,
          ),
        ),
      ),
    );
  }

  // --- TIMER BUTTON STYLE ---
  Widget _buildTimerButton(
      String text,
      Color borderColor,
      Color textColor, {
        required bool isPrimary,
        required double screenWidth,
      }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: screenWidth * 0.7,
      height: 70,
      decoration: BoxDecoration(
        color: isPrimary ? _orangeColor : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isPrimary ? _orangeColor.withOpacity(0.9) : borderColor,
          width: 3,
        ),
        boxShadow: [
          BoxShadow(
            color: borderColor.withOpacity(0.9),
            offset: const Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: isPrimary ? Colors.white : textColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: _fontFamily,
          ),
        ),
      ),
    );
  }
}
