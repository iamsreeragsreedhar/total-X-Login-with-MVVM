import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String phoneNumber;
  final String? profileImage;
  final DateTime createdAt;
  final int? age;

  UserModel({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.profileImage,
    required this.createdAt,
    this.age,
  });
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      profileImage: map['profileImage'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      age: map['Age'] != null ? int.tryParse(map['Age'].toString()) : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'createdAt': createdAt,
      'Age': age?.toString(),
    };
  }
}
