/*{
  "message": null,
  "data": {
    "items": [
      {
        "id": "aa51fead-c7e6-45bb-b729-48901fdc59a5",
        "name": "جمعية ميسي ",
        "description": "البولغا عم الكل ",
        "subDomain": "arg",
        "logoUrl": "taaoown.com/.logo.png",
        "country": "الكويت",
        "city": "الكويت ",
        "status": 0,
        "date": "2026-06-02T21:49:03.7777156"
      },
      {
        "id": "e54d94d3-df30-4b15-b460-9bbf870f1b37",
        "name": "جمعية تعاون",
        "description": "دعم الكل",
        "subDomain": "sss",
        "logoUrl": "taaoown.com/.logo.png",
        "country": "السعودية",
        "city": "جدة",
        "status": 0,
        "date": "2026-05-15T12:23:40.4874926"
      },
      {
        "id": "58724119-19d8-4644-ada8-bbacce26f339",
        "name": "جمعية الأمل",
        "description": "دعم الأسر المحتاجة",
        "subDomain": "hope",
        "logoUrl": "https://heop.com",
        "country": "سوريا",
        "city": "حلب",
        "status": 0,
        "date": "2026-05-15T12:06:15.8287047"
      }
    ],
    "totalCount": 3,
    "page": 1,
    "pageSize": 10,
    "totalPages": 1
  },
  "errors": null,
  "isSuccess": true
}
*/
//create the model for the above json response
import 'package:give_chain_app/features/charities/data/models/charities_data_summary_model.dart';

class CharitiesListItemDataModel {
  final List<CharitiesDataSummaryModel> items;
  final int totalCount;
  final int page;
  final int pageSize;
  final int totalPages;

  CharitiesListItemDataModel({
    required this.items,
    required this.totalCount,
    required this.page,
    required this.pageSize,
    required this.totalPages,
  });

  factory CharitiesListItemDataModel.fromJson(Map<String, dynamic> json) {
    return CharitiesListItemDataModel(
      items: (json['items'] as List)
          .map((item) => CharitiesDataSummaryModel.fromJson(item))
          .toList(),
      totalCount: json['totalCount'],
      page: json['page'],
      pageSize: json['pageSize'],
      totalPages: json['totalPages'],
    );
  }
}

