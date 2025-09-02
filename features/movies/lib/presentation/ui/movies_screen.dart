import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies/presentation/bloc/movies_bloc.dart';
import 'package:movies/presentation/bloc/movies_event.dart';
import 'package:movies/presentation/bloc/movies_state.dart';
import 'package:movies/presentation/ui/movies_card.dart';
import 'package:presentation/state_render/state_render.dart';
import 'package:presentation/state_render/state_render_type.dart';

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentState = context.read<MoviesBloc>().state;
      if (currentState is InitialMoviesState) {
        context.read<MoviesBloc>().add(MoviesGetterEvent());
      }
    });
    return Scaffold(
      appBar: AppBar(title: const Text('Movies')),
      body: BlocBuilder<MoviesBloc, MoviesState>(
        builder: (context, state) {
          final bloc = context.read<MoviesBloc>();

          return Stack(
            children: [
              if (state is SuccessMoviesState)
                _buildMoviesScreenContent(bloc, state),
              _buildStateRender(context, state, bloc),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStateRender(
    BuildContext context,
    MoviesState state,
    MoviesBloc bloc,
  ) {
    if (state.stateRenderType == StateRenderType.contentState) {
      return SizedBox.shrink();
    }

    return StateRender(
      stateRenderType: state.stateRenderType,
      message: state is ErrorMoviesState ? state.errorMessage : "",
      retryActionFunction: () {
        bloc.add(MoviesGetterEvent());
      },
    );
  }

  Widget _buildMoviesScreenContent(MoviesBloc bloc, SuccessMoviesState state) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) => MoviesCard(movie: state.movies[index]),
        itemCount: state.movies.length,
      ),
    );
  }
}
