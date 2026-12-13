import 'dart:io';
import 'profile_remote.dart';
import 'package:injectable/injectable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:graduation_project/features/profile/domain/entity/profile_entity.dart';



@LazySingleton(as: ProfileRemoteDataSource)
class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth firebaseAuth;
  final FirebaseStorage storage;

  ProfileRemoteDataSourceImpl(
    this.firestore,
    this.firebaseAuth,
    this.storage,
  );

  User _getCurrentUser() {
    final user = firebaseAuth.currentUser;

    if (user == null) {
      throw Exception('User is not authenticated');
    }

    return user;
  }

  @override
  Future<ProfileEntity> getProfile() async {
    final user = _getCurrentUser();

    final doc = await firestore
        .collection('users')
        .doc(user.uid)
        .get();

    if (!doc.exists) {
      throw Exception('Profile not found');
    }

    final data = doc.data();

    if (data == null) {
      throw Exception('Profile data is empty');
    }

    return ProfileEntity(
      id: user.uid,
      name: data['name'] as String? ?? user.displayName ?? 'User',
      email: data['email'] as String? ?? user.email ?? '',
      image: data['image'] as String?, uid: '${user.uid}',
    );
  }

  @override
  Future<void> updateProfile({
    required String name,
    String? imagePath,
  }) async {
    final user = _getCurrentUser();

    String? imageUrl;

    // Upload image only if user selected a new one
    if (imagePath != null && imagePath.isNotEmpty) {
      final storageRef = storage
          .ref()
          .child('users')
          .child(user.uid)
          .child('profile.jpg');

      await storageRef.putFile(
        File(imagePath),
        SettableMetadata(
          contentType: 'image/jpeg',
        ),
      );

      imageUrl = await storageRef.getDownloadURL();
    }

    final Map<String, dynamic> updateData = {
      'name': name,
    };

    if (imageUrl != null) {
      updateData['image'] = imageUrl;
    }

    await firestore
        .collection('users')
        .doc(user.uid)
        .set(
          updateData,
          SetOptions(merge: true),
        );

    await user.updateDisplayName(name);

    if (imageUrl != null) {
      await user.updatePhotoURL(imageUrl);
    }

    await user.reload();
  }
}