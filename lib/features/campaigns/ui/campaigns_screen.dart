import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/campaigns/data/repo/campaign_repo.dart';
import 'package:give_chain_app/features/campaigns/logic/cubit/get_campaigns/get_campaigns_data_cubit.dart';
import 'package:give_chain_app/features/campaigns/ui/widget/campaigns_body_widget.dart';

class CampaignsScreen extends StatelessWidget {
  const CampaignsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetCampaignsDataCubit(CampaignRepo(ApiService())),
      child: const Scaffold(
        backgroundColor: Color(0xFFE1EFEE),
        body: CampaignsBodyWidget(),
      ),
    );
  }
}
