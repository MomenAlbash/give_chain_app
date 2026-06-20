import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import '../../../../core/widgets/custom_button_widget.dart';
import '../../data/models/login_request_model.dart';
import '../../logic/cubit/cubit/login_cubit_cubit.dart';

class LoginActionsSection extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final LoginCubit loginCubit;
  final bool isLoading;
  final TextEditingController userNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final VoidCallback onValidationFailed;

  const LoginActionsSection({
    super.key,
    required this.formKey,
    required this.loginCubit,
    required this.isLoading,
    required this.userNameController,
    required this.emailController,
    required this.passwordController,
    required this.onValidationFailed,
  });

  @override
  State<LoginActionsSection> createState() => _LoginActionsSectionState();
}

class _LoginActionsSectionState extends State<LoginActionsSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Checkbox(value: false, onChanged: (value) {}),
                const Text('تذكر هذا الجهاز', style: TextStyle(fontSize: 13)),
              ],
            ),
            GestureDetector(
              onTap: () {
                // TODO: navigate to forgot password
              },
              child: const Text(
                'هل نسيت كلمة المرور؟',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColorsManger.mainColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (widget.isLoading)
          const SizedBox(
            width: double.infinity,
            height: 54,
            child: Center(
              child: CircularProgressIndicator(color: Color(0xFF2E7D32)),
            ),
          )
        else
          CustomButtonWidget(
            buttonText: 'تسجيل الدخول',
            onPressed: () {
              if (widget.formKey.currentState!.validate()) {
                widget.loginCubit.userLogin(
                  loginRequestBody: LoginRequestModel(
                    username: widget.userNameController.text.trim(),
                    email: widget.emailController.text.trim(),
                    password: widget.passwordController.text,
                  ),
                );
              } else {
                widget.onValidationFailed();
              }
            },
            textColor: Colors.white,
            backgroundColor: AppColorsManger.mainColor,
            borderRadius: 12,
            buttonHeight: 54,
          ),
        const SizedBox(height: 16),
      ],
    );
  }
}
