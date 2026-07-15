import 'package:flutter_test/flutter_test.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_data_summary_model.dart';

void main() {
  group('CampaignDataSummaryModel', () {
    test('parses creator as a typed object', () {
      final json = {
        'id': 'campaign-1',
        'charityId': 'charity-1',
        'ownerType': 1,
        'isTrusted': true,
        'campaignName': 'Test campaign',
        'campaignDescription': 'Campaign description',
        'startDate': '2026-06-28T19:06:49.294382',
        'endDate': null,
        'status': 1,
        'createdBy': null,
        'createdByUserName': null,
        'creator': {
          'id': '3fa85f64-5717-4562-b3fc-2c963f66afa6',
          'userName': 'string',
          'email': 'string',
          'isCharityUser': true,
        },
        'campaignTypeId': null,
        'campaignType': null,
        'goalType': null,
        'targetAmount': 100.0,
        'achievedAmount': 50.0,
        'targetQuantity': null,
        'achievedQuantity': null,
        'goalUnit': null,
        'medias': [],
      };

      final model = CampaignDataSummaryModel.fromJson(json);

      expect(model.creator, isA<CampaignCreatorModel>());
      expect(model.creator?.id, '3fa85f64-5717-4562-b3fc-2c963f66afa6');
      expect(model.creator?.userName, 'string');
      expect(model.creator?.email, 'string');
      expect(model.creator?.isCharityUser, isTrue);
    });
  });
}
