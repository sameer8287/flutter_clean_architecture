import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'view_model/movie_view_model.dart';

class Movie extends StatefulWidget {
  const Movie({super.key});

  @override
  State<Movie> createState() => _MovieState();
}

class _MovieState extends State<Movie> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await context.read<MovieViewModel>().initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: const Text("Home"));
  }
}
