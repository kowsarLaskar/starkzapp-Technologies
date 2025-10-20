import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name; // CORRECTED: Was 'firstName' in some versions
  final String imageUrl; // CORRECTED: Was 'pictureUrl' in some versions
  final int age;
  final String city;
  final bool isLiked;

  const UserEntity({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.age,
    required this.city,
    this.isLiked = false,
  });

  @override
  List<Object?> get props => [id, name, imageUrl, age, city, isLiked];

  UserEntity copyWith({
    String? id,
    String? name,
    String? imageUrl,
    int? age,
    String? city,
    bool? isLiked,
  }) {
    return UserEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      age: age ?? this.age,
      city: city ?? this.city,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
