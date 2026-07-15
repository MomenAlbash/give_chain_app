import 'package:flutter_test/flutter_test.dart';
import 'package:give_chain_app/features/home/data/models/home_response_model.dart';

void main() {
  group('HomeResponseModel', () {
    test('parses featured campaigns, recent charities, and recent cases', () {
      final json = {
        'message': null,
        'data': {
          'featuredCampaigns': [
            {
              'id': 'campaign-1',
              'charityId': 'charity-1',
              'ownerType': 0,
              'isTrusted': false,
              'campaignName': 'Campaign',
              'campaignDescription': 'Description',
              'startDate': '2026-06-28T19:06:49.294382',
              'endDate': null,
              'status': 1,
              'createdBy': null,
              'createdByUserName': null,
              'creator': null,
              'campaignTypeId': null,
              'campaignType': null,
              'goalType': null,
              'targetAmount': null,
              'achievedAmount': null,
              'targetQuantity': null,
              'achievedQuantity': null,
              'goalUnit': null,
              'medias': [],
            },
          ],
          'recentCharities': [
            {
              'id': 'charity-1',
              'name': 'Test Charity',
              'description': 'Helping people',
              'subDomain': 'test',
              'logoUrl': 'https://example.com/logo.png',
              'country': null,
              'city': null,
              'status': 0,
              'date': '2026-06-13T06:57:50.6296114',
              'categories': [],
            },
          ],
          'recentCases': [
            {
              'id': 'case-1',
              'charityId': 'charity-1',
              'categoryId': null,
              'category': null,
              'priority': 0,
              'cityId': null,
              'locationDetails': null,
              'title': 'Case title',
              'description': 'Case description',
              'status': 0,
              'publishedAt': '2026-06-28T19:06:48.710602',
              'closedAt': null,
              'closedNotes': null,
              'createdBy': null,
              'createdByUserName': null,
              'creator': null,
              'medias': [],
            },
          ],
        },
        'errors': null,
        'isSuccess': true,
      };

      final model = HomeResponseModel.fromJson(json);

      expect(model.isSuccess, isTrue);
      expect(model.data, isNotNull);
      expect(model.data!.featuredCampaigns, hasLength(1));
      expect(model.data!.recentCharities, hasLength(1));
      expect(model.data!.recentCases, hasLength(1));
      expect(model.data!.featuredCampaigns.first.campaignName, 'Campaign');
      expect(model.data!.recentCharities.first.name, 'Test Charity');
      expect(model.data!.recentCases.first.title, 'Case title');
    });
  });
}
