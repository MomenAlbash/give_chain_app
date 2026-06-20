import 'package:flutter/material.dart';

class LoginFooterSection extends StatefulWidget {
  const LoginFooterSection({super.key});

  @override
  State<LoginFooterSection> createState() => _LoginFooterSectionState();
}

class _LoginFooterSectionState extends State<LoginFooterSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('ليس لديك حساب؟ ', style: TextStyle(fontSize: 13)),
            GestureDetector(
              onTap: () {
                // TODO: navigate to sign up
              },
              child: const Text(
                'إنشاء حساب جديد',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
