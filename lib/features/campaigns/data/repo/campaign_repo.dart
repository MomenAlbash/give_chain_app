import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'dart:developer';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_list_response_model.dart';
import 'package:give_chain_app/features/campaigns/data/models/campaign_response_model.dart';

class CampaignRepo {
  final ApiService _apiService;

  CampaignRepo(this._apiService);

  Future<Either<Failure, CampaignListResponseModel>> getCampaigns() async {
    try {
      final response = await _apiService.getCampaigns();

      log('Campaigns Repo data: $response');
      return right(response);
    } on DioException catch (e) {
      log('Campaign API DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Campaign API Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }


  Future<Either<Failure, CampaignResponseModel>> getCampaignById({
    required String id,
  }) async {
    try {
      final response = await _apiService.getCampaignById(id: id);

      log('Campaign by id Repo data: $response');
      return right(response);
    } on DioException catch (e) {
      log('Campaign by id DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Campaign by id Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }

}
