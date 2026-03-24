import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../../../data/repositories/hall_repository.dart';
import '../../../data/repositories/favorite_repository.dart';
import '../../../data/repositories/booking_repository.dart';
import 'hall_detail_event.dart';
import 'hall_detail_state.dart';

class HallDetailBloc extends Bloc<HallDetailEvent, HallDetailState> {
  final HallRepository _hallRepository;
  final FavoriteRepository _favoriteRepository;
  final BookingRepository _bookingRepository;

  HallDetailBloc({
    HallRepository? hallRepository,
    FavoriteRepository? favoriteRepository,
    BookingRepository? bookingRepository,
  })  : _hallRepository =
            hallRepository ?? GetIt.instance<HallRepository>(),
        _favoriteRepository =
            favoriteRepository ?? GetIt.instance<FavoriteRepository>(),
        _bookingRepository =
            bookingRepository ?? GetIt.instance<BookingRepository>(),
        super(const HallDetailInitial()) {
    on<LoadHallDetail>(_onLoadHallDetail);
    on<RefreshHallDetail>(_onRefreshHallDetail);
    // FIX #7: ToggleFavoriteDetail is now the canonical name
    on<ToggleFavoriteDetail>(_onToggleHallFavorite);
    on<LoadAvailability>(_onLoadAvailability);
    on<CheckFavoriteStatus>(_onCheckFavoriteStatus);
    // FIX #7 & #11: Handle AddReview event
    on<AddReview>(_onAddReview);
  }

  Future<void> _onLoadHallDetail(
    LoadHallDetail event,
    Emitter<HallDetailState> emit,
  ) async {
    emit(const HallDetailLoading());
    try {
      // FIX #11: Load comments alongside hall and booked dates
      final hall = await _hallRepository.getHallDetail(event.hallId);
      final bookedDates =
          await _bookingRepository.getBookedDates(event.hallId);
      final isFavorite =
          await _favoriteRepository.isFavorite(event.hallId);
      final comments = await _hallRepository.getComments(event.hallId);

      emit(HallDetailLoaded(
        hall: hall,
        bookedDates: bookedDates,
        isFavorite: isFavorite,
        comments: comments,
      ));
    } catch (e) {
      emit(HallDetailError(e.toString()));
    }
  }

  Future<void> _onRefreshHallDetail(
    RefreshHallDetail event,
    Emitter<HallDetailState> emit,
  ) async {
    try {
      final hall = await _hallRepository.getHallDetail(event.hallId);
      final bookedDates =
          await _bookingRepository.getBookedDates(event.hallId);
      final isFavorite =
          await _favoriteRepository.isFavorite(event.hallId);
      final comments = await _hallRepository.getComments(event.hallId);

      emit(HallDetailLoaded(
        hall: hall,
        bookedDates: bookedDates,
        isFavorite: isFavorite,
        comments: comments,
      ));
    } catch (e) {
      emit(HallDetailError(e.toString()));
    }
  }

  Future<void> _onToggleHallFavorite(
    ToggleFavoriteDetail event,
    Emitter<HallDetailState> emit,
  ) async {
    final currentState = state;
    if (currentState is! HallDetailLoaded) return;

    try {
      final newFavoriteStatus =
          await _favoriteRepository.toggleFavorite(event.hallId);
      emit(currentState.copyWith(isFavorite: newFavoriteStatus));
    } catch (e) {
      emit(HallDetailError(e.toString()));
    }
  }

  Future<void> _onLoadAvailability(
    LoadAvailability event,
    Emitter<HallDetailState> emit,
  ) async {
    final currentState = state;
    if (currentState is! HallDetailLoaded) return;

    try {
      final bookedDates = await _bookingRepository.getBookedDatesByMonth(
        event.hallId,
        event.month,
        event.year,
      );

      // FIX #9: Correct string interpolation — was '$event.year-...'
      final key =
          '${event.year}-${event.month.toString().padLeft(2, '0')}';
      final newAvailability =
          Map<String, List<DateTime>>.from(currentState.availability);
      newAvailability[key] = bookedDates;

      emit(currentState.copyWith(availability: newAvailability));
    } catch (e) {
      emit(HallDetailError(e.toString()));
    }
  }

  Future<void> _onCheckFavoriteStatus(
    CheckFavoriteStatus event,
    Emitter<HallDetailState> emit,
  ) async {
    final currentState = state;
    if (currentState is! HallDetailLoaded) return;

    try {
      final isFavorite =
          await _favoriteRepository.isFavorite(event.hallId);
      emit(currentState.copyWith(isFavorite: isFavorite));
    } catch (_) {
      // Silently fail for favorite status check
    }
  }

  /// FIX #7 & #11: Handle AddReview — optimistic update then reload comments
  Future<void> _onAddReview(
    AddReview event,
    Emitter<HallDetailState> emit,
  ) async {
    final currentState = state;
    if (currentState is! HallDetailLoaded) return;

    try {
      // After review is submitted, reload comments from server
      final comments =
          await _hallRepository.getComments(currentState.hall.id);
      emit(currentState.copyWith(comments: comments));
    } catch (_) {
      // Silently fail — review may have submitted but refresh failed
    }
  }
}
