import 'package:animal_app/core/app_color.dart';
import 'package:animal_app/core/theme.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:flutter/material.dart';


class PetCard extends StatelessWidget {
  final Pet pet;
  bool isFavorite = false;
    final int index = 0; // Example index, replace with actual index if needed
   PetCard({super.key, required this.pet});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              pet.cfaUrl ?? 'https://via.placeholder.com/100',
              height: 100,
              width: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pet.name, style: AppTheme().bodyText .copyWith(fontSize: 18)),
                Text(pet.id, style: AppTheme().subTitle),
                const SizedBox(height: 8),
                Text(
                  '\$${pet.dogFriendly}',
                  style: const TextStyle(
                    color: AppColors.subtextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Icon(
          pet.bidability != null ? Icons.favorite : Icons.favorite_border,
            color: pet.bidability != null ? Colors.red : AppColors.subtextColor,
          ),
        ],
      ),
    );
  }
}