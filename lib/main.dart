import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/screens/restaurant_list_screen.dart';
import 'package:food_delivery_app/bloc/restaurant_bloc.dart';
import 'package:food_delivery_app/bloc/restaurant_event.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RestaurantBloc()..add(LoadRestaurants()),
      child: MaterialApp(
        title: 'Food Delivery App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
          useMaterial3: true,
          fontFamily: 'SFPro',
        ),
        home: const RestaurantListScreen(),
      ),
    );
  }
}
