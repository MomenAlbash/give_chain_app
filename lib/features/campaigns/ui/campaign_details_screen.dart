import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:give_chain_app/core/theming/colors.dart';
import 'package:give_chain_app/core/theming/styles.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';

class CampaignDetailsScreen extends StatelessWidget {
  const CampaignDetailsScreen({super.key, required this.campaign});
  final CampaignDataSummaryModel campaign;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // صورة الحملة الخلفية
                  Container(
                    height: 280,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(
                          '${campaign.imageUrl ?? ''}',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                    // تدرج ظلي داكن أسفل الصورة ليظهر النص الأبيض بوضوح
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 40.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          campaign.isTrusted
                              ? Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF008955),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'حملة موثوقة',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                )
                              : const SizedBox.shrink(),
                          const SizedBox(height: 8),
                          // عنوان الحملة الرئيسي
                          Directionality(
                            textDirection: TextDirection.rtl,
                            child: Text(
                              '${campaign.campaignName}',
                              style: AppTextStyles.font24BlackBold.copyWith(
                                color: Colors.white,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: -90,
                    left: 24,
                    right: 24,
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              // إحصائية المتبرعين

                              // المبلغ المجموع
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  const Text(
                                    'المبلغ المتبقي',
                                    style: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 11,
                                    ),
                                  ),
                                  Text(
                                    '${campaign.targetAmount - campaign.collectedAmount} ر.س',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                      color: AppColorsManger.mainColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // نسبة وتفاصيل الـ Progress Bar
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'الهدف: ${campaign.targetAmount} ر.س',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                              Text(
                                '%تم جمع ${((campaign.collectedAmount / (campaign.targetAmount == 0 ? 1 : campaign.targetAmount)) * 100).toStringAsFixed(0)}',
                                style: AppTextStyles.font12BlackBold.copyWith(
                                  color: AppColorsManger.mainColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value:
                                  campaign.collectedAmount /
                                  (campaign.targetAmount == 0
                                      ? 1
                                      : campaign
                                            .targetAmount), // النسبة الحقيقية 78% بدلاً من القيمة الخاطئة السابقة
                              minHeight: 8,
                              backgroundColor: const Color(0xFFE1EFEE),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                AppColorsManger.mainColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 110),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    BuildSectionHeader(title: 'حول الحملة'),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${campaign.campaignDescription}',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          color: Color(0xFF475569),
                          fontSize: 13,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 5. قسم "أنواع التبرع المتاحة"
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    BuildSectionHeader(title: 'أنواع التبرع المتاحة'),
                    const SizedBox(height: 12),
                    BuildDonationTypeTile(
                      icon: Icons.account_balance_wallet_outlined,
                      title: 'تبرع نقدي',
                      subtitle: 'دعم مالي مباشر للاحتياجات',
                    ),
                    const SizedBox(height: 10),
                    BuildDonationTypeTile(
                      icon: Icons.restaurant_outlined,
                      title: 'طرود غذائية',
                      subtitle: 'توفير حصص غذائية شهرية',
                    ),
                    const SizedBox(height: 10),
                    BuildDonationTypeTile(
                      icon: Icons.dry_cleaning_outlined,
                      title: 'ملابس وكساء',
                      subtitle: 'جمع الملابس الجديدة والمستخدمة',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class BuildSectionHeader extends StatelessWidget {
  const BuildSectionHeader({required this.title, super.key});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
        ),
        const SizedBox(width: 6),
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: const Color(0xFF008955),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class BuildDonationTypeTile extends StatelessWidget {
  const BuildDonationTypeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: const Color(0xFF008955)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_back_ios_new, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
