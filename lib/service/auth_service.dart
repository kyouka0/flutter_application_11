import 'package:dio/dio.dart';
import 'package:flutter_application_11/models/autn_model.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuttModel?> Login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        'https://ecommerceflutter2.runasp.net/api/Customer/login',

        data: {"email": email, "password": password},
      );
      return AuttModel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (er) {
      throw (er);
    }
  }

  static Future<AuttModel?> SiginUp({
    required String email,
    required String password,
    required String contact,
    required String name,
  }) async {
    try {
      Response response = await dio.post(
         'https://ecommerceflutter2.runasp.net/api/Customer/signup',

        data: {
          "email": email,
          "password": password,
          "name": name,
          "contact": contact,
        },
      );
      return AuttModel.fromJson(response.data);
    } on DioException catch (error) {
      throw Exception(error);
    } catch (er) {
      throw (er);
    }
  }
}
