import 'package:dio/dio.dart';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/local/cached_helper.dart';
import 'package:give_chain_app/core/helper/network_helper/api.dart';

import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/login/data/models/login_request_model.dart';
import 'package:give_chain_app/features/login/data/models/login_response_model.dart';

class LoginRepo {
  final ApiService _apiService;
  LoginRepo(this._apiService);

  Future<Either<Failure, LoginResponseModel>> login(
    LoginRequestModel loginRequestBody,
  ) async {
    try {
      log('Sending Login request with: ${loginRequestBody.toJson()}');

      final response = await _apiService.userLogin(
        loginRequestBody: loginRequestBody,
      );

      log('Login response successfully received');
      String? token;
      if (response.data?.token != null) {
        token = response
            .data!
            .token; 
        log('Token assigned: $token');

        await CacheHelper.saveData(key: 'isLogin', value: token);

      } else {
        // في حال كانت الـ data أو الـ token فارغة رغم أن الـ Status 200
        return left(
          ServerFailure('تعذر الحصول على بيانات المستخدم من السيرفر'),
        );
      }

      return right(response);
    } on DioException catch (e) {
      log('DioException during login: ${e.message}');
      return left(ServerFailure.FromDioExecption(e));
    } catch (e) {
      log('General Exception during login: ${e.toString()}');
      return left(ServerFailure(e.toString()));
    }
  }
}
