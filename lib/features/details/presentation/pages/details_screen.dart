import 'package:animal_app/core/app_color.dart';
import 'package:animal_app/core/theme.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:animal_app/features/home/presentation/widgets/info_card.dart';
import 'package:flutter/material.dart';


class DetailsScreen extends StatelessWidget {
  final Pet pet;
  bool isFavorite = false;
  final int index = 0; // Example index, replace with actual index if needed
   DetailsScreen({Key? key, required this.pet}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: backgroundColor,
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
            onPressed: () {},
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
                    child: Image.asset(pet.wikipediaUrl??'', height: 250),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(pet.name, style: AppTheme().heading1),
                      Text(
                        '\$${pet.adaptability.toString().substring(2)}',
                        style: AppTheme().heading1.copyWith(color: AppColors.primary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      InfoCard(label: 'Gender', value: pet.adaptability.toString().substring(2)),
                      const SizedBox(width: 16),
                      InfoCard(label: 'Age', value: pet.rex.toString()),
                      const SizedBox(width: 16),
                      InfoCard(label: 'Weight', value: pet.weight.metric),
                    ],
                  ),
                  const SizedBox(height: 20),
                   Text('About', style: AppTheme().heading1),
                  const SizedBox(height: 8),
                   Text(
                    'The Beagle is a breed of small scent hound, similar in appearance to the much larger foxhound. The beagle was developed primarily for hunting hare, known as beagling.',
                    style: AppTheme().bodyText,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: const Text('Adopt me', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}