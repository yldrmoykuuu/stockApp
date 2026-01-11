import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stokapp/viewmodels/barcodeViewModel.dart';
import 'package:stokapp/viewmodels/exportViewModel.dart';
import 'package:stokapp/widgets/alert_dialog.dart';

class Productlistscreen extends StatefulWidget {
  const Productlistscreen({super.key});

  @override
  State<Productlistscreen> createState() => _ProductlistscreenState();
}

class _ProductlistscreenState extends State<Productlistscreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<BarcodeViewModel>().fetchProductList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<BarcodeViewModel>();

    return Scaffold(
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 50,
              width: 350,
              child: TextField(
                onChanged: (value) {
                  context.read<BarcodeViewModel>().searchProducts(value);
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Ürün Ara',
                  prefixIcon: Icon(Icons.qr_code),
                  suffixIcon: Icon(Icons.search),
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: vm.productList.length,
                itemBuilder: (context, index) {
                  final p = vm.productList[index];
                  return ListTile(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return UpdateStockDialog(product: p);
                        },
                      );
                    },
                    title: Text(p.ProductName),
                    subtitle: Text("StokKod: ${p.StockCode}"),
                    trailing: Text("${p.Price} ₺"),
                  );
                },
              ),
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.file_download),
              label: Text("Excel'e Aktar"),
              onPressed: () async {
                final vm = context.read<BarcodeViewModel>();

                final data = vm.getProductsForExcel();

                final path = await createExcelFile(data);

                if (!mounted) return;

                if (path != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Excel oluşturuldu: Download klasörü"),
                      backgroundColor: Colors.green,
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Excel oluşturulamadı"),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
            ),
            ElevatedButton.icon(
              icon: Icon(Icons.text_snippet),
              label: Text("TXT'e Aktar"),
              onPressed: () async {
                final vm = context.read<BarcodeViewModel>();
                await exportProductsToTxt(vm.productList);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("TXT dosyası oluşturuldu")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
