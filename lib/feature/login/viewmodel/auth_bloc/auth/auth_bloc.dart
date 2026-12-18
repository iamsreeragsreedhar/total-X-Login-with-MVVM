import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/feature/login/repository/firebase_repo.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.dart';
part 'auth_event.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final FirebaseRepo _firebaseRepo = FirebaseRepo();
  AuthBloc() : super(const AuthState()) {
    on<GoogleSignIn>(googleSignIn);
    on<AddUserdetails>(addUserDetails);
  }
  googleSignIn(GoogleSignIn event, Emitter<AuthState> emit) async {
    emit(state.copyWith(authtype: Authtype.google, loadingStatus: AuthLoadingStatus.loading));
    try {
      final userCredential = await FirebaseRepo().SignInGoogle();
      if (userCredential != null) {
        emit(
          state.copyWith(
            loadingStatus: AuthLoadingStatus.success,
            msg: 'Google Sign-In successful',
          ),
        );
      } else {
        emit(
          state.copyWith(loadingStatus: AuthLoadingStatus.error, msg: 'Google Sign-In canceled'),
        );
      }
    } catch (e) {
      emit(
        state.copyWith(loadingStatus: AuthLoadingStatus.error, msg: 'Google Sign-In failed: $e'),
      );
    }
  }
addUserDetails(AddUserdetails event, Emitter<AuthState> emit) async {
    emit(state.copyWith(authtype: Authtype.signup, loadingStatus: AuthLoadingStatus.loading));
    try {
      final userId = await _firebaseRepo.saveUserDetails(event.name, event.phoneNumber, event.profileImage);
      emit(
        state.copyWith(
          loadingStatus: AuthLoadingStatus.success,
          msg: 'User details added successfully with ID: $userId',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(loadingStatus: AuthLoadingStatus.error, msg: 'Failed to add user details: $e'),
      );
    }
  }

}
