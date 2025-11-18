import 'package:flutter/material.dart';

class PixelArtButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final VoidCallback onPressed;
  final bool isSolid; // Solid background vs outline

  const PixelArtButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = Colors.orange,
    this.borderColor = Colors.deepOrange,
    this.textColor = Colors.white,
    this.isSolid = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 200, // Fixed width for consistent look
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: isSolid ? backgroundColor : Colors.transparent,
          borderRadius: BorderRadius.circular(4), // Sharp corners
          border: Border.all(
            color: borderColor,
            width: 4.0, // Thicker border for pixel look
          ),
          boxShadow: isSolid
              ? [
            // Pixel-art shadow effect (shifted bottom-right)
            BoxShadow(
              color: borderColor.withOpacity(0.5),
              offset: const Offset(4, 4),
            ),
          ]
              : null,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isSolid ? textColor : borderColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              // Font highly recommended to match the image style (e.g., a pixel font)
              // fontFamily: 'PixelFont',
            ),
          ),
        ),
      ),
    );
  }
}