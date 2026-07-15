import 'package:flutter_test/flutter_test.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_list_response_model.dart';

void main() {
  group('CampaignListResponseModel', () {
    test('parses the new nested campaign payload', () {
      final json = {
        'message': null,
        'data': {
          'items': [
            {
              'id': 'c3ffecbf-57de-470b-acd5-fc8a34cc6a5b',
              'charityId': 'bc20f53c-3909-4c89-ad54-4e36b0c6b79e',
              'ownerType': 0,
              'isTrusted': false,
              'campaignName': 'حملة دعم ذوي الإعاقة',
              'campaignDescription':
                  'توفير الأجهزة والمعدات التعويضية لذوي الاحتياجات الخاصة',
              'startDate': '2026-06-28T19:06:49.294382',
              'endDate': null,
              'status': 1,
              'createdBy': null,
              'createdByUserName': null,
              'creator': null,
              'campaignTypeId': '5551749f-78fa-4ebe-a191-d0a4038894c2',
              'campaignType': {
                'id': '5551749f-78fa-4ebe-a191-d0a4038894c2',
                'name': 'إغاثة',
                'description': 'حملات الإغاثة العاجلة في الكوارث',
                'iconUrl':
                    'https://givechain.runasp.net/Images/CampaignTypes/seed_4.jpg',
                'charityCategoryId': null,
              },
              'goalType': null,
              'targetAmount': null,
              'achievedAmount': null,
              'targetQuantity': null,
              'achievedQuantity': null,
              'goalUnit': null,
              'medias': [],
            },
          ],
          'totalCount': 1,
          'page': 1,
          'pageSize': 10,
          'totalPages': 1,
        },
        'errors': null,
        'isSuccess': true,
      };

      final model = CampaignListResponseModel.fromJson(json);

      expect(model.isSuccess, isTrue);
      expect(model.data, isNotNull);
      expect(model.data!.items, hasLength(1));
      expect(model.data!.items.first.campaignName, 'حملة دعم ذوي الإعاقة');
      expect(model.data!.items.first.campaignType?.name, 'إغاثة');
      expect(model.data!.items.first.medias, isEmpty);
      expect(model.data!.items.first.targetAmount, 0.0);
      expect(model.data!.items.first.collectedAmount, 0.0);
    });
  });
}
