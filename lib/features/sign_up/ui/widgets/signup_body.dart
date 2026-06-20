import 'package:flutter/material.dart';
import '../../../../core/helper/regex_helper.dart';
import '../../../../core/widgets/custom_button_widget.dart';
import '../../../../core/widgets/custom_text_field_widget.dart';

class SignupBody extends StatefulWidget {
  const SignupBody({super.key});

  @override
  State<SignupBody> createState() => _SignupBodyState();
}

class _SignupBodyState extends State<SignupBody> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isPasswordVisible = false;
  bool agreed = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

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
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),
                  const Text(
                    'إنشاء حساب جديد',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'انضم إلى مجتمع العطاء والشفافية الرقمية',
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 18),

                  AppTextFormField(
                    textField: 'الاسم الكامل',
                    hintText: 'ادخل هنا...',
                    controller: nameController,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'يرجى إدخال الاسم الكامل';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  AppTextFormField(
                    textField: 'البريد الإلكتروني',
                    hintText: 'ادخل هنا...',
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'يرجى إدخال البريد الإلكتروني';
                      if (!RegexHelper.isValidEmail(value))
                        return 'البريد الإلكتروني غير صحيح';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  AppTextFormField(
                    textField: 'رقم الهاتف',
                    hintText: 'ادخل هنا...',
                    controller: phoneController,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'يرجى إدخال رقم الهاتف';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  AppTextFormField(
                    textField: 'كلمة المرور',
                    hintText: 'ادخل هنا...',
                    controller: passwordController,
                    isObscureText: !isPasswordVisible,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'يرجى إدخال كلمة المرور';
                      if (value.length < 6)
                        return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                      return null;
                    },
                    suffixIcon: GestureDetector(
                      onTap: () => setState(
                        () => isPasswordVisible = !isPasswordVisible,
                      ),
                      child: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  AppTextFormField(
                    textField: 'تأكيد كلمة المرور',
                    hintText: 'ادخل هنا...',
                    controller: confirmController,
                    isObscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty)
                        return 'يرجى تأكيد كلمة المرور';
                      if (value != passwordController.text)
                        return 'كلمتا المرور غير متطابقتين';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Checkbox(
                        value: agreed,
                        onChanged: (v) => setState(() => agreed = v ?? false),
                      ),
                      const Expanded(
                        child: Text(
                          'بإنشاء الحساب أنت توافق على شروط الاستخدام و سياسة الخصوصية',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  CustomButtonWidget(
                    buttonText: 'إنشاء الحساب',
                    onPressed: () {
                      if (!agreed) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('يرجى الموافقة على الشروط'),
                          ),
                        );
                        return;
                      }
                      if (formKey.currentState!.validate()) {
                        // TODO: handle signup
                      }
                    },
                    textColor: Colors.white,
                    backgroundColor: const Color(0xFFF28B24),
                    borderRadius: 12,
                    buttonHeight: 54,
                  ),
                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('لديك حساب؟ ', style: TextStyle(fontSize: 13)),
                      GestureDetector(
                        onTap: () {
                          // TODO: navigate to login
                        },
                        child: const Text(
                          'تسجيل الدخول',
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
