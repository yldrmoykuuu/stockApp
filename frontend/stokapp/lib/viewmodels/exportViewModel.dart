import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:stokapp/utils/excel_helper.dart';

import 'package:stokapp/models/productModel.dart';
import 'dart:io';
import 'package:excel/excel.dart';

import 'package:excel/excel.dart';
import 'dart:io';

Future<File> createExcelFile(List<Map<String, dynamic>> data) async {
  // 📊 EXCEL OLUŞTUR
  final excel = Excel.createExcel();
  final sheet = excel['Ürünler'];

  // 🔹 BAŞLIKLAR
  sheet.appendRow([
    'Ürün Adı',
    'Barkod Numarası',
    'Stok Kodu',
    'Fiyat',
    'Stok Miktarı',
  ]);

  // 🔹 SATIRLAR
  for (final item in data) {
    sheet.appendRow([
      item['ProductName']?.toString() ?? '',
      item['BarcodeNo']?.toString() ?? '',
      item['StockCode']?.toString() ?? '',
      double.tryParse(item['Price']?.toString() ?? '0') ?? 0,
      item['Stock']?.toString() ?? '',
    ]);
  }

  final bytes = excel.encode();
  if (bytes == null) {
    throw Exception('Excel oluşturulamadı');
  }

  // 📁 ANDROID "İndirilenler" KLASÖRÜ
  final downloadDir = Directory('/storage/emulated/0/Download');

  if (!downloadDir.existsSync()) {
    downloadDir.createSync(recursive: true);
  }

  final file = File('${downloadDir.path}/urun_listesi.xlsx');

  // 💾 DOSYAYA YAZ
  await file.writeAsBytes(bytes, flush: true);

  return file;
}

Future<File> exportProductsToTxt(List<Productmodel> products) async {
  final downloadDir = Directory('/storage/emulated/0/Download');
  final path = '${downloadDir!.path}/urun_listesi.txt';

  final file = File(path);

  final buffer = StringBuffer();
  buffer.writeln('Ürün Adı | Barkod | Stok Kodu | Fiyat | Stok');

  for (var p in products) {
    buffer.writeln(
      '${p.ProductName} | ${p.BarcodeNo ?? ''} | ${p.StockCode} | ${p.Price} | ${p.Stock}',
    );
  }

  await file.writeAsString(buffer.toString(), flush: true);
  return file;
}
