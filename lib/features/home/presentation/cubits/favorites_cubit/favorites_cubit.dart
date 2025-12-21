import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial());
  
  final List<Pet> _favoritePets = [];
  void toggleFavorite(Pet pet) {
    final index = _favoritePets.indexWhere((p) => p.id == pet.id);
    if (index != -1) {
      _favoritePets.removeAt(index);
    } else {
      _favoritePets.add(pet);
    }
    
    emit(FavoritesLoaded(List.from(_favoritePets)));
  }
  void addToFavorites(Pet pet) {
    if (!_favoritePets.any((p) => p.id == pet.id)) {
      _favoritePets.add(pet);
      emit(FavoritesLoaded(List.from(_favoritePets)));
    }
  }
  void removeFromFavorites(Pet pet) {
    final index = _favoritePets.indexWhere((p) => p.id == pet.id); 
    if (index != -1) {
      _favoritePets.removeAt(index);
      emit(FavoritesLoaded(List.from(_favoritePets)));
    }
  }
  List<Pet> get favoritePets => List.unmodifiable(_favoritePets);
  
  bool isFavorite(Pet pet) {
    return _favoritePets.any((p) => p.id == pet.id);
  }
  bool isFavoriteById(String petId) {
    return _favoritePets.any((p) => p.id == petId);
  }
}