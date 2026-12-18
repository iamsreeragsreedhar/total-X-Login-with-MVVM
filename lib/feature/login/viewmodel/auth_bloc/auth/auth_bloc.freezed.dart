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

 Authtype get authtype; AuthLoadingStatus get loadingStatus; String get msg; List<UserModel> get userList; List<UserModel> get filteredUserList; List<UserModel> get sortedUserList;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.authtype, authtype) || other.authtype == authtype)&&(identical(other.loadingStatus, loadingStatus) || other.loadingStatus == loadingStatus)&&(identical(other.msg, msg) || other.msg == msg)&&const DeepCollectionEquality().equals(other.userList, userList)&&const DeepCollectionEquality().equals(other.filteredUserList, filteredUserList)&&const DeepCollectionEquality().equals(other.sortedUserList, sortedUserList));
}


@override
int get hashCode => Object.hash(runtimeType,authtype,loadingStatus,msg,const DeepCollectionEquality().hash(userList),const DeepCollectionEquality().hash(filteredUserList),const DeepCollectionEquality().hash(sortedUserList));

@override
String toString() {
  return 'AuthState(authtype: $authtype, loadingStatus: $loadingStatus, msg: $msg, userList: $userList, filteredUserList: $filteredUserList, sortedUserList: $sortedUserList)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 Authtype authtype, AuthLoadingStatus loadingStatus, String msg, List<UserModel> userList, List<UserModel> filteredUserList, List<UserModel> sortedUserList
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
@pragma('vm:prefer-inline') @override $Res call({Object? authtype = null,Object? loadingStatus = null,Object? msg = null,Object? userList = null,Object? filteredUserList = null,Object? sortedUserList = null,}) {
  return _then(_self.copyWith(
authtype: null == authtype ? _self.authtype : authtype // ignore: cast_nullable_to_non_nullable
as Authtype,loadingStatus: null == loadingStatus ? _self.loadingStatus : loadingStatus // ignore: cast_nullable_to_non_nullable
as AuthLoadingStatus,msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,userList: null == userList ? _self.userList : userList // ignore: cast_nullable_to_non_nullable
as List<UserModel>,filteredUserList: null == filteredUserList ? _self.filteredUserList : filteredUserList // ignore: cast_nullable_to_non_nullable
as List<UserModel>,sortedUserList: null == sortedUserList ? _self.sortedUserList : sortedUserList // ignore: cast_nullable_to_non_nullable
as List<UserModel>,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Authtype authtype,  AuthLoadingStatus loadingStatus,  String msg,  List<UserModel> userList,  List<UserModel> filteredUserList,  List<UserModel> sortedUserList)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _authState() when $default != null:
return $default(_that.authtype,_that.loadingStatus,_that.msg,_that.userList,_that.filteredUserList,_that.sortedUserList);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Authtype authtype,  AuthLoadingStatus loadingStatus,  String msg,  List<UserModel> userList,  List<UserModel> filteredUserList,  List<UserModel> sortedUserList)  $default,) {final _that = this;
switch (_that) {
case _authState():
return $default(_that.authtype,_that.loadingStatus,_that.msg,_that.userList,_that.filteredUserList,_that.sortedUserList);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Authtype authtype,  AuthLoadingStatus loadingStatus,  String msg,  List<UserModel> userList,  List<UserModel> filteredUserList,  List<UserModel> sortedUserList)?  $default,) {final _that = this;
switch (_that) {
case _authState() when $default != null:
return $default(_that.authtype,_that.loadingStatus,_that.msg,_that.userList,_that.filteredUserList,_that.sortedUserList);case _:
  return null;

}
}

}

/// @nodoc


class _authState implements AuthState {
  const _authState({this.authtype = Authtype.none, this.loadingStatus = AuthLoadingStatus.none, this.msg = '', final  List<UserModel> userList = const [], final  List<UserModel> filteredUserList = const [], final  List<UserModel> sortedUserList = const []}): _userList = userList,_filteredUserList = filteredUserList,_sortedUserList = sortedUserList;
  

@override@JsonKey() final  Authtype authtype;
@override@JsonKey() final  AuthLoadingStatus loadingStatus;
@override@JsonKey() final  String msg;
 final  List<UserModel> _userList;
@override@JsonKey() List<UserModel> get userList {
  if (_userList is EqualUnmodifiableListView) return _userList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_userList);
}

 final  List<UserModel> _filteredUserList;
@override@JsonKey() List<UserModel> get filteredUserList {
  if (_filteredUserList is EqualUnmodifiableListView) return _filteredUserList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filteredUserList);
}

 final  List<UserModel> _sortedUserList;
@override@JsonKey() List<UserModel> get sortedUserList {
  if (_sortedUserList is EqualUnmodifiableListView) return _sortedUserList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sortedUserList);
}


/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$authStateCopyWith<_authState> get copyWith => __$authStateCopyWithImpl<_authState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _authState&&(identical(other.authtype, authtype) || other.authtype == authtype)&&(identical(other.loadingStatus, loadingStatus) || other.loadingStatus == loadingStatus)&&(identical(other.msg, msg) || other.msg == msg)&&const DeepCollectionEquality().equals(other._userList, _userList)&&const DeepCollectionEquality().equals(other._filteredUserList, _filteredUserList)&&const DeepCollectionEquality().equals(other._sortedUserList, _sortedUserList));
}


@override
int get hashCode => Object.hash(runtimeType,authtype,loadingStatus,msg,const DeepCollectionEquality().hash(_userList),const DeepCollectionEquality().hash(_filteredUserList),const DeepCollectionEquality().hash(_sortedUserList));

@override
String toString() {
  return 'AuthState(authtype: $authtype, loadingStatus: $loadingStatus, msg: $msg, userList: $userList, filteredUserList: $filteredUserList, sortedUserList: $sortedUserList)';
}


}

/// @nodoc
abstract mixin class _$authStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$authStateCopyWith(_authState value, $Res Function(_authState) _then) = __$authStateCopyWithImpl;
@override @useResult
$Res call({
 Authtype authtype, AuthLoadingStatus loadingStatus, String msg, List<UserModel> userList, List<UserModel> filteredUserList, List<UserModel> sortedUserList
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
@override @pragma('vm:prefer-inline') $Res call({Object? authtype = null,Object? loadingStatus = null,Object? msg = null,Object? userList = null,Object? filteredUserList = null,Object? sortedUserList = null,}) {
  return _then(_authState(
authtype: null == authtype ? _self.authtype : authtype // ignore: cast_nullable_to_non_nullable
as Authtype,loadingStatus: null == loadingStatus ? _self.loadingStatus : loadingStatus // ignore: cast_nullable_to_non_nullable
as AuthLoadingStatus,msg: null == msg ? _self.msg : msg // ignore: cast_nullable_to_non_nullable
as String,userList: null == userList ? _self._userList : userList // ignore: cast_nullable_to_non_nullable
as List<UserModel>,filteredUserList: null == filteredUserList ? _self._filteredUserList : filteredUserList // ignore: cast_nullable_to_non_nullable
as List<UserModel>,sortedUserList: null == sortedUserList ? _self._sortedUserList : sortedUserList // ignore: cast_nullable_to_non_nullable
as List<UserModel>,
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( GoogleSignIn value)?  googleSignIn,TResult Function( AddUserdetails value)?  addUserdetails,TResult Function( GetUserdetails value)?  getUserdetails,TResult Function( SearchUserdetails value)?  searchUserdetails,TResult Function( SortUserdetails value)?  sortUserdetails,required TResult orElse(),}){
final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn(_that);case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that);case GetUserdetails() when getUserdetails != null:
return getUserdetails(_that);case SearchUserdetails() when searchUserdetails != null:
return searchUserdetails(_that);case SortUserdetails() when sortUserdetails != null:
return sortUserdetails(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( GoogleSignIn value)  googleSignIn,required TResult Function( AddUserdetails value)  addUserdetails,required TResult Function( GetUserdetails value)  getUserdetails,required TResult Function( SearchUserdetails value)  searchUserdetails,required TResult Function( SortUserdetails value)  sortUserdetails,}){
final _that = this;
switch (_that) {
case GoogleSignIn():
return googleSignIn(_that);case AddUserdetails():
return addUserdetails(_that);case GetUserdetails():
return getUserdetails(_that);case SearchUserdetails():
return searchUserdetails(_that);case SortUserdetails():
return sortUserdetails(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( GoogleSignIn value)?  googleSignIn,TResult? Function( AddUserdetails value)?  addUserdetails,TResult? Function( GetUserdetails value)?  getUserdetails,TResult? Function( SearchUserdetails value)?  searchUserdetails,TResult? Function( SortUserdetails value)?  sortUserdetails,}){
final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn(_that);case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that);case GetUserdetails() when getUserdetails != null:
return getUserdetails(_that);case SearchUserdetails() when searchUserdetails != null:
return searchUserdetails(_that);case SortUserdetails() when sortUserdetails != null:
return sortUserdetails(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  googleSignIn,TResult Function( String name,  String phoneNumber,  int age,  File? profileImage)?  addUserdetails,TResult Function()?  getUserdetails,TResult Function( String query)?  searchUserdetails,TResult Function( String sortOption)?  sortUserdetails,required TResult orElse(),}) {final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn();case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that.name,_that.phoneNumber,_that.age,_that.profileImage);case GetUserdetails() when getUserdetails != null:
return getUserdetails();case SearchUserdetails() when searchUserdetails != null:
return searchUserdetails(_that.query);case SortUserdetails() when sortUserdetails != null:
return sortUserdetails(_that.sortOption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  googleSignIn,required TResult Function( String name,  String phoneNumber,  int age,  File? profileImage)  addUserdetails,required TResult Function()  getUserdetails,required TResult Function( String query)  searchUserdetails,required TResult Function( String sortOption)  sortUserdetails,}) {final _that = this;
switch (_that) {
case GoogleSignIn():
return googleSignIn();case AddUserdetails():
return addUserdetails(_that.name,_that.phoneNumber,_that.age,_that.profileImage);case GetUserdetails():
return getUserdetails();case SearchUserdetails():
return searchUserdetails(_that.query);case SortUserdetails():
return sortUserdetails(_that.sortOption);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  googleSignIn,TResult? Function( String name,  String phoneNumber,  int age,  File? profileImage)?  addUserdetails,TResult? Function()?  getUserdetails,TResult? Function( String query)?  searchUserdetails,TResult? Function( String sortOption)?  sortUserdetails,}) {final _that = this;
switch (_that) {
case GoogleSignIn() when googleSignIn != null:
return googleSignIn();case AddUserdetails() when addUserdetails != null:
return addUserdetails(_that.name,_that.phoneNumber,_that.age,_that.profileImage);case GetUserdetails() when getUserdetails != null:
return getUserdetails();case SearchUserdetails() when searchUserdetails != null:
return searchUserdetails(_that.query);case SortUserdetails() when sortUserdetails != null:
return sortUserdetails(_that.sortOption);case _:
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
  const AddUserdetails(this.name, this.phoneNumber, this.age, this.profileImage);
  

 final  String name;
 final  String phoneNumber;
 final  int age;
 final  File? profileImage;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddUserdetailsCopyWith<AddUserdetails> get copyWith => _$AddUserdetailsCopyWithImpl<AddUserdetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddUserdetails&&(identical(other.name, name) || other.name == name)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&(identical(other.age, age) || other.age == age)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}


@override
int get hashCode => Object.hash(runtimeType,name,phoneNumber,age,profileImage);

@override
String toString() {
  return 'AuthEvent.addUserdetails(name: $name, phoneNumber: $phoneNumber, age: $age, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class $AddUserdetailsCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $AddUserdetailsCopyWith(AddUserdetails value, $Res Function(AddUserdetails) _then) = _$AddUserdetailsCopyWithImpl;
@useResult
$Res call({
 String name, String phoneNumber, int age, File? profileImage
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
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? phoneNumber = null,Object? age = null,Object? profileImage = freezed,}) {
  return _then(AddUserdetails(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,null == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int,freezed == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as File?,
  ));
}


}

/// @nodoc


class GetUserdetails implements AuthEvent {
  const GetUserdetails();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetUserdetails);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthEvent.getUserdetails()';
}


}




/// @nodoc


class SearchUserdetails implements AuthEvent {
  const SearchUserdetails(this.query);
  

 final  String query;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchUserdetailsCopyWith<SearchUserdetails> get copyWith => _$SearchUserdetailsCopyWithImpl<SearchUserdetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchUserdetails&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'AuthEvent.searchUserdetails(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchUserdetailsCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SearchUserdetailsCopyWith(SearchUserdetails value, $Res Function(SearchUserdetails) _then) = _$SearchUserdetailsCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchUserdetailsCopyWithImpl<$Res>
    implements $SearchUserdetailsCopyWith<$Res> {
  _$SearchUserdetailsCopyWithImpl(this._self, this._then);

  final SearchUserdetails _self;
  final $Res Function(SearchUserdetails) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchUserdetails(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SortUserdetails implements AuthEvent {
  const SortUserdetails(this.sortOption);
  

 final  String sortOption;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SortUserdetailsCopyWith<SortUserdetails> get copyWith => _$SortUserdetailsCopyWithImpl<SortUserdetails>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SortUserdetails&&(identical(other.sortOption, sortOption) || other.sortOption == sortOption));
}


@override
int get hashCode => Object.hash(runtimeType,sortOption);

@override
String toString() {
  return 'AuthEvent.sortUserdetails(sortOption: $sortOption)';
}


}

/// @nodoc
abstract mixin class $SortUserdetailsCopyWith<$Res> implements $AuthEventCopyWith<$Res> {
  factory $SortUserdetailsCopyWith(SortUserdetails value, $Res Function(SortUserdetails) _then) = _$SortUserdetailsCopyWithImpl;
@useResult
$Res call({
 String sortOption
});




}
/// @nodoc
class _$SortUserdetailsCopyWithImpl<$Res>
    implements $SortUserdetailsCopyWith<$Res> {
  _$SortUserdetailsCopyWithImpl(this._self, this._then);

  final SortUserdetails _self;
  final $Res Function(SortUserdetails) _then;

/// Create a copy of AuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sortOption = null,}) {
  return _then(SortUserdetails(
null == sortOption ? _self.sortOption : sortOption // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
