import 'package:flutter/material.dart';
import 'package:give_chain_app/core/router/routes.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/features/cases/data/models/cases_data_summary_model.dart';
import 'package:give_chain_app/features/cases/ui/widget/cases_container_widget.dart';
import 'package:go_router/go_router.dart';

class HomeRecentCasesSection extends StatelessWidget {
  const HomeRecentCasesSection({super.key, required this.recentCases});

  final List<CasesDataSummaryModel> recentCases;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('حالات حرجة', style: AppTextStyles.font18BlackBold),
              TextButton(
                onPressed: () {
                  GoRouter.of(context).push(Routes.casesScreen);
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
          recentCases.isEmpty
              ? Text('لا توجد حالات حرجة')
              : SizedBox(
                  height: 370,
                  child: ListView.builder(
                    itemCount: recentCases.length,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(left: 16.0),
                      child: CasesContainerWidget(cases: recentCases[index]),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
