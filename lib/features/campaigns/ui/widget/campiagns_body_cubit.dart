import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/core/widgets/custom_circle_progress_indiacator_widget.dart';
import 'package:give_chain_app/features/campaigns/logic/cubit/get_campaigns/get_campaigns_data_cubit.dart';
import 'package:give_chain_app/features/campaigns/ui/widget/campaigns_container_widget.dart';
import 'package:go_router/go_router.dart';

class CampiagnsBodyCubit extends StatelessWidget {
  const CampiagnsBodyCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetCampaignsDataCubit, GetCampaignsDataState>(
      builder: (context, state) {
        if (state is GetCampaignsDataLoading) {
          return Center(child: CustomCircleProgressIndiacatorWidget());
        } else if (state is GetCampaignsDataSuccess) {
          final campaigns = state.campaignListResponseModel.data!.items;
          if (campaigns.isEmpty) {
            return Center(child: Text('لا توجد حملات متاحة'));
          }
          return ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: campaigns.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  GoRouter.of(
                    context,
                  ).push(Routes.campaignDetailsScreen, extra: campaigns[index]);
                },
                child: CampaignsContainerWidget(campaign: campaigns[index]),
              );
            },
          );
        } else if (state is GetCampaignsDataFailure) {
          return Center(child: Text('خطأ: ${state.errorMessage}'));
        }
        return SizedBox.shrink();
      },
    );
  }
}
