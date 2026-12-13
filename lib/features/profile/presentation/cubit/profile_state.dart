import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:graduation_project/features/profile/domain/entity/profile_entity.dart';


part 'profile_state.freezed.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = ProfileInitial;

  const factory ProfileState.loading() = ProfileLoading;

  const factory ProfileState.loaded(
    ProfileEntity profile,
  ) = ProfileLoaded;

  const factory ProfileState.updated() = ProfileUpdated;

  const factory ProfileState.error(
    String message,
  ) = ProfileError;
}