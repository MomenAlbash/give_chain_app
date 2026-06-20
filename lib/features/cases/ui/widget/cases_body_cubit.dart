import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/widgets/custom_circle_progress_indiacator_widget.dart';
import 'package:give_chain_app/features/campaigns/logic/cubit/cubit/get_campaigns_data_cubit.dart';
import 'package:give_chain_app/features/campaigns/ui/widget/campaigns_container_widget.dart';
import 'package:give_chain_app/features/cases/logic/cubit/cubit/get_cases_data_cubit.dart';
import 'package:give_chain_app/features/cases/ui/widget/cases_container_widget.dart';

class CasesBodyCubit extends StatelessWidget {
  const CasesBodyCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCasesDataCubit, GetCasesDataState>(
      builder: (context, state) {
        if (state is GetCasesDataLoading) {
          return Center(child: CustomCircleProgressIndiacatorWidget());
        } else if (state is GetCasesDataSuccess) {
          final cases = state.casesListResponseModel.data!.items;
          if (cases.isEmpty) {
            return Center(child: Text('لا توجد حملات متاحة'));
          }
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: cases.length,
            itemBuilder: (context, index) {
              return CasesContainerWidget(cases: cases[index]);
            },
          );
        } else if (state is GetCasesDataFailure) {
          return Center(child: Text('خطأ: ${state.errorMessage}'));
        }
        return SizedBox.shrink();
      },
    );
  }
}
