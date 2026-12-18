part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.googleSignIn() = GoogleSignIn;
  const factory AuthEvent.addUserdetails(String name, String phoneNumber, int age, File? profileImage) = AddUserdetails;
  const factory AuthEvent.getUserdetails() = GetUserdetails;
  const factory AuthEvent.searchUserdetails(String query) = SearchUserdetails;
  const factory AuthEvent.sortUserdetails(String sortOption) = SortUserdetails;
}
