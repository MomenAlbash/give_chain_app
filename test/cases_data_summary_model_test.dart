import 'package:flutter_test/flutter_test.dart';
import 'package:give_chain_app/features/campaigns/data/models/creator_model.dart';
import 'package:give_chain_app/features/cases/data/models/case_category_model.dart';
import 'package:give_chain_app/features/cases/data/models/cases_data_summary_model.dart';

void main() {
  group('CasesDataSummaryModel', () {
    test('parses creator as a typed object', () {
      final json = {
        'id': 'case-1',
        'charityId': 'charity-1',
        'categoryId': null,
        'category': {
          'id': '3fa85f64-5717-4562-b3fc-2c963f66afa6',
          'name': 'string',
          'iconUrl': 'string',
          'charityCategoryId': '3fa85f64-5717-4562-b3fc-2c963f66afa6',
        },
        'priority': 1,
        'cityId': null,
        'locationDetails': null,
        'title': 'Case title',
        'description': 'Case description',
        'status': 1,
        'publishedAt': '2026-06-28T19:06:49.294382',
        'closedAt': null,
        'closedNotes': null,
        'createdBy': null,
        'createdByUserName': null,
        'creator': {
          'id': '3fa85f64-5717-4562-b3fc-2c963f66afa6',
          'userName': 'string',
          'email': 'string',
          'isCharityUser': true,
        },
        'medias': [],
      };

      final model = CasesDataSummaryModel.fromJson(json);

      expect(model.creator, isA<CreatorModel>());
      expect(model.creator?.id, '3fa85f64-5717-4562-b3fc-2c963f66afa6');
      expect(model.creator?.userName, 'string');
      expect(model.creator?.email, 'string');
      expect(model.creator?.isCharityUser, isTrue);
      expect(model.category, isA<CaseCategoryModel>());
      expect(model.category?.id, '3fa85f64-5717-4562-b3fc-2c963f66afa6');
      expect(model.category?.name, 'string');
      expect(model.category?.iconUrl, 'string');
      expect(model.category?.charityCategoryId, '3fa85f64-5717-4562-b3fc-2c963f66afa6');
    });
  });
}
