import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../shared/constants/firestore_keys.dart';

class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String profilePic;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    this.phoneNumber = '',
    this.profilePic = '',
  });

  factory UserModel.empty() => const UserModel(id: '', fullName: '', email: '');

  factory UserModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document,
      ) {
    final data = document.data() ?? const <String, dynamic>{};
    return UserModel(
      id: document.id,
      fullName: _text(data[FirestoreKeys.fullName]),
      email: _text(data[FirestoreKeys.email]),
      phoneNumber: _text(data[FirestoreKeys.phoneNumber]),
      profilePic: _text(data[FirestoreKeys.profilePic]),
    );
  }

  static String _text(Object? value) => value?.toString() ?? '';

  bool get isEmpty => id.isEmpty;
  bool get hasProfilePic => profilePic.isNotEmpty;

  Map<String, dynamic> toJson() => {
    FirestoreKeys.fullName: fullName,
    FirestoreKeys.email: email,
    FirestoreKeys.phoneNumber: phoneNumber,
    FirestoreKeys.profilePic: profilePic,
  };

  UserModel copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? profilePic,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profilePic: profilePic ?? this.profilePic,
    );
  }
}
