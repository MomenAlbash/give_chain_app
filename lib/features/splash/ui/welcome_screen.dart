import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/features/splash/ui/widget/welcome_screen_body_widget.dart';
import '../../../core/widgets/custom_button_widget.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:WelcomScreenBodyWidget(), );
  }

}