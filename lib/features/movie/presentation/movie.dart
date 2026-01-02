// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:provider/provider.dart';
//
// import '../cubit/counter_cubit.dart';
// import 'view_model/movie_view_model.dart';
//
// class Movie extends StatefulWidget {
//   const Movie({super.key});
//
//   @override
//   State<Movie> createState() => _MovieState();
// }
//
// class _MovieState extends State<Movie> {
//   @override
//   void initState() {
//     super.initState();
//   }
//
//   final counterCubit = CounterCubit();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: BlocBuilder<CounterCubit, int>(
//         bloc: counterCubit,
//         builder: (context, state) {
//           return Text("$state", style: TextStyle(color: Colors.black));
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           counterCubit.increment();
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter_bloc.dart';
import '../cubit/counter_cubit.dart';

class Movie extends StatelessWidget {
  const Movie({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => CounterBloc(), child: const MovieView());
  }
}

class MovieView extends StatelessWidget {
  const MovieView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: .center,
          mainAxisAlignment: .center,
          children: [
            Text("data"),
            // Text("${context.watch<CounterCubit>().state}", style: const TextStyle(fontSize: 30, color: Colors.black)),
            BlocBuilder<CounterBloc, int>(
              // bloc: CounterCubit(),
              builder: (context, state) {
                return Text("$state", style: const TextStyle(fontSize: 30, color: Colors.black));
              },
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: .end,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterBloc>().add(CounterIncrement());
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
