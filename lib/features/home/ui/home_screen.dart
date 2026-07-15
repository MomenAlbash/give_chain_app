import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/home/data/repo/home_repo.dart';
import '../logic/cubit/cubit/home_cubit_cubit.dart';
import 'widget/home_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(HomeRepo(ApiService())),
      child: const Scaffold(
        backgroundColor: Color(0xFFE1EFEE),
        body: SafeArea(child: HomeBody()),
      ),
    );
  }
}
