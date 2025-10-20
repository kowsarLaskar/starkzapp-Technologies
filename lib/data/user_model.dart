import 'package:profile_explorer/domain/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.imageUrl,
    required super.age,
    required super.city,
    super.isLiked = false,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // --- DEBUGGING STEP ---

    final imageUrl = json['picture']?['large'] ?? '';

    return UserModel(
      id:
          json['login']?['uuid'] ??
          json['email'] ??
          DateTime.now().toIso8601String(),
      name: json['name']?['first'] ?? 'No Name',
      // CORRECTED: This now safely accesses the 'large' URL from the 'picture' map.
      imageUrl: imageUrl,
      age: json['dob']?['age'] ?? 0,
      city: json['location']?['city'] ?? 'No City',
    );
  }
}
