import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';

class ProfilePersonalInfoSection extends StatelessWidget {
  const ProfilePersonalInfoSection({super.key});

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.font14GrayRegular),
          Text(value, style: AppTextStyles.font16GrayRegular),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('المعلومات الشخصية', style: AppTextStyles.font18BlackMedium),
          const SizedBox(height: 14),
          _infoRow('تاريخ الميلاد', '13 يونيو 2026'),
          _infoRow('الجنس', 'ذكر'),
          _infoRow('الرقم الوطني', ';saks'),
          _infoRow('الحالة', 'نشط'),
        ],
      ),
    );
  }
}
