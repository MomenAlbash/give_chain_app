import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:give_chain_app/core/widgets/custom_circle_progress_indiacator_widget.dart';
import 'package:give_chain_app/features/home/logic/cubit/cubit/home_cubit_cubit.dart';
import 'package:give_chain_app/features/home/ui/widget/home_featured_campaigns_section.dart';
import 'package:give_chain_app/features/home/ui/widget/home_recent_cases_section.dart';
import 'package:give_chain_app/features/home/ui/widget/home_recent_charities_section.dart';

class HomeBodyCubit extends StatelessWidget {
  const HomeBodyCubit({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeCubitState>(
      builder: (context, state) {
        if (state is HomeCubitLoading) {
          return Center(child: CustomCircleProgressIndiacatorWidget());
        } else if (state is HomeCubitSuccess) {
          final homeData = state.homeResponse.data!;

          return Column(
            children: [
              HomeRecentCasesSection(recentCases: homeData.recentCases!),
              SizedBox(height: 32),
              HomeFeaturedCampaignsSection(
                campiangs: homeData.featuredCampaigns,
              ),
              SizedBox(height: 32),
              HomeRecentCharitiesSection(charities: homeData.recentCharities),
            ],
          );
        } else if (state is HomeCubitFailure) {
          return Center(child: Text('خطأ: ${state.errorMessage}'));
        }
        return SizedBox.shrink();
      },
    );
  }
}
