import 'package:equatable/equatable.dart';
import 'package:food_delivery_app/models/restaurant.dart';

// Restaurant States
abstract class RestaurantState extends Equatable {
  const RestaurantState();

  @override
  List<Object?> get props => [];
}

class RestaurantInitial extends RestaurantState {
  const RestaurantInitial();
}

class RestaurantLoading extends RestaurantState {
  const RestaurantLoading();
}

class RestaurantLoaded extends RestaurantState {
  final List<Restaurant> restaurants;
  final String? searchQuery;
  final String? selectedCategory;

  const RestaurantLoaded({
    required this.restaurants,
    this.searchQuery,
    this.selectedCategory,
  });

  @override
  List<Object?> get props => [restaurants, searchQuery, selectedCategory];

  RestaurantLoaded copyWith({
    List<Restaurant>? restaurants,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return RestaurantLoaded(
      restaurants: restaurants ?? this.restaurants,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class RestaurantError extends RestaurantState {
  final String message;

  const RestaurantError(this.message);

  @override
  List<Object?> get props => [message];
}
