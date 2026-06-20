import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';

class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Color(0xFFEFFAF3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: .center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColorsManger.moreLightGray,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              size: 36,
              color: AppColorsManger.mainColor,
            ),
          ),
          const SizedBox(width: 16),
          Text(
            'مؤمن باش',
            style: AppTextStyles.font28GreenBold.copyWith(color: Colors.black),
          ),
          const SizedBox(height: 4),
          Text('@momen0943', style: AppTextStyles.font16GreenMedium),
          const SizedBox(height: 12),

          Container(
            width: 120,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: Color(0xFFD6F2DF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisSize: .min,
              children: [
                Text('عضو موثق', style: AppTextStyles.font14DarkBlueMedium),
                SizedBox(width: 8),
                Image.asset('assets/images/Icon.png', width: 16, height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
