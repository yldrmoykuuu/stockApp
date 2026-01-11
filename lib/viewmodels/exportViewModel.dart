import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import 'package:stokapp/models/productModel.dart';

Future<void> exportProductsToExcel(List<Productmodel> products) async {
  final excel = Excel.createExcel();
  final sheet = excel['Ürünler'];

  sheet.appendRow([
    TextCellValue('Ürün Adı'),
    TextCellValue('Barkod Numarası'),
    TextCellValue('Stok Kodu'),
    TextCellValue('Fiyat'),
    TextCellValue('Stok Miktarı'),
  ]);

  for (var p in products) {
    sheet.appendRow([
      TextCellValue(p.ProductName),
      TextCellValue(p.BarcodeNo ?? ''),
      TextCellValue(p.StockCode),
      DoubleCellValue(p.Price),
      TextCellValue(p.Stock ?? ''),
    ]);
  }

  final bytes = excel.encode();
  if (bytes == null) {
    throw Exception("Excel oluşturulamadı");
  }

  final dir = Directory('/storage/emulated/0/Download');
  final file = File('${dir.path}/urun_listesi2.xlsx');

  await file.writeAsBytes(bytes, flush: true);
}

Future<void> exportProductsToTxt(List<Productmodel> products) async {
  final buffer = StringBuffer();

  for (var p in products) {
    buffer.writeln(
      '${p.ProductName} | ${p.BarcodeNo} | ${p.StockCode} | ${p.Price} TL | Stok: ${p.Stock}',
    );
  }

  final dir = Directory('/storage/emulated/0/Download');
  final file = File('${dir.path}/urun_listesi.txt');

  await file.writeAsString(buffer.toString(), flush: true);
}
