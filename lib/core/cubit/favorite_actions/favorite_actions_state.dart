part of 'favorite_actions_cubit.dart';

sealed class FavoriteActionsState {
  const FavoriteActionsState();
}

final class FavoriteActionsInitial extends FavoriteActionsState {}

final class FavoriteLoading extends FavoriteActionsState {}

final class FavoriteLoaded extends FavoriteActionsState {
  final List<Article> articles;

  const FavoriteLoaded(this.articles);
}

final class DoingFavorite extends FavoriteActionsState {
  final String title;

  const DoingFavorite(this.title);
}

final class FavoriteAdded extends FavoriteActionsState {
  final String title;
  final List<Article> articles;

  const FavoriteAdded(this.title, this.articles);
}

final class FavoriteRemoved extends FavoriteActionsState {
  final String title;
  final List<Article> articles;

  const FavoriteRemoved(this.title, this.articles);
}

final class FavoriteUpdated extends FavoriteActionsState {
  final List<Article> articles;

  const FavoriteUpdated(this.articles);
}

final class DoingFavoriteError extends FavoriteActionsState {
  final String message;
  final String title;

  const DoingFavoriteError(this.message, this.title);
}

final class FavoriteError extends FavoriteActionsState {
  final String message;

  const FavoriteError(this.message);
}
