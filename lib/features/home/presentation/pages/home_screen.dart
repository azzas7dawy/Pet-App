import 'package:animal_app/core/app_color.dart';
import 'package:animal_app/core/theme.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:animal_app/features/home/presentation/cubits/cubit/allbeards_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/category_chip.dart';
import '../widgets/pet_card.dart';

class HomeScreen extends StatefulWidget {
  // Use const for the constructor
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
          icon: const Icon(Icons.menu, color: AppColors.textColor),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications_none,
              color: AppColors.textColor,
            ),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 3. Improved theme access for better performance
              Text('Find Your\nForever Pet', style: AppTheme().heading1),
              const SizedBox(height: 20),
              // Search Bar would go here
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
              
              // 2. Fixed the BlocBuilder logic and syntax
              BlocBuilder<AllbeardsCubit, AllbeardsState>(
                builder: (context, state) {
                  if (state is AllbeardsLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } 
                  else if (state is AllbeardsFailure) {
                    return Center(
                      child: Text(state.errorMessage),
                    );
                  } 
                  else if (state is AllbeardsSuccess) {
                    // If the list is empty, show a message
                    if (state.pets.isEmpty) {
                      return const Center(child: Text('No pets found.'));
                    }
                    // Otherwise, build the list
                    return ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.pets.length,
                      itemBuilder: (context, index) {
                        return PetCard(pet: state.pets[index]);
                      },
                    );
                  }
                  // This is the initial state before anything happens. 
                  // It must return a widget.
                  return const SizedBox.shrink(); 
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textColor,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}