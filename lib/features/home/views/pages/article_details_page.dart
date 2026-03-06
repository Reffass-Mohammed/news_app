import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/cubit/favorite_actions/favorite_actions_cubit.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/theme/app_colors.dart';
import 'package:news_app/core/views/widgets/app_bar_button.dart';

class ArticleDetailsPage extends StatelessWidget {
  const ArticleDetailsPage({super.key, required this.article});
  final Article article;

  @override
  Widget build(BuildContext context) {
    final favoriteCubit = BlocProvider.of<FavoriteActionsCubit>(context);
    final size = MediaQuery.of(context).size;
    final publishedDate = article.publishedAt != null
        ? DateTime.now().difference(article.publishedAt!).inDays > 7
              ? '${DateTime.now().difference(article.publishedAt!).inDays} days ago'
              : DateTime.now().difference(article.publishedAt!).inHours > 24
              ? '${DateTime.now().difference(article.publishedAt!).inHours ~/ 24} days ago'
              : DateTime.now().difference(article.publishedAt!).inHours > 0
              ? '${DateTime.now().difference(article.publishedAt!).inHours} hours ago'
              : 'Just now'
        : 'New';
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            height: size.height * 0.6,
            width: double.infinity,
            child: CachedNetworkImage(
              imageUrl:
                  article.urlToImage ??
                  'https://media.istockphoto.com/id/1243067197/photo/portrait-of-a-young-woman-who-is-using-the-futuristic-latest-innovation-technology-with.jpg?s=612x612&w=is&k=20&c=ET-3XYjATBHjsQOZ_izRE510FvHvV_dbmvku_rs4Yy4=',
              fit: BoxFit.cover,
              errorWidget: (context, url, error) => Container(
                color: AppColors.grey,
                child: const Icon(
                  Icons.image_not_supported,
                  size: 64,
                  color: AppColors.black,
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            height: size.height * 0.6,
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    AppBarButton(
                      padding: 8.0,
                      icon: Icons.arrow_back,
                      onTap: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    BlocBuilder<FavoriteActionsCubit, FavoriteActionsState>(
                      bloc: favoriteCubit,
                      buildWhen: (previous, current) =>
                          current is FavoriteUpdated ||
                          current is FavoriteError,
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
                    const SizedBox(width: 8.0),
                    AppBarButton(padding: 8.0, icon: Icons.share, onTap: () {}),
                    const SizedBox(width: 8.0),
                  ],
                ),
                const Spacer(),
                Text(
                  article.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  publishedDate,
                  style: const TextStyle(fontSize: 12, color: AppColors.white),
                ),
                const SizedBox(height: 32.0),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              height: size.height * 0.45,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.0),
                  topRight: Radius.circular(24.0),
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.grey[300],
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl:
                                  article.urlToImage ??
                                  'https://media.istockphoto.com/id/1243067197/photo/portrait-of-a-young-woman-who-is-using-the-futuristic-latest-innovation-technology-with.jpg?s=612x612&w=is&k=20&c=ET-3XYjATBHjsQOZ_izRE510FvHvV_dbmvku_rs4Yy4=',
                              fit: BoxFit.cover,
                              width: 48,
                              height: 48,
                              errorWidget: (context, url, error) => const Icon(
                                Icons.person,
                                size: 24,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          article.author != null &&
                                  article.author!.contains(',')
                              ? article.author!.split(',')[0]
                              : article.author ?? 'Unknown Author',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16.0),
                    Text(
                      article.description ?? 'No description available.',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16.0),
                    Text(
                      article.content ?? 'No content available.',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
