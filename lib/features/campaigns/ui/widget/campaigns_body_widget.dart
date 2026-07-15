import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/custom_text_field_widget.dart';
import 'package:give_chain_app/features/campaigns/logic/cubit/get_campaigns/get_campaigns_data_cubit.dart';
import 'package:give_chain_app/features/campaigns/ui/widget/campaigns_container_widget.dart';
import 'package:give_chain_app/features/campaigns/ui/widget/campiagns_body_cubit.dart';

class CampaignsBodyWidget extends StatefulWidget {
  const CampaignsBodyWidget({super.key});

  @override
  State<CampaignsBodyWidget> createState() => _CampaignsBodyWidgetState();
}

class _CampaignsBodyWidgetState extends State<CampaignsBodyWidget> {
  @override
  void initState() {
    super.initState();
    context.read<GetCampaignsDataCubit>().fetchCampaignsData();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          child: Column(
            children: [
              Text(
                'استكشف الحملات النشطة',
                style: AppTextStyles.font30BlackBold,
              ),
              SizedBox(height: 24),
              AppTextFormField(
                filColor: Color(0xFFE2E3E9),
                hintText: ' ....ابحث عن حملة معينة',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'الرجاء إدخال نص للبحث';
                  }
                  return null;
                },
              ),
              SizedBox(height: 24),
              CampiagnsBodyCubit(),
            ],
          ),
        ),
      ),
    );
  }
}
