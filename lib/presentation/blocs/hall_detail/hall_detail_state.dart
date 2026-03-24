import 'package:equatable/equatable.dart';
import '../../../data/models/hall_model.dart';
import '../../../data/models/comment_model.dart';

abstract class HallDetailState extends Equatable {
  const HallDetailState();

  @override
  List<Object?> get props => [];
}

class HallDetailInitial extends HallDetailState {
  const HallDetailInitial();
}

class HallDetailLoading extends HallDetailState {
  const HallDetailLoading();
}

/// FIX #8: Added missing 'comments' field used in hall_detail_screen.dart
class HallDetailLoaded extends HallDetailState {
  final HallModel hall;
  final List<DateTime> bookedDates;
  final bool isFavorite;
  final Map<String, List<DateTime>> availability;
  final List<CommentModel> comments;

  const HallDetailLoaded({
    required this.hall,
    this.bookedDates = const [],
    this.isFavorite = false,
    this.availability = const {},
    this.comments = const [],
  });

  @override
  List<Object?> get props =>
      [hall, bookedDates, isFavorite, availability, comments];

  HallDetailLoaded copyWith({
    HallModel? hall,
    List<DateTime>? bookedDates,
    bool? isFavorite,
    Map<String, List<DateTime>>? availability,
    List<CommentModel>? comments,
  }) {
    return HallDetailLoaded(
      hall: hall ?? this.hall,
      bookedDates: bookedDates ?? this.bookedDates,
      isFavorite: isFavorite ?? this.isFavorite,
      availability: availability ?? this.availability,
      comments: comments ?? this.comments,
    );
  }
}

class HallDetailError extends HallDetailState {
  final String message;

  const HallDetailError(this.message);

  @override
  List<Object?> get props => [message];
}

class FavoriteToggled extends HallDetailState {
  final int hallId;
  final bool isFavorite;

  const FavoriteToggled({required this.hallId, required this.isFavorite});

  @override
  List<Object?> get props => [hallId, isFavorite];
}
