import 'dart:developer';
import 'package:give_chain_app/core/helper/network_helper/api.dart';
import 'package:give_chain_app/features/login/data/models/login_request_model.dart';
import 'package:give_chain_app/features/login/data/models/login_response_model.dart';
import 'package:give_chain_app/features/sign_up/data/models/sign_up_request_model.dart';
import 'package:give_chain_app/features/sign_up/data/models/sign_up_response_model.dart';


class ApiService {
  
  // create userSignUp method
  Future<SignUpResponseModel> userSignUp({
    required SignUpRequestBody signUpRequestBody,
  }) async {
    final body = signUpRequestBody.toJson();

    log('Sending SignUp request with: $body');

    final response = await Api().post(
      url: 'auth/signup', 
      body: body,
    );

    log('SignUp response data: ${response.data}');

    // تحويل الـ Map القادم من السيرفر إلى الـ Model الخاص بالـ Response
    return SignUpResponseModel.fromJson(response.data);
  }

   Future<LoginResponseModel> userLogin({
    required LoginRequestModel loginRequestBody,
  }) async {
    
    final body = loginRequestBody.toJson();

    log('Sending Login request with: $body');

    final response = await Api().post(
      url: 'auth/login', 
      body: body,
    );

    log('Login response data: ${response.data}');

    // تحويل الـ Map القادم من السيرفر إلى الـ Model الخاص بالـ Response
    return LoginResponseModel.fromJson(response.data);
  }
}