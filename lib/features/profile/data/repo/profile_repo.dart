import 'package:dio/dio.dart';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/local/cached_helper.dart';
import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/profile/data/models/profile_response_model.dart';

class ProfileRepo {
  final ApiService _apiService;
  ProfileRepo(this._apiService);

  Future<Either<Failure, ProfileResponseModel>> getProfile() async {
    try {
      final token = CacheHelper.getData(key: 'isLogin') as String?;
      if (token == null) {
        return left(
          ServerFailure('لم يتم تسجيل الدخول أو تعذر العثور على التوكن'),
        );
      }

      final response = await _apiService.userProfile(token: token);
      return right(response);
    } on DioException catch (e) {
      log('DioException during getProfile: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('General Exception during getProfile: ${e.toString()}');
      return left(ServerFailure(e.toString()));
    }
  }
}
