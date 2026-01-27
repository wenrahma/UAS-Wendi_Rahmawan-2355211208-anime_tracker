import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import './anime_card.dart';

class AnimeList extends StatelessWidget {
  final List<AnimeModel> animeList;
  
  const AnimeList({
    super.key,
    required this.animeList,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: animeList.length,
      itemBuilder: (context, index) {
        return AnimeCard(anime: animeList[index]);
      },
    );
  }
}