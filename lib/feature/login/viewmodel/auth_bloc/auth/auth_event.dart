part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.googleSignIn() = GoogleSignIn;
  const factory AuthEvent.addUserdetails(String name, String phoneNumber, File? profileImage) = AddUserdetails;
}
