import 'package:injectable/injectable.dart';
import 'package:graduation_project/features/profile/domain/repo/profile_repo.dart';

@injectable
class UpdateProfileUseCase {
  final ProfileRepository repository;

  UpdateProfileUseCase(this.repository);

  Future<void> call({
    required String name,
    String? imagePath,
  }) {
    return repository.updateProfile(
      name: name,
      imagePath: imagePath,
    );
  }
}