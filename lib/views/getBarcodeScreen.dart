import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stokapp/viewmodels/barcodeViewModel.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BarcodeScanPage extends StatefulWidget {
  @override
  State<BarcodeScanPage> createState() => _BarcodeScanPageState();
}

class _BarcodeScanPageState extends State<BarcodeScanPage> {
  bool isScanning = true;
  final TextEditingController _barcodeController = TextEditingController();
  final TextEditingController _stockController = TextEditingController();
  bool showScanner = false;
  final MobileScannerController controller = MobileScannerController();

  @override
  void dispose() {
    controller.dispose();
    _barcodeController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<BarcodeViewModel>();
    if (vm.product != null && _stockController.text.isEmpty) {
      _stockController.text = vm.product!.Stock.toString();
    }

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 10),
        child: Column(
          children: [
            Row(
              children: [
                // TEXT

                // TEXTFIELD
                Expanded(
                  child: TextField(
                    controller: _barcodeController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Barkod Ara',
                      prefixIcon: IconButton(
                        icon: const Icon(Icons.qr_code),
                        onPressed: () {
                          setState(() {
                            showScanner = true;
                            isScanning = true;
                          });
                        },
                      ),

                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () async {
                          final code = _barcodeController.text.trim();
                          if (code.isEmpty) return;

                          setState(() => showScanner = false);

                          await vm.fetchProduct(code);
                        },
                      ),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onSubmitted: (value) async {
                      if (value.trim().isEmpty) return;

                      final errorMessage = await vm.fetchProduct(value.trim());
                      if (errorMessage != null && mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(errorMessage),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            if (showScanner)
              Expanded(
                flex: 3,
                child: MobileScanner(
                  controller: controller,
                  onDetect: (capture) async {
                    if (!isScanning) return;

                    isScanning = false;

                    final code = capture.barcodes.first.rawValue;
                    if (code != null) {
                      controller.stop(); // 🔴 BURASI OK

                      _barcodeController.text = code;

                      final errorMessage = await vm.fetchProduct(code);

                      setState(() {
                        showScanner = false; // kamera kapanır
                      });

                      if (errorMessage != null && mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(errorMessage),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                color: Colors.grey.shade200,
                child: vm.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 2),
                          Text(
                            "Ürün Bilgileri",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: TextEditingController(
                                    text: vm.product?.ProductName ?? "-",
                                  ),
                                  readOnly: true,
                                  decoration: const InputDecoration(
                                    labelText: "Ürün Adı",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: TextEditingController(
                                    text: vm.product?.Price != null
                                        ? "${vm.product!.Price} TL"
                                        : "-",
                                  ),
                                  readOnly: true,
                                  decoration: const InputDecoration(
                                    labelText: "Fiyat",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // 🔹 STOK KODU & STOK MİKTARI
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: TextEditingController(
                                    text: vm.product?.StockCode ?? "-",
                                  ),
                                  readOnly: true,
                                  decoration: const InputDecoration(
                                    labelText: "Stok Kodu",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  keyboardType: TextInputType.number,
                                  controller: _stockController,
                                  decoration: const InputDecoration(
                                    labelText: "Stok Miktarı",
                                    border: OutlineInputBorder(),
                                  ),
                                  onChanged: (value) {
                                    // 🔥 burada yeni stok değeri yakalanır
                                  },
                                ),
                              ),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: vm.product == null
                                ? null
                                : () async {
                                    final newStock = int.tryParse(
                                      _stockController.text,
                                    );

                                    if (newStock == null) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Geçerli bir stok miktarı giriniz",
                                          ),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    try {
                                      await vm.updateStock(
                                        vm.product!,
                                        newStock,
                                      );
                                      _barcodeController.clear();
                                      _stockController.clear();
                                      vm.clearProduct();

                                      setState(() => isScanning = true);

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Stok başarıyla güncellendi",
                                          ),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    } catch (e) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(e.toString()),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                            child: const Text(
                              "Stok Güncelle",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
