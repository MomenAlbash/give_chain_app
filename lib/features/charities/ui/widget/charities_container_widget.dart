import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:give_chain_app/core/theming/colors.dart';

import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/cached_network_image_widget.dart';
import 'package:give_chain_app/core/widgets/custom_button_widget.dart';
import 'package:give_chain_app/features/charities/data/models/charities_data_summary_model.dart';

class CharitiesContainerWidget extends StatelessWidget {
  final CharitiesDataSummaryModel charity;

  const CharitiesContainerWidget({super.key, required this.charity});

  @override
  Widget build(BuildContext context) {
    final imageUrl = charity.logoUrl.isNotEmpty
        ? charity.logoUrl
        : 'https://via.placeholder.com/600x240.png?text=No+Image';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: CachedNetworkImageWidget(
              imageUrl: imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  charity.name,
                  style: AppTextStyles.font24BlackBold,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${charity.city}, ${charity.country}',
                      style: AppTextStyles.font16GrayRegular,
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.location_on, color: Colors.black, size: 16),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  charity.description,
                  style: AppTextStyles.font16GrayRegular,
                  textAlign: TextAlign.end,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: CustomButtonWidget(
                        buttonText: 'استعرض الجمعية',
                        icon: Icons.arrow_forward,

                        onPressed: () {},
                        borderRadius: 16,
                        textColor: AppColorsManger.mainColor,
                        backgroundColor: Color(0xFFDDE4E6),
                      ),
                    ),

                    charity.categories.isNotEmpty
                        ? Expanded(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: charity.categories
                                    .map(
                                      (category) => Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColorsManger.mainColor
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          category.name,
                                          style: AppTextStyles
                                              .font14LightGrayRegular
                                              .copyWith(
                                                color:
                                                    AppColorsManger.mainColor,
                                              ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                              ),
                            ),
                          )
                        : Expanded(flex: 1, child: SizedBox()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
