import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/charities/data/models/charities_list_response_model.dart';

class CharitiesRepo {
  CharitiesRepo(this._apiService);
  final ApiService _apiService;
  
  Future<Either<Failure, CharitiesListResponseModel>> getCharities() async {
    try {
      final response = await _apiService.getCharities();
      return right(response);
    } on DioException catch (e) {
      log('Charities API DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Charities API Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }
}
