import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/custom_button_widget.dart';

class HomeHelpSection extends StatelessWidget {
  const HomeHelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'هل تحتاج إلى مساعدة؟',
                  style: AppTextStyles.font20BlackBold,
                ),
                SizedBox(height: 8),
                Text(
                  'نحن هنا لدعمك في العثور على الدعم المناسب أو بدء حملة تبرع جديدة.',
                  style: AppTextStyles.font14GrayRegular,
                ),
                SizedBox(height: 8),
                CustomButtonWidget(
                  textColor: Colors.black,
                  onPressed: () {},
                  backgroundColor: const Color(0xFF50C878),
                  buttonText: 'اطلب المساعدة الأن',
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F8F5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Image.asset(
              'assets/images/Container (2).png',
              width: 40,
              height: 40,
            ),
          ),
        ],
      ),
    );
  }
}
