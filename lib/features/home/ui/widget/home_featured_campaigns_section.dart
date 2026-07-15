import 'package:flutter/material.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/custom_button_widget.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';
import 'package:go_router/go_router.dart';

class HomeFeaturedCampaignsSection extends StatelessWidget {
  const HomeFeaturedCampaignsSection({required this.campiangs, super.key});
  final List<CampaignDataSummaryModel> campiangs;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Text('حملات موثوقة', style: AppTextStyles.font18BlackBold),
            TextButton(
              onPressed: () {
                GoRouter.of(context).push(Routes.campaignsScreen);
              },
              child: Text(
                'عرض الكل',
                style: AppTextStyles.font14DarkBlueMedium.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _CampaignCard(
          title: campiangs[0].campaignName,
          subtitle: campiangs[0].campaignDescription,
          backgroundColor: Color(0xFFD3F0E2),
          height: 220,
          haveIcon: false,
          haveButton: true,
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _CampaignCard(
                title: campiangs[1].campaignName,
                subtitle: campiangs[1].campaignDescription,
                backgroundColor: Color(0xFFD6F9F8),
                height: 195,
                haveIcon: true,
                borderRadius: 40,
                haveButton: false,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _CampaignCard(
                title: campiangs[2].campaignName,
                subtitle: campiangs[2].campaignDescription,
                backgroundColor: Color(0xFFF6E7D6),
                height: 205,
                haveIcon: true,
                haveButton: false,
                borderRadius: 40,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CampaignCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final double height;
  final bool haveButton;
  final bool haveIcon;
  final double borderRadius;

  const _CampaignCard({
    required this.title,
    required this.haveIcon,
    required this.subtitle,
    this.backgroundColor = Colors.white,
    required this.height,
    this.borderRadius = 24,
    required this.haveButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 24),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (haveIcon)
            Icon(
              Icons.volunteer_activism,
              color: backgroundColor == Colors.white
                  ? Color(0xFF50C878)
                  : Colors.white,
              size: 24,
            ),
          const SizedBox(height: 16),
          Text(
            title,
            style: AppTextStyles.font18BlackBold,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: AppTextStyles.font10GrayRegular,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 16),

          if (haveButton)
            CustomButtonWidget(
              buttonText: 'شارك الأن',

              onPressed: () {},
              backgroundColor: Colors.green,
              textColor: Colors.white,
              buttonWidth: 120,
            ),
        ],
      ),
    );
  }
}
