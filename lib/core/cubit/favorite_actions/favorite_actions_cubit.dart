import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/services/local_database_services.dart';

import 'package:news_app/core/utils/app_constants.dart';

part 'favorite_actions_state.dart';

class FavoriteActionsCubit extends Cubit<FavoriteActionsState> {
  FavoriteActionsCubit._internal() : super(FavoriteActionsInitial());

  static final FavoriteActionsCubit _instance =
      FavoriteActionsCubit._internal();
  factory FavoriteActionsCubit() => _instance;
  final localDatabaseHive = LocalDatabaseServices();
  List<Article> _favorites = [];

  List<Article> get favorites => _favorites;

  Future<void> loadFavorites() async {
    try {
      emit(FavoriteLoading());
      _favorites = await _getFavorites();
      emit(FavoriteLoaded(_favorites));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  Future<void> initializeFavorites() async {
    await loadFavorites();
  }

  List<Article> getFavorites() => _favorites;

  bool isFavorite(Article article) {
    return _favorites.any((element) => element.title == article.title);
  }

  Future<void> setFavorite(Article article) async {
    emit(DoingFavorite(article.title ?? ''));
    try {
      final isFound = _favorites.any(
        (element) => element.title == article.title,
      );
      if (isFound) {
        final index = _favorites.indexWhere(
          (element) => element.title == article.title,
        );
        _favorites.removeAt(index);
        await localDatabaseHive.saveData<List<Article>>(
          AppConstants.favoriteKey,
          _favorites,
        );
        emit(FavoriteRemoved(article.title ?? '', _favorites));
      } else {
        _favorites.add(article);
        await localDatabaseHive.saveData<List<Article>>(
          AppConstants.favoriteKey,
          _favorites,
        );
        emit(FavoriteAdded(article.title ?? '', _favorites));
      }
      emit(FavoriteUpdated(_favorites));
    } catch (e) {
      emit(DoingFavoriteError(e.toString(), article.title ?? ''));
    }
  }

  Future<List<Article>> _getFavorites() async {
    final favorites = await localDatabaseHive.getData<List<dynamic>?>(
      AppConstants.favoriteKey,
    );

    if (favorites == null) {
      return [];
    }

    return favorites.map((e) => e as Article).toList();
  }
}
