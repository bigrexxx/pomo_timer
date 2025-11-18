import 'package:flutter/material.dart';

class RobotProgressWidget extends StatelessWidget {
  final double progress; // Value from 0.0 to 1.0
  final String time;
  final String imagePath; // Path to the robot image

  const RobotProgressWidget({
    super.key,
    required this.progress,
    required this.time,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 150, // Adjust size as needed
              height: 150,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 8,
                backgroundColor: Colors.orange.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
              ),
            ),
            ClipOval(
              child: Image.asset(
                imagePath,
                width: 100, // Adjust image size inside the circle
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              bottom: 15, // Position time below the image, inside the circle
              child: Text(
                time,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}