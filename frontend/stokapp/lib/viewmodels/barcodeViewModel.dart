import 'package:flutter/material.dart';
import 'package:stokapp/models/productModel.dart';
import 'package:stokapp/services/barcodeService.dart';

class BarcodeViewModel extends ChangeNotifier {
  final Barcodeservice _service = Barcodeservice();

  bool isLoading = false;
  Productmodel? product;
  List<Productmodel> productList = [];
  String searchType = "ProductName";
  bool isManual = false;

  void toggleInputMode(bool manual) {
    isManual = manual;
    notifyListeners();
  }

  Future<String?> fetchProduct(String barcode) async {
    try {
      isLoading = true;
      notifyListeners();

      product = await _service.fetchProductByBarcode(barcode);
      debugPrint("📦 fetchProduct sonucu: $product");

      isLoading = false;
      notifyListeners();

      return null; // hata yok
    } catch (e) {
      debugPrint("❌ fetchProduct hata: $e");

      product = null;
      isLoading = false;
      notifyListeners();
      return e.toString();
    }
  }

  Future<void> fetchProductList() async {
    try {
      isLoading = true;
      notifyListeners();

      productList = await _service.fetchProductList(null);

      isLoading = false;
      notifyListeners();
    } catch (e) {
      productList = [];
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchProducts(String query) async {
    isLoading = true;
    notifyListeners();

    productList = await _service.fetchProductList(query);

    isLoading = false;
    notifyListeners();
  }

  Future<void> updateStock(Productmodel p, int newStock) async {
    await _service.updateProductStock(
      p.BarcodeNo!,
      p.ProductName,
      p.StockCode,
      newStock,
    );

    await fetchProductList();

    notifyListeners();
  }

  List<Map<String, dynamic>> getProductsForExcel() {
    return productList.map((p) {
      return {
        'ProductName': p.ProductName,
        'BarcodeNo': p.BarcodeNo,
        'StockCode': p.StockCode,
        'Price': p.Price,
        'Stock': p.Stock,
      };
    }).toList();
  }

  void clearProduct() {
    product = null;
    notifyListeners();
  }
}
