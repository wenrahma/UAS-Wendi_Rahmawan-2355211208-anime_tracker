import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/anime_provider.dart';
import '../providers/search_provider.dart';
import '../providers/auth_provider.dart';

import '../screens/watchlist_screen.dart';
import '../widgets/search_bar.dart';
import '../widgets/anime_list.dart';
import '../models/anime_model.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topAnimeAsync = ref.watch(topAnimeProvider);
    final searchQuery = ref.watch(searchQueryProvider);
    final searchResultAsync = ref.watch(searchResultProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Anime Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const WatchlistScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authServiceProvider).logout();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const SearchBarWidget(),
          Expanded(
            child: searchQuery.isEmpty
                ? _buildTopAnime(topAnimeAsync)
                : _buildSearchResults(searchResultAsync),
          ),
        ],
      ),
    );
  }

  Widget _buildTopAnime(AsyncValue<List<AnimeModel>> asyncValue) {
    return asyncValue.when(
      data: (animeList) => AnimeList(animeList: animeList),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text(error.toString())),
    );
  }

  Widget _buildSearchResults(AsyncValue<List<AnimeModel>> asyncValue) {
    return asyncValue.when(
      data: (animeList) {
        if (animeList.isEmpty) {
          return const Center(child: Text('Anime tidak ditemukan'));
        }
        return AnimeList(animeList: animeList);
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text(error.toString())),
    );
  }
}