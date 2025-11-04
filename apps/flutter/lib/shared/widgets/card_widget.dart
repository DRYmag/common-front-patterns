import 'package:flutter/material.dart';

class CardWidget extends StatelessWidget {
  final Widget child;
  final bool isPrimary;
  final VoidCallback? onTap;

  const CardWidget({
    super.key,
    required this.child,
    this.isPrimary = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF65A30D) : Colors.white,
          border: Border.all(
            color: isPrimary ? const Color(0xFF65A30D) : Colors.grey.shade300,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: DefaultTextStyle(
          style: TextStyle(
            color: isPrimary ? Colors.white : Colors.black,
          ),
          child: child,
        ),
      ),
    );
  }
}

