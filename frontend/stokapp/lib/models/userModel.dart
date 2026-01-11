class Usermodel {
  final String userName;
  final String password;

  Usermodel({required this.userName, required this.password});

  factory Usermodel.fromJson(Map<String, dynamic> json) {
    return Usermodel(userName: json['UserName'], password: json['Password']);
  }

  Map<String, dynamic> toJson() {
    return {"UserName": userName, "Password": password};
  }
}
