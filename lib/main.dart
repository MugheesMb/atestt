import 'dart:math';
import 'package:flutter/material.dart';
import 'package:scranwheel/core/utils/appRoute.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:scranwheel/presentation/widgets/wheel_spin.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: 'ScranWheel',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        // initialRoute: AppRoutes.splash,
        home: FoodWheelScreen(),
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );
  }
}
