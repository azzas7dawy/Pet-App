import 'package:animal_app/config/router/app_router.dart';
import 'package:animal_app/core/app_color.dart';
import 'package:animal_app/core/theme.dart';
import 'package:flutter/material.dart' ;


class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Image.asset('lib/assets/images/ombordingimage.png'
              
              ), // Add this image
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  children: [
                    Text(
                      'Find Your Best\nCompanion With Us',
                      textAlign: TextAlign.center,
                      style: AppTheme().heading1,
                    ),
                    const SizedBox(height: 16),
                     Text(
                      'Discover the perfect pet for your home and heart.',
                      textAlign: TextAlign.center,
                      style: AppTheme().subTitle,
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context,AppRouter.homeRoute);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text('Get started', style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}