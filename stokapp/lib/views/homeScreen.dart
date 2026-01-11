import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stokapp/viewmodels/homeViewModel.dart';
import 'package:stokapp/views/getBarcodeScreen.dart';
import 'package:stokapp/views/productListScreen.dart';
import 'package:toggle_switch/toggle_switch.dart';

class HomeView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeViewModel(),
      child: Consumer<HomeViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(
              centerTitle: true,
              backgroundColor: const Color.fromARGB(255, 30, 107, 69),
              title: Text(
                "Stok Kontrol Uygulaması",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            body: Column(
              children: [
                /// 🔘 İkili Toggle Switch – FULL GENİŞLİK
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;

                      return SizedBox(
                        width: width,
                        child: ToggleSwitch(
                          minWidth: (width / 2) - 2, // 🔥 KRİTİK SATIR
                          cornerRadius: 20,
                          activeBgColor: const [
                            Color.fromARGB(255, 30, 107, 69)
                          ],
                          activeFgColor: Colors.white,
                          inactiveBgColor: Colors.grey.shade300,
                          inactiveFgColor: Colors.black87,
                          totalSwitches: 2,
                          initialLabelIndex: vm.selectedIndex,
                          labels: const ['Barkod Tarama', 'Ürün Listeleme'],
                          animationDuration: 150,
                          onToggle: (index) {
                            if (index != null) vm.changeIndex(index);
                          },
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 20),

                /// 📄 Sayfa Değişimi
                Expanded(
                  child: IndexedStack(
                    index: vm.selectedIndex,
                    children: [BarcodeScanPage(), Productlistscreen()],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
