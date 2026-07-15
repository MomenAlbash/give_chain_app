import 'package:flutter_test/flutter_test.dart';
import 'package:give_chain_app/features/cases/data/models/cases_list_response_model.dart';

void main() {
  group('CasesListResponseModel', () {
    test('parses the new nested cases payload', () {
      final json = {
        'message': null,
        'data': {
          'items': [
            {
              'id': '45438dae-7865-4764-8fa1-5341f16b79a2',
              'charityId': 'bc20f53c-3909-4c89-ad54-4e36b0c6b79e',
              'categoryId': null,
              'category': null,
              'priority': 0,
              'cityId': null,
              'locationDetails': null,
              'title': 'شخص من ذوي الإعاقة يحتاج كرسياً',
              'description': 'شاب مُعاق يحتاج إلى كرسي متحرك كهربائي',
              'status': 0,
              'publishedAt': '2026-06-28T19:06:48.710602',
              'closedAt': null,
              'closedNotes': null,
              'createdBy': null,
              'createdByUserName': null,
              'creator': null,
              'medias': [
                {
                  'id': 'ffa2ca18-a23a-44b7-a3d9-eea6c76a0692',
                  'ownerType': 1,
                  'ownerId': '45438dae-7865-4764-8fa1-5341f16b79a2',
                  'url': 'https://givechain.runasp.net/Media/Case/seed_4.jpg',
                  'mediaType': 1,
                  'isPrimary': true,
                  'uploadedAt': '2026-06-28T19:06:52.9203653',
                },
              ],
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

      final model = CasesListResponseModel.fromJson(json);

      expect(model.isSuccess, isTrue);
      expect(model.data, isNotNull);
      expect(model.data!.items, hasLength(1));
      expect(model.data!.items.first.title, 'شخص من ذوي الإعاقة يحتاج كرسياً');
      expect(
        model.data!.items.first.description,
        'شاب مُعاق يحتاج إلى كرسي متحرك كهربائي',
      );
      expect(
        model.data!.items.first.imageUrl,
        'https://givechain.runasp.net/Media/Case/seed_4.jpg',
      );
      expect(model.data!.items.first.priority, 0);
      expect(model.data!.items.first.status, 0);
      expect(model.data!.items.first.publishedAt.year, 2026);
    });
  });
}
