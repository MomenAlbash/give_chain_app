import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'profile_header_section.dart';
import 'profile_summary_section.dart';
import 'profile_personal_info_section.dart';
import 'profile_account_info_section.dart';
import 'profile_actions_section.dart';

class ProfileBodyWidget extends StatelessWidget {
  const ProfileBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: .end,
          children: [
            ProfileHeaderSection(),
            ProfileSummarySection(),
            SizedBox(height: 16),
            ProfilePersonalInfoSection(),
            SizedBox(height: 16),
            ProfileAccountInfoSection(),
            SizedBox(height: 16),
            ProfileActionsSection(),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
