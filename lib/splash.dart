import 'dart:async';

import 'package:animal_app/config/router/app_router.dart';
import 'package:flutter/material.dart';
class SplashScreen extends StatefulWidget {
	const SplashScreen({super.key});
  static const String splashRoute = '/splash'; 
	@override
	State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
	@override
	void initState() {
		super.initState();
		// Wait 3 seconds then navigate to the named route '/home'.
		Timer(const Duration(seconds: 3), () {
			if (!mounted) return;
			Navigator.pushNamed(context, AppRouter.onboarding );
		});
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			// backgroundColor: Theme.of(context).scaffoldBackgroundColor,
			body: SafeArea(
				child: Center(
			
					child: Image.asset(
						'lib/assets/images/heart.png',
						fit: BoxFit.contain,
        
						// errorBuilder: (context, error, stackTrace) => Icon(
						// 	Icons.pets,
						// 	size: 120,
						// 	color: Theme.of(context).colorScheme.primary,
						// ),
					),
				),
			),
		);
	}
}

