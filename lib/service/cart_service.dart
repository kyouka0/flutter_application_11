import 'package:dio/dio.dart';
import 'package:flutter_application_11/models/cart_model.dart';

class CartService {
  static Dio dio = Dio();
  static Future<CartModel> GetData({required int userid}) async {
    try {
      Response response = await dio.get(
        "https://ecommerceflutter2.runasp.net/api/Cart/$userid",
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }

  static Future<CartModel> Post({
    required int userid,
    required int productid,
  }) async {
    try {
      Response response = await dio.post(
        'https://ecommerceflutter2.runasp.net/api/Cart/$userid/add-product',
        data: {"productId": productid},
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }

  static Future<CartModel>Remove({
    required int userid,
    required int productid,
  }) async {
    try {
      Response response = await dio.delete(
        'https://ecommerceflutter2.runasp.net/api/Cart/$userid/remove-product',
        data: {"productId": productid},
      );
      return CartModel.fromJson(response.data);
    } on DioException catch (er) {
      throw Exception(er);
    } catch (er) {
      throw (er);
    }
  }
}
