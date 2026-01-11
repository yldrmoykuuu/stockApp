class Productmodel {
  final int? productId;
  final String? BarcodeNo;
  final String ProductName;
  final String StockCode;
  final String? Stock;
  final double Price;

  Productmodel({
    this.productId,
    this.BarcodeNo,
    this.Stock,
    required this.ProductName,
    required this.Price,
    required this.StockCode,
  });

  factory Productmodel.fromJson(Map<String, dynamic> json) {
    return Productmodel(
      productId: json['productId'], // isteğe bağlı
      BarcodeNo: json['BarcodeNo'], // isteğe bağlı
      ProductName: json['ProductName'], // zorunlu
      Price: (json['Price'] as num).toDouble(), // double'a zorla
      StockCode: json['StockCode'], // zorunlu
      Stock: json['Stock'], // isteğe bağlı
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "productId": productId,
      "BarcodeNo": BarcodeNo,
      "ProductName": ProductName,
      "Price": Price,
      "Stock": Stock,
      "StockCode": StockCode,
    };
  }
}
