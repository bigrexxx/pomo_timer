import 'package:flutter/material.dart';

class ScorecardWidget extends StatelessWidget {
  final String pomodoros;
  final String focusTime;
  final String breaksTaken;
  final String? userName; // Nullable for the second home screen variation

  const ScorecardWidget({
    super.key,
    required this.pomodoros,
    required this.focusTime,
    required this.breaksTaken,
    this.userName,
  });

  @override
  Widget build(BuildContext context) {
    // Determine the greeting based on the userName
    final greeting = userName != null
        ? 'Welcome Back, $userName!'
        : 'Welcome Back!';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          greeting,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFFE88A40), // Orange-brown color from the image
          ),
        ),
        const SizedBox(height: 20),

        // Stats Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Pomodoros completed', pomodoros),
            _buildStatItem('Total Focus', focusTime),
            _buildStatItem('Breaks Taken', breaksTaken),
          ],
        ),
        const SizedBox(height: 20),

        // Button Row
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Placeholder for the small view stats button
            SizedBox(
              height: 35,
              child: ElevatedButton(
                onPressed: () => print('View stats pressed'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE88A40), // Orange color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  minimumSize: Size.zero, // Use minimal size
                ),
                child: const Text(
                  'View all stats',
                  style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}