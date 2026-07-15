import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_list_response_model.dart';
import 'package:give_chain_app/features/cases/data/models/cases_list_response_model.dart';
import 'package:give_chain_app/features/charities/data/models/charities_list_response_model.dart';
import 'package:give_chain_app/features/charities/data/models/charity_response_model.dart';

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

  Future<Either<Failure, CampaignListResponseModel>> getCampaignsByCharity({
    required String charityId,
    int page = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await _apiService.getCampaignsByCharity(
        charityId: charityId,
        page: page,
        pageSize: pageSize,
      );

      log('Campaigns by charity Repo data: $response');
      return right(response);
    } on DioException catch (e) {
      log('Campaign by charity DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Campaign by charity Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, CharityResponseModel>> getCharityById({
    required String id,
  }) async {
    try {
      final response = await _apiService.getCharityById(id: id);
      log('Charity by id Repo data: $response');
      return right(response);
    } on DioException catch (e) {
      log('Charity by id DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Charity by id Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }

  Future<Either<Failure, CasesListResponseModel>> getCasesByCharity({
    required String charityId,
    int page = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await _apiService.getCasesByCharity(
        charityId: charityId,
        page: page,
        pageSize: pageSize,
      );
      log('Cases by charity Repo data: $response');
      return right(response);
    } on DioException catch (e) {
      log('Cases by charity DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Cases by charity Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }
}
