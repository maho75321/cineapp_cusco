// ignore_for_file: type=lint
// lib/providers/movies_provider.dart

import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';

part 'movies_provider.g.dart';

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void update(String query) => state = query;
}

@riverpod
class MovieList extends _$MovieList {
  @override
  Future<List<Movie>> build() async {
    final query = ref.watch(searchQueryProvider);

    final all = await MovieService().fetchMovies();

    if (query.isEmpty) return all;

    return all
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
      () => MovieService().fetchMovies(),
    );
  }
}