import 'package:animal_app/config/router/app_router.dart';
import 'package:animal_app/core/app_color.dart';
import 'package:animal_app/core/theme.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:animal_app/features/home/presentation/cubits/favorites_cubit/favorites_cubit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PetCard extends StatelessWidget {
  final Pet pet;
  final bool isFavorite;
  final int index;

  const PetCard({
    super.key,
    required this.pet,
    this.isFavorite = false,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final String? imageUrl = pet.referenceImageId != null
        ? 'https://cdn2.thecatapi.com/images/${pet.referenceImageId}.jpg'
        : null;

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
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, AppRouter.detailsRoute, arguments: pet);
        },
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: imageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: imageUrl,
                      height: 150,
                      width: 150,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) {
                        print("❌ Image load error: $error");
                        print("🔗 Tried: $imageUrl");
                        return Container(
                          height: 150,
                          width: 150,
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image, size: 48),
                        );
                      },
                    )
                  : Container(
                      height: 150,
                      width: 150,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image_not_supported, size: 48),
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    pet.name,
                    style: AppTheme().bodyText.copyWith(fontSize: 18),
                  ),
                  Text(pet.origin.toString(), style: AppTheme().subTitle),
                  const SizedBox(height: 8),
                  Text(
                    'Life span: ${pet.lifeSpan} years',
                    style: const TextStyle(
                      color: AppColors.subtextColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
       // استبدل الجزء الخاص بالمفضلة بهذا الكود البسيط:

BlocBuilder<FavoritesCubit, FavoritesState>(
  builder: (context, state) {
    // 1. نتحقق من حالة التحميل
    if (state is FavoritesInitial) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: Center(
          child: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.subtextColor,
            ),
          ),
        ),
      );
    }
    
    // 2. نتحقق من حالة الخطأ
    if (state is FavoritesError) {
      return IconButton(
        onPressed: () {
          // المحاولة مرة أخرى
          context.read<FavoritesCubit>().toggleFavorite(pet);
        },
        icon: const Icon(
          Icons.error_outline,
          color: Colors.orange,
          size: 24,
        ),
      );
    }
    
    // 3. نتحقق من حالة البيانات المحملة
    if (state is FavoritesLoaded) {
      final isCurrentlyFavorite = state.favoritePets.any((p) => p.id == pet.id);
      
      return IconButton(
        onPressed: () {
          context.read<FavoritesCubit>().toggleFavorite(pet);
        },
        icon: Icon(
          isCurrentlyFavorite ? Icons.favorite : Icons.favorite_border,
          color: isCurrentlyFavorite ? Colors.red : AppColors.subtextColor,
          size: 28,
        ),
      );
    }
    
    // 4. الحالة الافتراضية
    return IconButton(
      onPressed: () {
        context.read<FavoritesCubit>().toggleFavorite(pet);
      },
      icon: Icon(
        Icons.favorite_border,
        color: AppColors.subtextColor,
        size: 28,
      ),
    );
  },
)     
//    BlocBuilder<FavoritesCubit, FavoritesState>(
//   builder: (context, state) {
//     if (state is FavoritesLoaded) {
//       final isFavorite = state.favoritePets.any((p) => p.id == pet.id);
      
//       return GestureDetector(
//         onTap: () {
//           context.read<FavoritesCubit>().toggleFavorite(pet);
//         },
//         child: Icon(
//           isFavorite ? Icons.favorite : Icons.favorite_border,
//           color: isFavorite ? Colors.red : AppColors.subtextColor,
//         ),
//       );
//     }
    
//     return GestureDetector(
//       onTap: () {
//         context.read<FavoritesCubit>().toggleFavorite(pet);
//       },
//       child: Icon(
//         Icons.favorite_border,
//         color: AppColors.subtextColor,
//       ),
//     );
//   },
// )
          ],
        ),
      ),
    );
  }
}
