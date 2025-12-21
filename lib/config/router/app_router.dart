import 'package:animal_app/features/details/presentation/pages/details_screen.dart';
import 'package:animal_app/features/home/data/datasources/pet_service.dart';
import 'package:animal_app/features/home/data/datasources/repos/home_repo.dart';
import 'package:animal_app/features/home/data/models/pet_model.dart';
import 'package:animal_app/features/home/presentation/cubits/cubit/allbeards_cubit.dart';
import 'package:animal_app/features/home/presentation/cubits/favorites_cubit/favorites_cubit.dart';
import 'package:animal_app/features/home/presentation/pages/favoritesPage.dart';
import 'package:animal_app/features/home/presentation/pages/home_screen.dart';
import 'package:animal_app/features/ombording/presentation/pages/ombording_page.dart';
import 'package:animal_app/payment_paypal.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:animal_app/splash.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String splashRoute = '/';
  static const String onboarding = '/onboarding';
  static const String detailsRoute = '/details';
  static const String homeRoute = '/home';
  static const String favoritesRoute = '/favorites';

  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splashRoute:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
   case homeRoute:
  return MaterialPageRoute(
    builder: (_) => BlocProvider(
      create: (context) =>
          AllbeardsCubit(HomeRepo(PetService(Dio()))),
      child: HomeScreen(),
    ),
  );

      case detailsRoute:
        if (settings.arguments is Pet) {
          final pet = settings.arguments as Pet;
          return MaterialPageRoute(builder: (_) => DetailsScreen(pet: pet));
        } else {
        
          return _errorRoute();
        }
    
    case PaypalPaymentDemo.routeName:
      return MaterialPageRoute(builder: (_) => const PaypalPaymentDemo());

    case favoritesRoute:
      return MaterialPageRoute(
        builder: (_) => const FavoritesPage());


    default:
      return _errorRoute();
  }
  }


  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text('Error')),
          body: const Center(child: Text('Page not found!')),
        );
      },
    );
  }
}
  
  
