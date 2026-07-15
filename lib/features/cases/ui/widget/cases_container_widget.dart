import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/cached_network_image_widget.dart';
import 'package:give_chain_app/core/widgets/custom_button_widget.dart';
import 'package:give_chain_app/features/cases/data/models/cases_data_summary_model.dart';

class CasesContainerWidget extends StatelessWidget {
  const CasesContainerWidget({super.key, required this.cases});
  final CasesDataSummaryModel cases;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(16),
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
              imageUrl: '${cases.imageUrl}',
              height: 160,
              width: double.infinity,
            ),
          ),
          SizedBox(height: 16),
          // Campaign Details
          Text(
            cases.title,
            style: AppTextStyles.font16BlackBold,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 8),

          // Campaign Description
          Text(
            cases.description,
            style: AppTextStyles.font16GrayRegular,
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 16),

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
    );
  }
}
