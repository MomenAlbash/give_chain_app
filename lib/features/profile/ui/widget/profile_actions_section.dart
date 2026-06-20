import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';

class ProfileActionsSection extends StatelessWidget {
  const ProfileActionsSection({super.key});

  Widget _actionTile(IconData icon, String title) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: AppColorsManger.morelighterGray,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: AppColorsManger.mainColor, size: 20),
      ),
      title: Text(title, style: AppTextStyles.font16GrayRegular),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 18,
        color: Colors.black26,
      ),
      onTap: () {},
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
        children: [
          _actionTile(Icons.edit, 'تعديل الملف الشخصي'),
          const Divider(),
          _actionTile(Icons.lock, 'تغيير كلمة المرور'),
          const Divider(),
          _actionTile(Icons.notifications, 'إشعارات التطبيق'),
          const Divider(),
          _actionTile(Icons.help_outline, 'مساعدة و دعم'),
        ],
      ),
    );
  }
}
