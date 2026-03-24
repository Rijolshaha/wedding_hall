import 'package:equatable/equatable.dart';

abstract class HallDetailEvent extends Equatable {
  const HallDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadHallDetail extends HallDetailEvent {
  final int hallId;
  const LoadHallDetail(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class RefreshHallDetail extends HallDetailEvent {
  final int hallId;
  const RefreshHallDetail(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

/// FIX #7: Renamed to match what hall_detail_screen.dart uses
class ToggleFavoriteDetail extends HallDetailEvent {
  final int hallId;
  const ToggleFavoriteDetail(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

/// Keep old name as alias so HallDetailBloc internal usage still works
typedef ToggleHallFavorite = ToggleFavoriteDetail;

class LoadAvailability extends HallDetailEvent {
  final int hallId;
  final int month;
  final int year;

  const LoadAvailability({
    required this.hallId,
    required this.month,
    required this.year,
  });

  @override
  List<Object?> get props => [hallId, month, year];
}

class CheckFavoriteStatus extends HallDetailEvent {
  final int hallId;
  const CheckFavoriteStatus(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

/// FIX #7: New event — add a review from hall detail screen
class AddReview extends HallDetailEvent {
  final double rating;
  final String content;

  const AddReview({required this.rating, required this.content});

  @override
  List<Object?> get props => [rating, content];
}
