import 'package:flutter/material.dart';
import 'package:give_chain_app/features/splash/ui/widget/splash_body_widget.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF4FAFD),
      body: SplashBodyWidget());
  }
}
