import 'package:animal_app/core/app_color.dart';
import 'package:animal_app/core/theme.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:animal_app/features/home/presentation/widgets/info_card.dart';
import 'package:animal_app/payment_paypal.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final Pet pet;
  final bool isFavorite;
  final int index;

  const DetailsScreen({
    Key? key,
    required this.pet,
    this.isFavorite = false,
    this.index = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ✅ استخدم الصورة من reference_image_id بدل wikipediaUrl
    final String? imageUrl = pet.referenceImageId != null
        ? 'https://cdn2.thecatapi.com/images/${pet.referenceImageId}.jpg'
        : null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: AppColors.textColor),
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : AppColors.textColor,
            ),
            onPressed: () { 
              // Handle favorite toggle
                
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: imageUrl != null
                          ? Image.network(
                              imageUrl,
                              height: 250,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                print('❌ Image load error: $error');
                                return Container(
                                  height: 250,
                                  width: double.infinity,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.broken_image, size: 80),
                                );
                              },
                            )
                          : Container(
                              height: 250,
                              width: double.infinity,
                              color: Colors.grey[300],
                              child: const Icon(Icons.image_not_supported, size: 80),
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
              
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Text(pet.name,
                      //  style: AppTheme().heading1),
                      Text(
                        (pet.origin?.isNotEmpty ?? false) ? pet.origin! : "Unknown",
                        style: AppTheme().heading1.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // ✅ الوزن
                  Row(
                    children: [
                      InfoCard(label: 'Weight', value: '${pet.weight.metric} kg'),
                      const SizedBox(width: 16),
                      InfoCard(label: 'Life Span', value: '${pet.lifeSpan} years'),
                    ],
                  ),
                  const SizedBox(height: 20),
               
                  Text('About', style: AppTheme().heading1),
                  const SizedBox(height: 8),
                  Text(
                    pet.description?.isNotEmpty == true
                        ? pet.description!
                        : 'No description available for this breed.',
                    style: AppTheme().bodyText,
                  ),
                ],
              ),
            ),
          ),  // ✅ زر "Adopt me"
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context,  PaypalPaymentDemo.routeName);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text(
                  'Adopt me',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
