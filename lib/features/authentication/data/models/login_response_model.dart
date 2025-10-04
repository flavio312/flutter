class LoginResponseModel {
  final String msg;
  final String token;

  LoginResponseModel({
    required this.msg,
    required this.token,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      msg: json['msg'],
      token: json['token'],
    );
  }
}
