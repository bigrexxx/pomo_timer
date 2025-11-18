import 'package:flutter/material.dart';
import 'package:pomo_timer/pages/home.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  final Color backgroundColor = const Color(0xFFFAEBE6);
  final Color orangeColor = const Color(0xFFF99D79);
  final Color darkTextColor = const Color(0xFF635654);
  final Color lightOrange = const Color(0xFFFDD4BD);

  String selectedSegment = 'Today';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: darkTextColor),
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => Homescreen()),
          ),
        ),
        title: Text(
          'Your Stats',
          style: TextStyle(
            fontFamily: 'YourPixelFont',
            fontSize: 24,
            color: orangeColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildSegmentedControl(),
            const SizedBox(height: 30),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              switchInCurve: Curves.easeIn,
              switchOutCurve: Curves.easeOut,
              child: _buildStatsView(selectedSegment),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Segmented Control ----------------
  Widget _buildSegmentedControl() {
    final segments = ['Today', 'This Week', 'This Month'];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: darkTextColor.withOpacity(0.1), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: segments.map((text) {
          final bool isSelected = selectedSegment == text;
          return GestureDetector(
            onTap: () {
              if (selectedSegment != text) {
                setState(() {
                  selectedSegment = text;
                });
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? orangeColor : Colors.transparent,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                text,
                style: TextStyle(
                  color: isSelected ? Colors.white : lightOrange,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 14,
                  fontFamily: 'YourPixelFont',
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // ---------------- Animated Stats View ----------------
  Widget _buildStatsView(String segment) {
    final stats = _getStatsFor(segment);

    return Column(
      key: ValueKey(segment),
      children: [
        _buildTopStatsContainer(stats),
        const SizedBox(height: 40),
        _buildFocusRateIndicator(stats),
        const SizedBox(height: 60),
        _buildBottomDetailedStats(stats),
      ],
    );
  }

  // ---------------- Top Stats ----------------
  Widget _buildTopStatsContainer(Map<String, dynamic> stats) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Pomodoros\ncompleted', stats['pomodoros'].toString()),
          _buildStatItem('Total Focus', stats['focus'], isBold: true),
          _buildStatItem('Breaks Taken', stats['breaks'].toString()),
        ],
      ),
    );
  }

  // ---------------- Animated Focus Circle ----------------
  Widget _buildFocusRateIndicator(Map<String, dynamic> stats) {
    final double focusRate = stats['focusRate'] as double;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: focusRate),
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
      builder: (context, animatedRate, child) {
        return SizedBox(
          width: 500, // bigger circle
          height: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: animatedRate / 100,
                strokeWidth: 22,
                backgroundColor: lightOrange.withOpacity(0.4),
                valueColor: AlwaysStoppedAnimation<Color>(orangeColor),
              ),
              Text(
                '${animatedRate.toInt()}% Focus Rate',
                style: TextStyle(
                  fontSize: 20,
                  color: orangeColor,
                  fontFamily: 'YourPixelFont',
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------------- Bottom Stats ----------------
  Widget _buildBottomDetailedStats(Map<String, dynamic> stats) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildStatItem('Uninterrupted\nwork cycle', stats['uninterrupted'].toString()),
        _buildStatItem('Number Of\nPauses', stats['pauses'].toString()),
        _buildStatItem('Number Of\nQuit cycle', stats['quit'].toString()),
      ],
    );
  }

  // ---------------- Shared Stat Item ----------------
  Widget _buildStatItem(String label, String value, {bool isBold = false}) {
    return Column(
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: darkTextColor.withOpacity(0.7),
            fontSize: 12,
            fontFamily: 'YourPixelFont',
          ),
        ),
        const SizedBox(height: 5),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            value,
            key: ValueKey(value),
            style: TextStyle(
              color: darkTextColor,
              fontSize: isBold ? 28 : 24,
              fontWeight: isBold ? FontWeight.w900 : FontWeight.bold,
              fontFamily: 'YourPixelFont',
            ),
          ),
        ),
      ],
    );
  }

  // ---------------- Dummy Data ----------------
  Map<String, dynamic> _getStatsFor(String period) {
    switch (period) {
      case 'This Week':
        return {
          'pomodoros': 28,
          'focus': '14h 30min',
          'breaks': 18,
          'focusRate': 67.0,
          'uninterrupted': 12,
          'pauses': 8,
          'quit': 3,
        };
      case 'This Month':
        return {
          'pomodoros': 120,
          'focus': '60h 15min',
          'breaks': 75,
          'focusRate': 72.0,
          'uninterrupted': 48,
          'pauses': 25,
          'quit': 9,
        };
      default: // Today
        return {
          'pomodoros': 4,
          'focus': '2h 0min',
          'breaks': 3,
          'focusRate': 53.0,
          'uninterrupted': 4,
          'pauses': 4,
          'quit': 1,
        };
    }
  }
}
