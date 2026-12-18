import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:flutter_application_1/feature/login/model/user_model.dart';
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
    on<GetUserdetails>(fetchUserDetails);
    on<SearchUserdetails>(searchUserDetails);
    on<SortUserdetails>(sortUserDetails);
  }
  googleSignIn(GoogleSignIn event, Emitter<AuthState> emit) async {
    emit(state.copyWith(authtype: Authtype.login, loadingStatus: AuthLoadingStatus.loading));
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
    emit(
      state.copyWith(authtype: Authtype.addUserdetails, loadingStatus: AuthLoadingStatus.loading),
    );
    try {
      final userId = await _firebaseRepo.saveUserDetails(
        event.name,
        event.phoneNumber,
        event.age.toString(),
        event.profileImage,
      );
      emit(
        state.copyWith(
          authtype: Authtype.addUserdetails,
          loadingStatus: AuthLoadingStatus.success,
          msg: 'User details added successfully with ID: $userId',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          authtype: Authtype.addUserdetails,
          loadingStatus: AuthLoadingStatus.error,
          msg: 'Failed to add user details: $e',
        ),
      );
    }
  }

  fetchUserDetails(GetUserdetails event, Emitter<AuthState> emit) async {
    emit(
      state.copyWith(authtype: Authtype.getuserdetails, loadingStatus: AuthLoadingStatus.loading),
    );
    try {
      await _firebaseRepo.GetUserDetails()
          .then((userDetails) {
            emit(
              state.copyWith(
                authtype: Authtype.getuserdetails,
                loadingStatus: AuthLoadingStatus.success,
                msg: 'User details fetched successfully',
                userList: userDetails,
                filteredUserList: userDetails,
                sortedUserList: userDetails,
              ),
            );
          })
          .catchError((error) {
            emit(
              state.copyWith(
                authtype: Authtype.getuserdetails,
                loadingStatus: AuthLoadingStatus.error,
                msg: 'Failed to fetch user details: $error',
              ),
            );
          });
    } catch (e) {
      emit(
        state.copyWith(
          authtype: Authtype.getuserdetails,
          loadingStatus: AuthLoadingStatus.error,
          msg: 'Failed to fetch user details: $e',
        ),
      );
    }
  }

  searchUserDetails(SearchUserdetails event, Emitter<AuthState> emit) async {
    emit(
      state.copyWith(
        authtype: Authtype.searchuserdetails,
        loadingStatus: AuthLoadingStatus.loading,
      ),
    );
    try {
      final allUsers = await _firebaseRepo.GetUserDetails();
      final filteredUsers = allUsers
          .where(
            (user) =>
                user.name.toLowerCase().contains(event.query.toLowerCase()) ||
                user.phoneNumber.contains(event.query),
          )
          .toList();
      emit(
        state.copyWith(
          authtype: Authtype.searchuserdetails,
          loadingStatus: AuthLoadingStatus.success,
          msg: 'Search completed successfully',
          userList: filteredUsers,
          filteredUserList: filteredUsers,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          authtype: Authtype.searchuserdetails,
          loadingStatus: AuthLoadingStatus.error,
          msg: 'Failed to search user details: $e',
        ),
      );
    }
  }

  sortUserDetails(SortUserdetails event, Emitter<AuthState> emit) async {
    emit(
      state.copyWith(authtype: Authtype.sortUserdetails, loadingStatus: AuthLoadingStatus.loading),
    );
    try {
      List<UserModel> filteredUsers = [];

      switch (event.sortOption) {
        case 'above_25':
          filteredUsers = state.userList.where((user) => user.age! > 25).toList();
          break;

        case 'below_25':
          filteredUsers = state.userList.where((user) => user.age! < 25).toList();
          break;

        default:
          filteredUsers = state.userList;
      }

      emit(
        state.copyWith(
          authtype: Authtype.sortUserdetails,
          loadingStatus: AuthLoadingStatus.success,
          msg: 'Sorting completed successfully',
          userList: filteredUsers,
          filteredUserList: filteredUsers,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          authtype: Authtype.sortUserdetails,
          loadingStatus: AuthLoadingStatus.error,
          msg: 'Failed to sort user details: $e',
        ),
      );
    }
  }
}
