import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:stokapp/models/userModel.dart';

class LoginService {
  final String apiUrl = "http://172.20.10.6:3000/api";
  Future<Usermodel> fetchUser(String UserName, String Password) async {
    final url = Uri.parse("$apiUrl/login");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"UserName": UserName, "Password": Password}),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      print(data);
      return Usermodel.fromJson(data);
    } else {
      throw Exception("Failed to load user data");
    }
  }
}
