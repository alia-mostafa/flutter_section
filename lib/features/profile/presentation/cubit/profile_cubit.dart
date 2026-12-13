import 'profile_state.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/features/profile/domain/usecases/get_profile_usecase.dart';
import 'package:graduation_project/features/profile/domain/usecases/update_profile_usecase.dart';


@injectable
class ProfileCubit extends Cubit<ProfileState> {
  final GetProfileUseCase getProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;

  ProfileCubit(
    this.getProfileUseCase,
    this.updateProfileUseCase,
  ) : super(const ProfileState.initial());

  Future<void> getProfile() async {
    emit(const ProfileState.loading());

    try {
      final profile = await getProfileUseCase();

      emit(ProfileState.loaded(profile));
    } catch (e) {
      emit(
        ProfileState.error(
          _cleanErrorMessage(e),
        ),
      );
    }
  }

  Future<void> updateProfile({
    required String name,
    String? imagePath,
  }) async {
    emit(const ProfileState.loading());

    try {
      await updateProfileUseCase(
        name: name,
        imagePath: imagePath,
      );

      emit(const ProfileState.updated());

      // Get the fresh profile immediately
      final profile = await getProfileUseCase();

      emit(ProfileState.loaded(profile));
    } catch (e) {
      emit(
        ProfileState.error(
          _cleanErrorMessage(e),
        ),
      );
    }
  }

  String _cleanErrorMessage(Object error) {
    final message = error.toString();

    if (message.startsWith('Exception: ')) {
      return message.replaceFirst('Exception: ', '');
    }

    return message;
  }
}