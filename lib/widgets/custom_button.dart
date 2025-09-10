import 'package:flutter/material.dart';
import '../core/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // full width
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 22, color: Colors.white),
        label: Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.button.copyWith(fontSize: 16),
            softWrap: true,
            overflow: TextOverflow.visible, // ✅ prevents clipping
          ),
        ),
      ),
    );
  }
}
