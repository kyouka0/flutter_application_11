import 'package:flutter/foundation.dart';
import 'package:flutter_application_11/models/cart_model.dart';
import 'package:flutter_application_11/service/cart_service.dart';

class CartProvider extends ChangeNotifier {
  CartModel? model;

  Future<void> Get({required int userid}) async {
    model = await CartService.GetData(userid: userid);
    notifyListeners();
  }

  Future<void> AddToCart({required int userid, required int productid}) async {
    model = await CartService.Post(userid: userid, productid: productid);
    notifyListeners();
  }

  Future<void> Delete({required int userid, required int productid}) async {
    model = await CartService.Remove(userid: userid, productid: productid);
    notifyListeners();
  }
}
