import 'package:flutter/material.dart';

class ControlButtons extends StatelessWidget {
  final VoidCallback? onLeftButtonPressed;
  final VoidCallback? onMiddleButtonPressed;
  final VoidCallback? onRightButtonPressed;
  final IconData leftIcon;
  final IconData middleIcon;
  final IconData rightIcon;
  final Color? buttonColor;

  const ControlButtons({
    super.key,
    this.onLeftButtonPressed,
    this.onMiddleButtonPressed,
    this.onRightButtonPressed,
    this.leftIcon = Icons.arrow_back_ios_new, // Default icons
    this.middleIcon = Icons.play_arrow,
    this.rightIcon = Icons.arrow_forward_ios,
    this.buttonColor = Colors.orange,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildIconButton(leftIcon, onLeftButtonPressed),
        const SizedBox(width: 16),
        _buildIconButton(middleIcon, onMiddleButtonPressed),
        const SizedBox(width: 16),
        _buildIconButton(rightIcon, onRightButtonPressed),
      ],
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback? onPressed) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.circular(12), // Slightly rounded corners
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: onPressed,
        padding: EdgeInsets.zero, // Remove default padding
      ),
    );
  }
}