import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_auth/core/network/api_exception.dart';
import 'package:flutter_auth/feature/home/model/api/profile_api.dart';
import 'package:flutter_auth/feature/home/model/profile_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this.api}) : super(ProfileState());

  final ProfileApi api;

  Future<void> getProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading, clearError: true));

    try {
      final profile = await api.getProfile();
      emit(state.copyWith(profile: profile, status: ProfileStatus.success));
    } on ApiException catch (e) {
      emit(
        state.copyWith(status: ProfileStatus.failure, errorMessage: e.message),
      );
    } catch (e, st) {
      log('unable to fetch profile', error: e, stackTrace: st);
      emit(
        state.copyWith(
          status: ProfileStatus.failure,
          errorMessage: 'Unable to load profile. Please try again',
        ),
      );
    }
  }

  void reset() => emit(ProfileState());
}
