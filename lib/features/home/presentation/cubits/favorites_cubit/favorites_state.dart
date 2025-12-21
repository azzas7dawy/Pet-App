part of 'favorites_cubit.dart';

@immutable
abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<Pet> favoritePets;
  
  FavoritesLoaded(this.favoritePets);
}
class FavoritesError extends FavoritesState {
  final String message;
  
  FavoritesError(this.message);
}