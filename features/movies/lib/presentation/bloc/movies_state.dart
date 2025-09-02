import 'package:equatable/equatable.dart';
import 'package:movies/domain/model/movie.dart';
import 'package:presentation/state_render/state_render_type.dart';

class MoviesState extends Equatable {
  final String? errorMessage;
  final StateRenderType stateRenderType;
  const MoviesState({
    this.errorMessage,
    this.stateRenderType = StateRenderType.contentState,
  });
  MoviesState copyWith({
    String? errorMessage,
    StateRenderType? renderStateType,
  }) {
    return MoviesState(
      errorMessage: errorMessage ?? this.errorMessage,
      stateRenderType: renderStateType ?? stateRenderType,
    );
  }

  @override
  List<Object?> get props => [errorMessage, stateRenderType];
}

// initial state
class InitialMoviesState extends MoviesState {
  const InitialMoviesState()
    : super(stateRenderType: StateRenderType.contentState);
}

// loading state
class LoadingMoviesState extends MoviesState {
  const LoadingMoviesState()
    : super(stateRenderType: StateRenderType.popUpLoadingState);
}

class EmptyMoviesState extends MoviesState {
  const EmptyMoviesState()
    : super(stateRenderType: StateRenderType.emptyState);
}

// success state
class SuccessMoviesState extends MoviesState {
  List<Movie> movies;
   SuccessMoviesState({required this.movies})
    : super(stateRenderType: StateRenderType.contentState);
}

// error state
class ErrorMoviesState extends MoviesState {
  @override
  final String errorMessage;

  const ErrorMoviesState(this.errorMessage)
    : super(
        errorMessage: errorMessage,
        stateRenderType: StateRenderType.fullScreenErrorState,
      );
}
