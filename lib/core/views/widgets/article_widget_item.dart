import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/cubit/favorite_actions/favorite_actions_cubit.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/routes/app_routes.dart';
import 'package:news_app/core/views/widgets/app_bar_button.dart';

class ArticleWidgetItem extends StatelessWidget {
  const ArticleWidgetItem({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    final favoriteCubit = BlocProvider.of<FavoriteActionsCubit>(context);
    final publishedDate = DateFormat.yMMMd(
      'en_US',
    ).format(article.publishedAt ?? DateTime.now());
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.articleDetails,
          arguments: article,
        );
      },
      child: Row(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: CachedNetworkImage(
                  imageUrl:
                      article.urlToImage ??
                      'https://media.istockphoto.com/id/1243067197/photo/portrait-of-a-young-woman-who-is-using-the-futuristic-latest-innovation-technology-with.jpg?s=612x612&w=is&k=20&c=ET-3XYjATBHjsQOZ_izRE510FvHvV_dbmvku_rs4Yy4=',
                  width: 120,
                  height: 140,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => Container(
                    width: 120,
                    height: 140,
                    color: Colors.grey[300],
                    child: const Icon(Icons.image_not_supported),
                  ),
                  placeholder: (context, url) => Container(
                    width: 120,
                    height: 140,
                    color: Colors.grey[300],
                    child: const Center(child: CircularProgressIndicator()),
                  ),
                ),
              ),
              PositionedDirectional(
                top: 8,
                end: 8,
                child: BlocBuilder<FavoriteActionsCubit, FavoriteActionsState>(
                  bloc: favoriteCubit,
                  buildWhen: (previous, current) =>
                      current is FavoriteAdded ||
                      current is FavoriteRemoved ||
                      current is FavoriteUpdated,
                  builder: (context, state) {
                    final isAddedToFavorites = favoriteCubit.isFavorite(
                      article,
                    );

                    return AppBarButton(
                      onTap: () async =>
                          await favoriteCubit.setFavorite(article),
                      icon: isAddedToFavorites
                          ? Icons.favorite
                          : Icons.favorite_border,
                      padding: 4.0,
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.source?.name ?? '',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 8.0),
                Text(
                  article.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  article.author != null && article.author!.isNotEmpty
                      ? (article.author!.length > 20
                            ? "${article.author!.substring(0, 20)}... . $publishedDate"
                            : "${article.author ?? ''} . $publishedDate")
                      : ' $publishedDate',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
