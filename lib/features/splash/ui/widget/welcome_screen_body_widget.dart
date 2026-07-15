import 'package:flutter/material.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/custom_button_widget.dart';
import 'package:go_router/go_router.dart';

import 'badge_widget.dart';

class WelcomScreenBodyWidget extends StatelessWidget {
  const WelcomScreenBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFF2F7F5), Color(0xFFFFFFFF)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 8),
              Image.asset('assets/images/Container.png', width: 90, height: 90),
              const SizedBox(height: 16),
              Text('GiveChain', style: AppTextStyles.font28GreenBold),
              const SizedBox(height: 12),
              Text(
                'مرحبًا بك في جيف تشين',
                style: AppTextStyles.font24BlackBold,
              ),

              const SizedBox(height: 8),
              Text(
                'بوابتك للعطاء الموثوق والشفافية التامة\nعبر البلوكشين',
                style: AppTextStyles.font18BlackMedium,
              ),
              const SizedBox(height: 145),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const BadgeWidget(
                    icon: Icons.verified,
                    text: 'موثوق بالكامل',
                  ),
                  const SizedBox(width: 12),
                  const BadgeWidget(
                    icon: Icons.visibility,
                    text: 'شفافية مالية',
                  ),
                ],
              ),
              const SizedBox(height: 36),
              CustomButtonWidget(
                buttonText: 'إنشاء حساب',
                onPressed: () {
                  // TODO: navigate to sign up
                },
                textColor: Colors.white,
                backgroundColor: const Color(0xFF904D00),
                borderRadius: 24,
                buttonHeight: 68,
              ),
              const SizedBox(height: 12),
              CustomButtonWidget(
                buttonText: 'تسجيل الدخول',
                onPressed: () {
                  GoRouter.of(context).pushReplacement(Routes.loginScreen);
                },
                textColor: const Color(0xFF2E7D32),
                backgroundColor: Colors.white,
                borderRadius: 24,
                buttonHeight: 68,
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  'بالاستمرار، أنت توافق على شروط الخدمة وسياسة الخصوصية',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.black45),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
