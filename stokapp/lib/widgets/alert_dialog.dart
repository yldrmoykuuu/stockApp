import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:stokapp/models/productModel.dart';
import 'package:stokapp/viewmodels/barcodeViewModel.dart';

class UpdateStockDialog extends StatefulWidget {
  final Productmodel product;

  const UpdateStockDialog({super.key, required this.product});

  @override
  State<UpdateStockDialog> createState() => _UpdateStockDialogState();
}

class _UpdateStockDialogState extends State<UpdateStockDialog> {
  late TextEditingController stockController;

  @override
  void initState() {
    super.initState();
    stockController = TextEditingController(
      text: widget.product.Stock.toString(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<BarcodeViewModel>();

    return AlertDialog(
      title: Text("Stok Güncelle"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            readOnly: true,
            decoration: InputDecoration(
              labelText: "Ürün Adı",
              border: OutlineInputBorder(),
            ),
            controller: TextEditingController(text: widget.product.ProductName),
          ),
          SizedBox(height: 10),
          TextField(
            readOnly: true,
            decoration: InputDecoration(
              labelText: "Stok Kodu",
              border: OutlineInputBorder(),
            ),
            controller: TextEditingController(text: widget.product.StockCode),
          ),
          SizedBox(height: 10),
          TextField(
            decoration: InputDecoration(
              labelText: "Stok Miktarı",
              border: OutlineInputBorder(),
            ),
            controller: stockController,
            keyboardType: TextInputType.number,
          ),
        ],
      ),
      actions: [
        TextButton(
          child: Text("İptal"),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          child: Text("Kaydet"),
          onPressed: () async {
            await vm.updateStock(
              widget.product,
              int.parse(stockController.text),
            );

            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
