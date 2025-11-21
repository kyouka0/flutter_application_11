import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_11/models/product_model.dart';
import 'package:flutter_application_11/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class ProductCustom extends StatelessWidget {
  final Product model;
  final int userid;
  const ProductCustom({required this.userid, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.network(
          model.imagepath,
          errorBuilder: (context, error, stackTrace) => Icon(Icons.error),
        ),
        Text(model.name),
        Text(model.price.toString()),
        Consumer<CartProvider>(
          builder: (context, provider, child) {
            final cartlist = provider.model?.cart;
            bool isadded = cartlist?.any((it) => it.id == model.proid) ?? false;

            return ElevatedButton(
              onPressed: () async {
                if (isadded) {
                  await provider.Delete(userid: userid, productid: model.proid);
                } else {
                  await provider.AddToCart(
                    userid: userid,
                    productid: model.proid,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isadded ? Colors.red : Colors.teal,
              ),
              child: Text(isadded ? 'ramove from cart' : 'Add to cart'),
            );
          },
        ),
      ],
    );
  }
}
