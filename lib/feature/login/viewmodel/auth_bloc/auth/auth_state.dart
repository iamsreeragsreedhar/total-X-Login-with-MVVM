part of 'auth_bloc.dart';

enum Authtype { none, login, getuserdetails, addUserdetails, searchuserdetails, sortUserdetails }

enum AuthLoadingStatus { none, loading, success, error }

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState({
    @Default(Authtype.none) Authtype authtype,
    @Default(AuthLoadingStatus.none) AuthLoadingStatus loadingStatus,
    @Default('') String msg,
    @Default([]) List<UserModel> userList,
    @Default([]) List<UserModel> filteredUserList,
    @Default([]) List<UserModel> sortedUserList,
  }) = _authState;
}
