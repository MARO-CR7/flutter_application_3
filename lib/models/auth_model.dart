class Auth {
  final String message;
  final bool status;
  final Map? data;

  new({required this.message, required this.status, required this.data});

  factory Auth.fromJson(Map<String, dynamic> json) {
    return Auth(
      message: json["message"],
      status: json["status"],
      data: json["data"],
    );
  }
}
