import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import 'anime_card.dart';

class AnimeList extends StatelessWidget {
  final List<AnimeModel> items;
  final Function(AnimeModel) onItemTap;

  const AnimeList({
    super.key,
    required this.items,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final anime = items[index];
        return AnimeCard(
          anime: anime,
          onTap: () => onItemTap(anime),
        );
      },
    );
  }
}
