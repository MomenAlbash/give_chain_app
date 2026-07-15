import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/cases/data/repo/cases_repo.dart';
import 'package:give_chain_app/features/cases/logic/cubit/get_cases_data/get_cases_data_cubit.dart';
import 'package:give_chain_app/features/cases/ui/widget/cases_body_widget.dart';

class CasesScreen extends StatelessWidget {
  const CasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context) => GetCasesDataCubit(CasesRepo(ApiService())),
     child: Scaffold(
      
        backgroundColor: Color(0xFFE1EFEE),
      body: CasesBodyWidget(),
     ));
  }
}
