import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/core/widgets/custom_circle_progress_indiacator_widget.dart';
import 'package:give_chain_app/features/cases/logic/cubit/get_cases_data/get_cases_data_cubit.dart';
import 'package:give_chain_app/features/cases/ui/widget/cases_container_widget.dart';
import 'package:go_router/go_router.dart';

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
              return GestureDetector(
                onTap: () {
                  GoRouter.of(context).push(Routes.caseDetailsScreen);
                },
                child: CasesContainerWidget(cases: cases[index]),
              );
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
