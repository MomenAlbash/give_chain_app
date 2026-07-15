import 'package:flutter/material.dart';

class HomeHeaderSection extends StatelessWidget {
  const HomeHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Image.asset(
        'assets/images/Section - Main Banner.png',
        height: 220,
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }
}
