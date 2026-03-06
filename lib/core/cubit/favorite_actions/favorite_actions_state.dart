part of 'favorite_actions_cubit.dart';

sealed class FavoriteActionsState {
  final Set<String> favoriteIds;

  const FavoriteActionsState(this.favoriteIds);
}

final class FavoriteActionsInitial extends FavoriteActionsState {
  const FavoriteActionsInitial([super.favoriteIds = const {}]);
}

final class FavoriteLoading extends FavoriteActionsState {
  const FavoriteLoading(super.favoriteIds);
}

final class FavoriteUpdated extends FavoriteActionsState {
  const FavoriteUpdated(super.favoriteIds);
}

final class FavoriteError extends FavoriteActionsState {
  final String message;

  const FavoriteError(this.message, super.favoriteIds);
}
