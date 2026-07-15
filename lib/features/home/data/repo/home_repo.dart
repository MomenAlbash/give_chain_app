import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'dart:developer';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/home/data/models/home_response_model.dart';

class HomeRepo {
  final ApiService _apiService;

  HomeRepo(this._apiService);

  Future<Either<Failure, HomeResponseModel>> getHome() async {
    try {
      final response = await _apiService.getHome();

      log('Home Repo data: $response');
      return right(response);
    } on DioException catch (e) {
      log('Home API DioException: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('Home API Exception: $e');
      return left(ServerFailure(e.toString()));
    }
  }
}
