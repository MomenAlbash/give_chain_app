import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';

class ProfileSummarySection extends StatelessWidget {
  const ProfileSummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: .end,
        children: [
          Text('ملخص الأثر', style: AppTextStyles.font20BlackBold),
          SizedBox(height: 16),
          Row(
            children: [
              _buildStatCard(
                title: 'ساعات التطوع',
                colorContainerWidget: Color(0xFFCFFCF7),
                value: '10',
                iconOrImage: Icon(Icons.watch_later_sharp, color: Colors.black),
              ),
              SizedBox(width: 16),
              _buildStatCard(
                title: 'إجمالي التبرعات',
                value: '1,250 ,',
                iconOrImage: Image(
                  image: AssetImage('assets/images/Icon (2).png'),
                ),
                colorContainerWidget: Color(0xFFCBEFD7),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _buildStatCard extends StatelessWidget {
  const _buildStatCard({
    required this.iconOrImage,
    required this.title,
    required this.value,
    required this.colorContainerWidget,
    super.key,
  });
  final String value;
  final String title;
  final Widget iconOrImage;
  final Color colorContainerWidget;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColorsManger.moreLightGray),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: colorContainerWidget,
                borderRadius: BorderRadius.circular(25),
              ),
              child: iconOrImage,
            ),
            const SizedBox(height: 12),

            Text(title, style: AppTextStyles.font14GrayRegular),
            const SizedBox(height: 6),
            Text(
              value,
              style: AppTextStyles.font24BlackBold.copyWith(
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
