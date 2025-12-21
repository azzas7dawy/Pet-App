
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:animal_app/features/home/presentation/cubits/favorites_cubit/favorites_cubit.dart';
import 'package:animal_app/features/home/presentation/widgets/favorite_petCard.dart';
import 'package:animal_app/features/home/presentation/widgets/pet_card.dart' show PetCard;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});
 static const String routeName = '/favorites';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Your Favorite Pets',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: false,
      ),
      body: BlocBuilder<FavoritesCubit, FavoritesState>(
        builder: (context, state) {
          if (state is FavoritesLoaded) {
            if (state.favoritePets.isEmpty) {
              return const Center(
                child: Text(
                  'No favorites yet 🐾',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                itemCount: state!.favoritePets.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final pet = state.favoritePets[index];
                  return FavoritePetCard(pet: pet);
                },
              ),
            );
          }

          return const Center(child: Text('No favorites yet   🐾'));
        },
      ),
    );
  }
}