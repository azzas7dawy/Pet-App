import 'package:animal_app/core/app_color.dart';
import 'package:animal_app/core/theme.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:animal_app/features/home/presentation/cubits/cubit/allbeards_cubit.dart';
import 'package:animal_app/features/home/presentation/cubits/favorites_cubit/favorites_cubit.dart';
import 'package:animal_app/features/home/presentation/pages/favoritesPage.dart';
import 'package:animal_app/features/home/presentation/widgets/custom_bottom_nav_bar.dart';
import 'package:animal_app/features/home/presentation/widgets/custom_search_bar.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/category_chip.dart';
import '../widgets/pet_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AllbeardsCubit>().getAllBeards();
    });
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['Dogs', 'Cats', 'Birds', 'Fish', 'Rabbits'];

    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color:AppColors.textColor),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Color.fromARGB(255, 188, 22, 22)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Find Your Forever Pet', style: AppTheme().heading1),
              const SizedBox(height: 20),
              CustomizableSearchBar(
                width: 359,
                height: 49,
                backgroundColor: Color(0xFFF6F6F6),
                borderRadius: 12,
                hintText: 'search',
                onChanged: (query) {},
                onFilterPressed: () {},
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return CategoryChip(
                      label: categories[index],
                      isSelected: index == 0,
                    );
                  },
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 10),
                ),
              ),
              const SizedBox(height: 20),
              BlocBuilder<AllbeardsCubit, AllbeardsState>(
                builder: (context, state) {
                  if (state is AllbeardsLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is AllbeardsFailure) {
                    return Center(child: Text(state.errorMessage));
                  } else if (state is AllbeardsSuccess) {
                    if (state.pets.isEmpty) {
                      return const Center(child: Text('No pets found.'));
                    }

                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.pets.length,
                      itemBuilder: (context, index) {
                        return PetCard(pet: state.pets[index]);
                      },
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(),
    );
  }
}
