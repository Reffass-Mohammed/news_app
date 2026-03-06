import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/cubit/favorite_actions/favorite_actions_cubit.dart';
import 'package:news_app/core/views/widgets/article_widget_item.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    context.read<FavoriteActionsCubit>().loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: BlocBuilder<FavoriteActionsCubit, FavoriteActionsState>(
        builder: (context, state) {
          final favorites = context.read<FavoriteActionsCubit>().getFavorites();

          if (favorites.isEmpty) {
            return const Center(child: Text('No favorite articles yet'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16.0),
            itemCount: favorites.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16.0),
            itemBuilder: (context, index) {
              return ArticleWidgetItem(article: favorites[index]);
            },
          );
        },
      ),
    );
  }
}
