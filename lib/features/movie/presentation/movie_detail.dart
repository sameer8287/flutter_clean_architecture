import 'package:flutter/material.dart';

import '../domain/entity/movie_detail_entity.dart';

class MovieDetailView extends StatelessWidget {
  final MovieDetailEntity movie;

  const MovieDetailView({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _TitleSection(title: movie.title),
          const SizedBox(height: 8),
          _TaglineSection(tagline: movie.tagline),
          const SizedBox(height: 12),
          _MetaInfo(movie: movie),
          const SizedBox(height: 16),
          _OverviewSection(overview: movie.overview),
        ],
      ),
    );
  }
}

class _TitleSection extends StatelessWidget {
  final String? title;

  const _TitleSection({this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title?.isNotEmpty == true ? title! : 'No Data',
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }
}
class _TaglineSection extends StatelessWidget {
  final String? tagline;

  const _TaglineSection({this.tagline});

  @override
  Widget build(BuildContext context) {
    if (tagline == null || tagline!.isEmpty) return const SizedBox();

    return Text(
      '"$tagline"',
      style: Theme.of(context)
          .textTheme
          .bodyMedium
          ?.copyWith(fontStyle: FontStyle.italic),
    );
  }
}

class _MetaInfo extends StatelessWidget {
  final MovieDetailEntity movie;

  const _MetaInfo({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        _InfoChip(label: 'Rating', value: movie.voteAverage?.toStringAsFixed(1)),
        _InfoChip(label: 'Runtime', value: movie.runtime != null ? '${movie.runtime} min' : null),
        _InfoChip(
          label: 'Release',
          value: movie.releaseDate?.year.toString(),
        ),
      ],
    );
  }
}

class _OverviewSection extends StatelessWidget {
  final String? overview;

  const _OverviewSection({this.overview});

  @override
  Widget build(BuildContext context) {
    if (overview == null || overview!.isEmpty) {
      return const Text('No overview available');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Overview',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          overview!,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final String? value;

  const _InfoChip({
    required this.label,
    this.value,
  });

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.isEmpty) return const SizedBox();

    return Chip(
      label: Text('$label: $value'),
    );
  }
}
