import 'package:equatable/equatable.dart';
import '../../../data/models/profile_model.dart';

abstract class UserState extends Equatable {
  const UserState();

  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {
  const UserInitial();
}

class UserLoading extends UserState {
  const UserLoading();
}

class ProfileLoaded extends UserState {
  final ProfileModel profile;

  const ProfileLoaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class ProfileUpdated extends UserState {
  final ProfileModel profile;

  const ProfileUpdated(this.profile);

  @override
  List<Object?> get props => [profile];
}

class AvatarUploaded extends UserState {
  final ProfileModel profile;

  const AvatarUploaded(this.profile);

  @override
  List<Object?> get props => [profile];
}

class AvatarRemoved extends UserState {
  final ProfileModel profile;

  const AvatarRemoved(this.profile);

  @override
  List<Object?> get props => [profile];
}

class PasswordChanged extends UserState {
  const PasswordChanged();
}

class PhoneUpdated extends UserState {
  final String phone;

  const PhoneUpdated(this.phone);

  @override
  List<Object?> get props => [phone];
}

class PhoneVerified extends UserState {
  const PhoneVerified();
}

class AccountDeleted extends UserState {
  const AccountDeleted();
}

class UserError extends UserState {
  final String message;

  const UserError(this.message);

  @override
  List<Object?> get props => [message];
}
