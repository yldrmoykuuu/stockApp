import 'package:flutter/material.dart';
import 'package:stokapp/viewmodels/barcodeViewModel.dart';
import 'package:stokapp/viewmodels/userViewModel.dart';
import 'package:stokapp/views/getBarcodeScreen.dart';
import 'package:stokapp/views/loginScreen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BarcodeViewModel()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
      ],
      child: MaterialApp(
        home: loginScreen(),
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: BarcodeScanPage(),
    );
  }
}
