import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/models.dart';

// Events
abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object?> get props => [];
}

class FavoritesLoadRequested extends FavoritesEvent {
  final int page;

  const FavoritesLoadRequested({this.page = 1});

  @override
  List<Object?> get props => [page];
}

class FavoritesAddRequested extends FavoritesEvent {
  final int hallId;

  const FavoritesAddRequested(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class FavoritesRemoveRequested extends FavoritesEvent {
  final int hallId;

  const FavoritesRemoveRequested(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

class FavoritesCheckRequested extends FavoritesEvent {
  final int hallId;

  const FavoritesCheckRequested(this.hallId);

  @override
  List<Object?> get props => [hallId];
}

// States
abstract class FavoritesState extends Equatable {
  const FavoritesState();

  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<FavoriteModel> favorites;
  final int count;
  final bool hasMore;

  const FavoritesLoaded({
    required this.favorites,
    required this.count,
    required this.hasMore,
  });

  @override
  List<Object?> get props => [favorites, count, hasMore];
}

class FavoritesError extends FavoritesState {
  final String message;

  const FavoritesError(this.message);

  @override
  List<Object?> get props => [message];
}

class FavoriteToggled extends FavoritesState {
  final int hallId;
  final bool isFavorite;

  const FavoriteToggled({
    required this.hallId,
    required this.isFavorite,
  });

  @override
  List<Object?> get props => [hallId, isFavorite];
}

// BLoC
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc() : super(FavoritesInitial()) {
    on<FavoritesLoadRequested>(_onLoadRequested);
    on<FavoritesAddRequested>(_onAddRequested);
    on<FavoritesRemoveRequested>(_onRemoveRequested);
    on<FavoritesCheckRequested>(_onCheckRequested);
  }

  Future<void> _onLoadRequested(
    FavoritesLoadRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(FavoritesLoading());
    try {
      // TODO: Load favorites
      emit(const FavoritesLoaded(favorites: [], count: 0, hasMore: false));
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  Future<void> _onAddRequested(
    FavoritesAddRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      // TODO: Add to favorites
      emit(FavoriteToggled(hallId: event.hallId, isFavorite: true));
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  Future<void> _onRemoveRequested(
    FavoritesRemoveRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      // TODO: Remove from favorites
      emit(FavoriteToggled(hallId: event.hallId, isFavorite: false));
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  Future<void> _onCheckRequested(
    FavoritesCheckRequested event,
    Emitter<FavoritesState> emit,
  ) async {
    try {
      // TODO: Check if favorite
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }
}
