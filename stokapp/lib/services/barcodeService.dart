import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:stokapp/models/productModel.dart';

class Barcodeservice {
  final String apiUrl = "http://172.20.10.6:3000/api";
  Future<Productmodel> fetchProductByBarcode(String barcode) async {
    final url = Uri.parse("$apiUrl/barcode/$barcode");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      print("data");

      print(data);
      return Productmodel.fromJson(data[0]);
    } else {
      throw Exception("Failed to load product data");
    }
  }

  Future<List<Productmodel>> fetchProductList(String? search) async {
    final url = Uri.parse("$apiUrl/products").replace(
      queryParameters: {
        if (search != null && search.isNotEmpty) "search": search,
      },
    );

    print("Gönderilen URL: $url");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => Productmodel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }

  Future<void> updateProductStock(
    String barcode,
    String productName,
    String stockCode,
    int newStock,
  ) async {
    final url = Uri.parse("$apiUrl/product/stock");

    final response = await http.put(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "BarcodeNo": barcode,
        "ProductName": productName,
        "StockCode": stockCode,
        "NewStock": newStock,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Stok güncellenemedi");
    }
  }
}
