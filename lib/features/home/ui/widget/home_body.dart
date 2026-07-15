import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/features/home/logic/cubit/cubit/home_cubit_cubit.dart';
import 'package:give_chain_app/features/home/ui/widget/home_body_cubit.dart';
import 'home_header_section.dart';
import 'home_help_section.dart';
import 'home_featured_campaigns_section.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  void initState() {
    super.initState();
    context.read<HomeCubit>().fetchHomeData();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: const [
                HomeHeaderSection(),
                SizedBox(height: 16),
                HomeHelpSection(),
                SizedBox(height: 16),
                HomeBodyCubit(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
