import 'package:injectable/injectable.dart';
import 'package:graduation_project/features/profile/domain/repo/profile_repo.dart';
import 'package:graduation_project/features/profile/domain/entity/profile_entity.dart';
import 'package:graduation_project/features/profile/data/data_source/profile_remote.dart';


@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<ProfileEntity> getProfile() {
    return remoteDataSource.getProfile();
  }

  @override
  Future<void> updateProfile({
    required String name,
    String? imagePath,
  }) {
    return remoteDataSource.updateProfile(
      name: name,
      imagePath: imagePath,
    );
  }
}