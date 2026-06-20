import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';

class LoginHeaderSection extends StatefulWidget {
  const LoginHeaderSection({super.key});

  @override
  State<LoginHeaderSection> createState() => _LoginHeaderSectionState();
}

class _LoginHeaderSectionState extends State<LoginHeaderSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 32),
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Image.asset(
            'assets/images/Container.png',
            color: AppColorsManger.mainColor,
          ),
        ),
        const SizedBox(height: 24),
        Text('تسجيل الدخول', style: AppTextStyles.font30BlackBold),
        const SizedBox(height: 8),
        Text(
          'مرحبًا بعودتك، سجل دخولك للمتابعة',
          style: AppTextStyles.font16GrayRegular,
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}
