import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/widgets/custom_circle_progress_indiacator_widget.dart';
import 'package:give_chain_app/features/charities/logic/cubit/get_charities_data/get_charities_data_cubit.dart';
import 'package:give_chain_app/features/charities/ui/widget/charities_container_widget.dart';

class CharitiesBodyCubit extends StatelessWidget {
  const CharitiesBodyCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCharitiesDataCubit, GetCharitiesDataState>(
      builder: (context, state) {
        if (state is GetCharitiesDataLoading) {
          return const Center(child: CustomCircleProgressIndiacatorWidget());
        } else if (state is GetCharitiesDataSuccess) {
          final charities = state.charitiesListResponseModel.data?.items ?? [];
          if (charities.isEmpty) {
            return const Center(child: Text('لا توجد جمعيات متاحة'));
          }
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: charities.length,
            itemBuilder: (context, index) {
              return CharitiesContainerWidget(charity: charities[index]);
            },
          );
        } else if (state is GetCharitiesDataFailure) {
          return Center(child: Text('خطأ: ${state.errorMessage}'));
        }
        return const SizedBox.shrink();
      },
    );
  }
}
