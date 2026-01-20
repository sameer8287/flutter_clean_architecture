import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/counter_bloc.dart';
import 'bloc/movie_bloc.dart';
import 'bloc/movie_event.dart';
import 'bloc/movie_state.dart';

class Movie extends StatelessWidget {
  const Movie({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<MovieBloc, MovieState>(
          builder: (context, state) {
            if (state is MovieLoading) {
              return const CircularProgressIndicator();
            }

            if (state is MovieLoaded) {
              return ListView.builder(
                itemCount: state.movies.length,
                itemBuilder: (context, index) {
                  final movie = state.movies[index];
                  return ListTile(title: Text(movie.title), subtitle: Text("Rating: ${movie.voteAverage}"));
                },
              );
            }

            if (state is MovieError) {
              return Text(state.message);
            }

            return const Text("Press Trending button");
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        children: [
          FloatingActionButton(
            onPressed: () {
              // context.read<CounterBloc>().add(CounterIncrement());
              context.read<MovieBloc>().add(GetTrending(page: 2, language: "en-US"));
            },
            child: Icon(Icons.add),
          ),
          FloatingActionButton(
            onPressed: () {
              context.read<CounterBloc>().add(CounterDecrement());
            },
            child: Icon(Icons.exposure_minus_1),
          ),
        ],
      ),
    );
  }
}