class ProductData {
  final String productName;
  final String serialNumber;
  final int price;
  final String category;

  ProductData({
    required this.productName,
    required this.serialNumber,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'Product Name': productName,
      'Serial Number': serialNumber,
      'Price': price,
      'Category': category,
    };
  }

  factory ProductData.fromControllers({
    required String productName,
    required String serialNumber,
    required int price,
    required String category,
  }) {
    return ProductData(
      productName: productName,
      serialNumber: serialNumber,
      price: price,
      category: category,
    );
  }
}