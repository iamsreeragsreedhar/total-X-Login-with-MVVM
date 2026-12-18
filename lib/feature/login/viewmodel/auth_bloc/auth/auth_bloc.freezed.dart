// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {

 Authtype get authtype; AuthLoadingStatus get loadingStatus; String get msg;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.authtype, authtype) || other.authtype == authtype)&&(identical(other.loadingStatus, loadingStatus) || other.loadingStatus == loadingStatus)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,authtype,loadingStatus,msg);

@override
String toString() {
  return 'AuthState(authtype: $authtype, loadingStatus: $loadingStatus, msg: $msg)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 Authtype authtype, AuthLoadingStatus loadingStatus, String msg
});




}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authtype = null,Object? loadingStatus = null,Object? msg = null,}) {
  return _then(_self.copyWith(
authtype: null == authtype ? _self.authtype : authtype // ignore: cast_nullable_to_non_nullable
as Authtype,loadingStatus: null == loadingStatus ? _self.loadingStatus : loadingStatus // ignore: cast_nullable_to_non_nullable
as AuthLoadingStatus,msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _authState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _authState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _authState value)  $default,){
final _that = this;
switch (_that) {
case _authState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _authState value)?  $default,){
final _that = this;
switch (_that) {
case _authState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Authtype authtype,  AuthLoadingStatus loadingStatus,  String msg)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _authState() when $default != null:
return $default(_that.authtype,_that.loadingStatus,_that.msg);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Authtype authtype,  AuthLoadingStatus loadingStatus,  String msg)  $default,) {final _that = this;
switch (_that) {
case _authState():
return $default(_that.authtype,_that.loadingStatus,_that.msg);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Authtype authtype,  AuthLoadingStatus loadingStatus,  String msg)?  $default,) {final _that = this;
switch (_that) {
case _authState() when $default != null:
return $default(_that.authtype,_that.loadingStatus,_that.msg);case _:
  return null;

}
}

}

/// @nodoc


class _authState implements AuthState {
  const _authState({this.authtype = Authtype.none, this.loadingStatus = AuthLoadingStatus.none, this.msg = ''});
  

@override@JsonKey() final  Authtype authtype;
@override@JsonKey() final  AuthLoadingStatus loadingStatus;
@override@JsonKey() final  String msg;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$authStateCopyWith<_authState> get copyWith => __$authStateCopyWithImpl<_authState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _authState&&(identical(other.authtype, authtype) || other.authtype == authtype)&&(identical(other.loadingStatus, loadingStatus) || other.loadingStatus == loadingStatus)&&(identical(other.msg, msg) || other.msg == msg));
}


@override
int get hashCode => Object.hash(runtimeType,authtype,loadingStatus,msg);

@override
String toString() {
  return 'AuthState(authtype: $authtype, loadingStatus: $loadingStatus, msg: $msg)';
}


}

/// @nodoc
abstract mixin class _$authStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$authStateCopyWith(_authState value, $Res Function(_authState) _then) = __$authStateCopyWithImpl;
@override @useResult
$Res call({
 Authtype authtype, AuthLoadingStatus loadingStatus, String msg
});




}
/// @nodoc
class __$authStateCopyWithImpl<$Res>
    implements _$authStateCopyWith<$Res> {
  __$authStateCopyWithImpl(this._self, this._then);

  final _authState _self;
  final $Res Function(_authState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authtype = null,Object? loadingStatus = null,Object? msg = null,}) {
  return _then(_authState(
authtype: null == authtype ? _self.authtype : authtype // ignore: cast_nullable_to_non_nullable
as Authtype,loadingStatus: null == loadingStatus ? _self.loadingStatus : loadingStatus // ignore: cast_nullable_to_non_nullable
as AuthLoadingStatus,msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent()';
}


}

/// @nodoc
class $AuthEventCopyWith<$Res>  {
$AuthEventCopyWith(AuthEvent _, $Res Function(AuthEvent) __);
}


/// Adds pattern-matching-related methods to [AuthEvent].
extension AuthEventPatterns on AuthEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GoogleSignIn value)?  googleSignIn,TResult Function( AddUserdetails value)?  addUserdetails,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn(_that);case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GoogleSignIn value)  googleSignIn,required TResult Function( AddUserdetails value)  addUserdetails,}){
final _that = this;
switch (_that) {
case GoogleSignIn():
return googleSignIn(_that);case AddUserdetails():
return addUserdetails(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GoogleSignIn value)?  googleSignIn,TResult? Function( AddUserdetails value)?  addUserdetails,}){
final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn(_that);case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  googleSignIn,TResult Function( String name,  String phoneNumber,  File? profileImage)?  addUserdetails,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn();case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that.name,_that.phoneNumber,_that.profileImage);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  googleSignIn,required TResult Function( String name,  String phoneNumber,  File? profileImage)  addUserdetails,}) {final _that = this;
switch (_that) {
case GoogleSignIn():
return googleSignIn();case AddUserdetails():
return addUserdetails(_that.name,_that.phoneNumber,_that.profileImage);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  googleSignIn,TResult? Function( String name,  String phoneNumber,  File? profileImage)?  addUserdetails,}) {final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn();case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that.name,_that.phoneNumber,_that.profileImage);case _:
  return null;

}
}

}

/// @nodoc


class GoogleSignIn implements AuthEvent {
  const GoogleSignIn();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleSignIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.googleSignIn()';
}


}




/// @nodoc


class AddUserdetails implements AuthEvent {
  const AddUserdetails(this.name, this.phoneNumber, this.profileImage);
  

 final  String name;
 final  String phoneNumber;
 final  File? profileImage;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddUserdetailsCopyWith<AddUserdetails> get copyWith => _$AddUserdetailsCopyWithImpl<AddUserdetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUserdetails&&(identical(other.name, name) || other.name == name)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}


@override
int get hashCode => Object.hash(runtimeType,name,phoneNumber,profileImage);

@override
String toString() {
  return 'AuthEvent.addUserdetails(name: $name, phoneNumber: $phoneNumber, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class $AddUserdetailsCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $AddUserdetailsCopyWith(AddUserdetails value, $Res Function(AddUserdetails) _then) = _$AddUserdetailsCopyWithImpl;
@useResult
$Res call({
 String name, String phoneNumber, File? profileImage
});




}
/// @nodoc
class _$AddUserdetailsCopyWithImpl<$Res>
    implements $AddUserdetailsCopyWith<$Res> {
  _$AddUserdetailsCopyWithImpl(this._self, this._then);

  final AddUserdetails _self;
  final $Res Function(AddUserdetails) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? phoneNumber = null,Object? profileImage = freezed,}) {
  return _then(AddUserdetails(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as File?,
  ));
}


}

// dart format on
