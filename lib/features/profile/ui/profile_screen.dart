import 'package:flutter/material.dart';
import 'package:give_chain_app/features/profile/ui/widget/profile_body_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ProfileBodyWidget(),
    );
  }
}