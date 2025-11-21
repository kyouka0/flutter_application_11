class ProductModel {
  List<Product> product = [];

  ProductModel({required this.product});

  factory ProductModel.fromJson(List json) {
    List<Product> temp = json.map((pro) {
      return Product(
        proid: pro["id"],
        name: pro["name"],
        description: pro["description"],
        imagepath: pro["imagePath"],
        price: pro["price"],
      );
    }).toList();
    return ProductModel(product: temp);
  }
}

class Product {
  final int proid;
  final String name;
  final String description;
  final double price;
  final String imagepath;

  Product({
    required this.price,
    required this.proid,
    required this.name,
    required this.description,

    required this.imagepath,
  });
}
