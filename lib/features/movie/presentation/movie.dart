import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/movie_bloc.dart';
import 'bloc/movie_event.dart';
import 'bloc/movie_state.dart';
import 'movie_detail.dart';

class Movie extends StatefulWidget {
  const Movie({super.key});

  @override
  State<Movie> createState() => _MovieState();
}

class _MovieState extends State<Movie> {
  @override
  void initState() {
    super.initState();
    context.read<MovieBloc>().add(GetTrending(page: 2, language: "en-US"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<MovieBloc, MovieState>(
          builder: (context, state) {
            if (state is MovieLoading) {
              return const CircularProgressIndicator();
            }
            if (state is MovieDetails) {
              return MovieDetailView(movie: state.movieDetails);
            }

            if (state is MovieLoaded) {
              return ListView.builder(
                itemCount: state.movies.length,
                itemBuilder: (context, index) {
                  final movie = state.movies[index];
                  return ListTile(
                    onTap: () {
                      context.read<MovieBloc>().add(GetMovieDetail(id: movie.id, language: "en-US"));
                      // context.goNamed(RouteName.movieDetail, queryParameters: {"id": movie.id.toString()});
                    },
                    title: Text(movie.title),
                    subtitle: Text("Rating: ${movie.voteAverage}"),
                  );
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
    );
  }
}
