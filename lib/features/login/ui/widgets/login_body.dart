import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:go_router/go_router.dart';
import 'login_header_section.dart';
import 'login_input_section.dart';
import 'login_actions_section.dart';
import 'login_footer_section.dart';
import '../../logic/cubit/cubit/login_cubit_cubit.dart';
import '../../../../core/widgets/show_toast_widget.dart';

class LoginBody extends StatefulWidget {
  const LoginBody({super.key});

  @override
  State<LoginBody> createState() => _LoginBodyState();
}

class _LoginBodyState extends State<LoginBody> {
  late TextEditingController userNameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late GlobalKey<FormState> formKey;
  late AutovalidateMode autovalidateMode;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    formKey = GlobalKey<FormState>();
    autovalidateMode = AutovalidateMode.disabled;
  }

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginCubitState>(
      listener: (context, state) {
        if (state is LoginCubitFailure) {
          ShowToast(message: state.errorMessage, state: toastState.error);
        } else if (state is LoginCubitSuccess) {
          final msg = state.loginResponse.message ?? 'تم تسجيل الدخول بنجاح';
          ShowToast(message: msg, state: toastState.success);
          GoRouter.of(context).pushReplacement(Routes.homeScreen);
        }
      },
      builder: (context, state) {
        final loginCubit = context.read<LoginCubit>();
        final isPasswordVisible = loginCubit.isVisible;
        final isLoading = state is LoginCubitLoading;

        return SafeArea(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: SingleChildScrollView(
              child: Form(
                key: formKey,
                autovalidateMode: autovalidateMode,
                child: Column(
                  children: [
                    const LoginHeaderSection(),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        color: Colors.white,
                      ),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 32,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 32,
                      ),
                      child: Column(
                        children: [
                          LoginInputSection(
                            userNameController: userNameController,
                            emailController: emailController,
                            passwordController: passwordController,
                            loginCubit: loginCubit,
                            isPasswordVisible: isPasswordVisible,
                          ),
                          LoginActionsSection(
                            formKey: formKey,
                            loginCubit: loginCubit,
                            isLoading: isLoading,
                            userNameController: userNameController,
                            emailController: emailController,
                            passwordController: passwordController,
                            onValidationFailed: () {
                              setState(() {
                                autovalidateMode = AutovalidateMode.always;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const LoginFooterSection(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
