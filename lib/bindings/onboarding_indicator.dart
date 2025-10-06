import 'package:flutter/material.dart';

class OnboardingIndicator extends StatelessWidget {
  final bool isActive;
  const OnboardingIndicator({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 6),
      height: 12,
      width: isActive ? 50 : 20,
      decoration: BoxDecoration(
        color: isActive ? Colors.orange : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(100),
      ),
    );
  }
}
