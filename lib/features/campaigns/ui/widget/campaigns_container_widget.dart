import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/custom_button_widget.dart';
import 'package:give_chain_app/core/widgets/cached_network_image_widget.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';

class CampaignsContainerWidget extends StatelessWidget {
  final CampaignDataSummaryModel campaign;

  const CampaignsContainerWidget({super.key, required this.campaign});

  @override
  Widget build(BuildContext context) {
    final progressPercentage = campaign.targetAmount > 0
        ? (campaign.collectedAmount.toDouble() /
                  campaign.targetAmount.toDouble() *
                  100)
              .clamp(0.0, 100.0)
        : 0.0;

    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: CachedNetworkImageWidget(
              imageUrl: 'assets/images/download.jpg',
              height: 200,
              width: double.infinity,
            ),
          ),

          // Campaign Details
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Campaign Name
                Text(
                  campaign.campaignName,
                  style: AppTextStyles.font24BlackBold,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8),

                // Campaign Description
                Text(
                  campaign.campaignDescription,
                  style: AppTextStyles.font16GrayRegular,
                  textAlign: TextAlign.end,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 16),

                // Progress Bar Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Amount Info
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'المبلغ المجموع',
                          style: AppTextStyles.font14LightGrayRegular.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          '${progressPercentage.toStringAsFixed(0)}%',
                          style: AppTextStyles.font16GrayRegular.copyWith(
                            color: AppColorsManger.mainColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),

                    // Progress Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progressPercentage / 100,
                        minHeight: 8,
                        backgroundColor: Color(0xFFE1EFEE),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColorsManger.mainColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),

                    // Amount Details
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'الهدف: ${campaign.targetAmount} ل.ٍس ',
                          style: AppTextStyles.font14GrayRegular.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),

                        Text(
                          '${campaign.collectedAmount} ل.س ',
                          style: AppTextStyles.font14GrayRegular.copyWith(
                            color: AppColorsManger.mainColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 24),
                CustomButtonWidget(
                  buttonWidth: double.infinity,
                  textColor: Colors.white,
                  onPressed: () {},
                  backgroundColor: Color(0xFF904D00),
                  buttonText: 'تبرع الأن',
                  borderRadius: 16,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
