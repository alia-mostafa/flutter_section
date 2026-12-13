import 'package:graduation_project/features/profile/domain/entity/profile_entity.dart';



class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.id,
    required super.name,
    required super.email,
    super.image, required super.uid,
    
  });

  factory ProfileModel.fromMap(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['uid'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      image: json['image'] ?? '', uid: '${json['uid'] ?? ''}',
      
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'image': image,
      
    };
  }
}