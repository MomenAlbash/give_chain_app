import 'package:flutter/material.dart';
import 'package:give_chain_app/features/charities/ui/widget/charities_body_widget.dart';

class CharitiesScreen extends StatelessWidget {
  const CharitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CharitiesBodyWidget()));
  }
}
