import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/charities/data/repo/charities_repo.dart';
import 'package:give_chain_app/features/charities/logic/cubit/get_charities_data/get_charities_data_cubit.dart';
import 'package:give_chain_app/features/charities/ui/widget/charities_body_widget.dart';

class CharitiesScreen extends StatelessWidget {
  const CharitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetCharitiesDataCubit(CharitiesRepo(ApiService())),
      child: const Scaffold(
        backgroundColor: Color(0xFFE1EFEE),
        body: CharitiesBodyWidget(),
      ),
    );
  }
}
