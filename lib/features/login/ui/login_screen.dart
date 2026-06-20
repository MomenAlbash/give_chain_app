import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/login/data/repo/login_repo.dart';
import 'package:give_chain_app/features/login/logic/cubit/cubit/login_cubit_cubit.dart';
import 'widgets/login_body.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(LoginRepo(ApiService())),
      child: const Scaffold(
        backgroundColor: Color(0xFFE1EFEE),
        body: LoginBody()),
    );
  }
}
