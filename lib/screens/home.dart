import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_11/providers/products_provider.dart';
import 'package:flutter_application_11/widgets/product_custom.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  final int userid;
  Home({super.key, required this.userid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("HomePage")),

      body: Consumer<ProductsProvider>(
        builder: (context, provider, child) {
          var product = provider.pro?.product;
          if (product == null) {
            provider.GetData();
            return CircularProgressIndicator();
          } else {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: product.length,
              itemBuilder: (context, index) {
                return ProductCustom(userid: userid, model: product[index]);
              },
            );
          }
        },
      ),
    );
  }
}
