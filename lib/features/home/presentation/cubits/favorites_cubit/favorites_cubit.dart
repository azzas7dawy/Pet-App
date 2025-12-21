import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

part 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit() : super(FavoritesInitial()) {
    _loadFavorites();
  }
  List<Pet> _favorites = [];
  static const String _storageKey = 'favorite_pets';
  Future<void> _loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(_storageKey);
      
      if (stored != null && stored.isNotEmpty) {
        final List<dynamic> data = json.decode(stored);
        _favorites = data.map((item) => Pet.fromJson(item)).toList();
      }
      
      emit(FavoritesLoaded(List.from(_favorites)));
    } catch (e) {
      emit(FavoritesError('Could not load favorites'));
    }
  }
  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = json.encode(_favorites.map((p) => p.toJson()).toList());
      await prefs.setString(_storageKey, data);
    } catch (e) {
    }
  }

  void toggleFavorite(Pet pet) {
    final exists = _favorites.any((p) => p.id == pet.id);
    
    if (exists) {
      _favorites.removeWhere((p) => p.id == pet.id);
    } else {
      _favorites.add(pet);
    }
    
    emit(FavoritesLoaded(List.from(_favorites)));
    _saveFavorites();
  }
  
  void addToFavorites(Pet pet) {
    final exists = _favorites.any((p) => p.id == pet.id);
    
    if (!exists) {
      _favorites.add(pet);
      emit(FavoritesLoaded(List.from(_favorites)));
      _saveFavorites();
    }
  }

  void removeFromFavorites(Pet pet) {
    final exists = _favorites.any((p) => p.id == pet.id);
    
    if (exists) {
      _favorites.removeWhere((p) => p.id == pet.id);
      emit(FavoritesLoaded(List.from(_favorites)));
      _saveFavorites();
    }
  }
  Future<void> clearAll() async {
    _favorites.clear();
    emit(FavoritesLoaded([]));
    
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_storageKey);
    } catch (e) {
    }
  }
  
  Future<void> refresh() async => await _loadFavorites();
  Future<Map<String, dynamic>> getStorageInfo() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(_storageKey);
    
    return {
      'hasData': stored != null,
      'storedLength': stored?.length ?? 0,
      'favoritesCount': _favorites.length,
    };
  }
  
  // Getters
  List<Pet> get favoritePets => List.unmodifiable(_favorites);
  bool isFavorite(Pet pet) => _favorites.any((p) => p.id == pet.id);
  bool isFavoriteById(String id) => _favorites.any((p) => p.id == id);
  int get count => _favorites.length;
}