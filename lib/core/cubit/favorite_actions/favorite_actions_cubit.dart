import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/services/local_database_services.dart';
import 'package:news_app/core/utils/app_constants.dart';

part 'favorite_actions_state.dart';

class FavoriteActionsCubit extends Cubit<FavoriteActionsState> {
  FavoriteActionsCubit() : super(const FavoriteActionsInitial()) {
    loadFavorites();
  }

  final localDatabaseHive = LocalDatabaseServices();

  Future<void> setFavorite(Article article) async {
    emit(FavoriteLoading(state.favoriteIds));
    try {
      final favorites = _getFavorites();
      final articleId = _articleId(article);

      if (favorites.any((fav) => _articleId(fav) == articleId)) {
        favorites.removeWhere((fav) => _articleId(fav) == articleId);
        await localDatabaseHive.saveData<List<Article>>(
          AppConstants.favoriteKey,
          favorites,
        );
      } else {
        favorites.add(article.copyWith(isFavorite: true));
        await localDatabaseHive.saveData<List<Article>>(
          AppConstants.favoriteKey,
          favorites,
        );
      }

      emit(FavoriteUpdated(_buildFavoriteIds(favorites)));
    } catch (e) {
      emit(FavoriteError(e.toString(), state.favoriteIds));
    }
  }

  Future<void> loadFavorites() async {
    try {
      final favorites = _getFavorites();
      emit(FavoriteUpdated(_buildFavoriteIds(favorites)));
    } catch (e) {
      emit(FavoriteError(e.toString(), state.favoriteIds));
    }
  }

  bool isFavorite(Article article) {
    return state.favoriteIds.contains(_articleId(article));
  }

  List<Article> getFavorites() {
    return _getFavorites();
  }

  List<Article> _getFavorites() {
    try {
      final favorites = localDatabaseHive.getData<List<Article>?>(
        AppConstants.favoriteKey,
      );
      return favorites ?? [];
    } catch (e) {
      emit(FavoriteError(e.toString(), state.favoriteIds));
      return [];
    }
  }

  Set<String> _buildFavoriteIds(List<Article> favorites) {
    return favorites.map(_articleId).where((id) => id.isNotEmpty).toSet();
  }

  String _articleId(Article article) {
    return article.url ?? article.title ?? '';
  }
}
