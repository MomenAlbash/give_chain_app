import 'package:dio/dio.dart';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:give_chain_app/core/errors/failures.dart';
import 'package:give_chain_app/core/helper/local/cached_helper.dart';

import 'package:give_chain_app/core/helper/network_helper/api_service.dart';
import 'package:give_chain_app/features/sign_up/data/models/sign_up_request_model.dart';
import 'package:give_chain_app/features/sign_up/data/models/sign_up_response_model.dart';

class SignUpRepo {
  final ApiService _apiService;
  SignUpRepo(this._apiService);

  Future<Either<Failure, SignUpResponseModel>> signUp(
    SignUpRequestBody signUpRequestBody,
  ) async {
    try {
      log('Sending SignUp request with: ${signUpRequestBody.toJson()}');

      final response = await _apiService.userSignUp(
        signUpRequestBody: signUpRequestBody,
      );

      log('SignUp response successfully received');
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
