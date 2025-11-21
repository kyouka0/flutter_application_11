import 'package:flutter/foundation.dart';
import 'package:flutter_application_11/models/product_model.dart';
import 'package:flutter_application_11/service/product_service.dart';

class ProductsProvider extends ChangeNotifier {
  ProductModel? pro;
  Future<void> GetData() async {
    pro = await ProductService.GetProducts();
    notifyListeners();
  }
}
