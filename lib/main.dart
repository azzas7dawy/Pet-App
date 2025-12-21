import 'dart:io';

import 'package:animal_app/config/router/app_router.dart';
import 'package:animal_app/features/home/presentation/cubits/favorites_cubit/favorites_cubit.dart';
import 'package:animal_app/http_overrides.dart';
import 'package:animal_app/payment_paypal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/home/data/datasources/local_data/hive_pet_service.dart';

void main()async {
    HttpOverrides.global = MyHttpOverrides();
   await HivePetService.initHive();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FavoritesCubit(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        // home: PaypalPaymentDemo(),
        onGenerateRoute: AppRouter().generateRoute,
        initialRoute: AppRouter.splashRoute,
        
      ),
    );
  }
}