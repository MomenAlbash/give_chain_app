import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/cases/data/models/case_response_model.dart';
import 'package:give_chain_app/features/cases/data/models/cases_list_response_model.dart';

class CasesRepo {
  CasesRepo(this._apiService);
  final ApiService _apiService;

  Future<Either<Failure, CasesListResponseModel>> getCases() async {
    try {
      final response = await _apiService.getCases();
      return right(response);
    } on DioException catch (e) {
      log('Charities API DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Charities API Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, CaseResponseModel>> getCaseById({
    required String id,
  }) async {
    try {
      final response = await _apiService.getCaseById(id: id);
      log('Case by id Repo data: $response');
      return right(response);
    } on DioException catch (e) {
      log('Case by id DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Case by id Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }

}
