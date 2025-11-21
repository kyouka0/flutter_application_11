class CartModel {
 final List<Cart> cart;
  double totalprice;

  CartModel({required this.cart,  this.totalprice=0});
  factory CartModel.fromJson(Map<String, dynamic> json) {
    List<Cart> temp = json["products"].map<Cart>((product) {
      return Cart(
        id: product["id"],
        name: product["name"],
        iemage: product["imagePath"],
        price: product["price"],
      );
    }).toList();
    return CartModel(cart: temp, totalprice: json["totalPrice"]);
  }
}

class Cart {
  final int id;
  final String name;
  final String iemage;
  final int price;

  Cart({
    required this.id,
    required this.name,
    required this.iemage,
    required this.price,
  });
}
