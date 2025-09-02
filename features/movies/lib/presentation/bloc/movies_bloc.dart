import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/data/usecase/movies_usecase.dart';
import 'package:movies/presentation/bloc/movies_event.dart';
import 'package:movies/presentation/bloc/movies_state.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState> {
  final MoviesUsecase _moviesUsecase;
  MoviesBloc(this._moviesUsecase) : super(InitialMoviesState()) {
    on<MoviesGetterEvent>(_onMoviesGetter);
  }

  Future<void> _onMoviesGetter(
    MoviesGetterEvent event,
    Emitter<MoviesState> emit,
  ) async {
    emit(LoadingMoviesState());
    final result = await _moviesUsecase.execute("");
    result.fold((failure) => emit(ErrorMoviesState(failure.message)), (movies) {
      if (movies.isEmpty) {
        EmptyMoviesState();
      } else {
        emit(SuccessMoviesState(movies: movies));
      }
    });
  }
}
