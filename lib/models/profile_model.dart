class ProfileModel {
  final String name;
  final String email;
  final String phone;

  ProfileModel({required this.name, required this.email, required this.phone});
}

class Profile {
  final String message;
  final ProfileModel data;

  Profile({required this.message, required this.data});

  factory Profile.fromJson(Map<String, dynamic> json) {
    final user = json["data"];
    return Profile(
      message: json["message"] ?? "",
      data: ProfileModel(
        name: user["name"] ?? "",
        email: user["email"] ?? "",
        phone: user["phone"] ?? "",
      ),
    );
  }
}
