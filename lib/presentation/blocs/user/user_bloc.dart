import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../data/repositories/user_repository.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _userRepository;

  UserBloc({
    UserRepository? userRepository,
  })  : _userRepository = userRepository ?? GetIt.instance<UserRepository>(),
        super(const UserInitial()) {
    on<LoadProfile>(_onLoadProfile);
    on<RefreshProfile>(_onRefreshProfile);
    on<UpdateProfile>(_onUpdateProfile);
    on<UploadAvatar>(_onUploadAvatar);
    on<RemoveAvatar>(_onRemoveAvatar);
    on<ChangePassword>(_onChangePassword);
    on<UpdatePhone>(_onUpdatePhone);
    on<VerifyPhone>(_onVerifyPhone);
    on<DeleteAccount>(_onDeleteAccount);
  }

  Future<void> _onLoadProfile(
    LoadProfile event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      final profile = await _userRepository.getProfile();
      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onRefreshProfile(
    RefreshProfile event,
    Emitter<UserState> emit,
  ) async {
    try {
      final profile = await _userRepository.getProfile();
      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onUpdateProfile(
    UpdateProfile event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      final profile = await _userRepository.updateProfile(event.request);
      emit(ProfileUpdated(profile));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onUploadAvatar(
    UploadAvatar event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      final profile = await _userRepository.uploadAvatar(event.filePath);
      emit(AvatarUploaded(profile));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onRemoveAvatar(
    RemoveAvatar event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      final profile = await _userRepository.removeAvatar();
      emit(AvatarRemoved(profile));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onChangePassword(
    ChangePassword event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      await _userRepository.changePassword(
        currentPassword: event.currentPassword,
        newPassword: event.newPassword,
      );
      emit(const PasswordChanged());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onUpdatePhone(
    UpdatePhone event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      await _userRepository.updatePhone(event.phone);
      emit(PhoneUpdated(event.phone));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onVerifyPhone(
    VerifyPhone event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      await _userRepository.verifyPhone(event.code);
      emit(const PhoneVerified());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onDeleteAccount(
    DeleteAccount event,
    Emitter<UserState> emit,
  ) async {
    emit(const UserLoading());
    try {
      await _userRepository.deleteAccount(event.password);
      emit(const AccountDeleted());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
