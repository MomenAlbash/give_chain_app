import 'package:flutter/material.dart';
import '../../../../core/helper/regex_helper.dart';
import '../../../../core/widgets/custom_text_field_widget.dart';
import '../../logic/cubit/cubit/login_cubit_cubit.dart';

class LoginInputSection extends StatefulWidget {
  final TextEditingController userNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final LoginCubit loginCubit;
  final bool isPasswordVisible;

  const LoginInputSection({
    super.key,
    required this.userNameController,
    required this.emailController,
    required this.passwordController,
    required this.loginCubit,
    required this.isPasswordVisible,
  });

  @override
  State<LoginInputSection> createState() => _LoginInputSectionState();
}

class _LoginInputSectionState extends State<LoginInputSection> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextFormField(
          textField: 'اسم المستخدم',
          hintText: 'ادخل هنا...',
          controller: widget.userNameController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'يرجى إدخال اسم المستخدم';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        AppTextFormField(
          textField: 'البريد الإلكتروني',
          hintText: 'ادخل هنا...',
          controller: widget.emailController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'يرجى إدخال البريد الإلكتروني';
            }
            if (!RegexHelper.isValidEmail(value)) {
              return 'البريد الإلكتروني غير صحيح';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),
        AppTextFormField(
          textField: 'كلمة المرور',
          hintText: 'ادخل هنا...',
          controller: widget.passwordController,
          isObscureText: !widget.isPasswordVisible,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'يرجى إدخال كلمة المرور';
            }
            if (value.length < 6) {
              return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
            }
            return null;
          },
          suffixIcon: GestureDetector(
            onTap: () {
              widget.loginCubit.changeVisiblePassword();
            },
            child: Icon(
              widget.isPasswordVisible
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: Colors.grey,
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
