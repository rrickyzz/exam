import 'package:exam/features/auth/domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    int? id,
    String? token,
  }) : super(
          id: id ??
              0, // fallback if User requires non-null, otherwise keep nullable in User
          token: token ?? '',
        );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int?,
      token: json['token'] as String?,
    );
  }
}
