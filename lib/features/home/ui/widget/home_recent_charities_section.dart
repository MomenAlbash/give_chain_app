import 'package:flutter/material.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/core/widgets/cached_network_image_widget.dart';
import 'package:give_chain_app/features/charities/data/models/charities_data_summary_model.dart';
import 'package:go_router/go_router.dart';

class HomeRecentCharitiesSection extends StatelessWidget {
  const HomeRecentCharitiesSection({required this.charities, super.key});
  final List<CharitiesDataSummaryModel> charities;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 24, right: 24, bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text('جمعيات متعددة', style: AppTextStyles.font18BlackBold),
              TextButton(
                onPressed: () {
                  GoRouter.of(context).push(Routes.charitiesScreen);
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
          Container(
            height: 100,
            child: ListView.builder(
              itemCount: charities.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: _CharityCard(title: charities[index].name),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CharityCard extends StatelessWidget {
  final String title;

  const _CharityCard({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 80,
          width: 80,

          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: CachedNetworkImageWidget(
            imageUrl: 'assets/images/Icon.png',
            width: double.infinity,
            height: 54,
            fit: BoxFit.cover,
          ),
        ),
        Text(title, style: AppTextStyles.font12BlackBold),
      ],
    );
  }
}
