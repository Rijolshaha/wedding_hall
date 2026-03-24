import 'package:equatable/equatable.dart';
import '../../../data/models/profile_model.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfile extends UserEvent {
  const LoadProfile();
}

class RefreshProfile extends UserEvent {
  const RefreshProfile();
}

class UpdateProfile extends UserEvent {
  final UpdateProfileRequest request;

  const UpdateProfile(this.request);

  @override
  List<Object?> get props => [request];
}

class UploadAvatar extends UserEvent {
  final String filePath;

  const UploadAvatar(this.filePath);

  @override
  List<Object?> get props => [filePath];
}

class RemoveAvatar extends UserEvent {
  const RemoveAvatar();
}

class ChangePassword extends UserEvent {
  final String currentPassword;
  final String newPassword;

  const ChangePassword({
    required this.currentPassword,
    required this.newPassword,
  });

  @override
  List<Object?> get props => [currentPassword, newPassword];
}

class UpdatePhone extends UserEvent {
  final String phone;

  const UpdatePhone(this.phone);

  @override
  List<Object?> get props => [phone];
}

class VerifyPhone extends UserEvent {
  final String code;

  const VerifyPhone(this.code);

  @override
  List<Object?> get props => [code];
}

class DeleteAccount extends UserEvent {
  final String password;

  const DeleteAccount(this.password);

  @override
  List<Object?> get props => [password];
}
