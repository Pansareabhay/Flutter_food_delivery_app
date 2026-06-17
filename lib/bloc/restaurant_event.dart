import 'package:equatable/equatable.dart';

// Restaurant Events
abstract class RestaurantEvent extends Equatable {
  const RestaurantEvent();

  @override
  List<Object?> get props => [];
}

class LoadRestaurants extends RestaurantEvent {
  const LoadRestaurants();

  @override
  List<Object?> get props => [];
}

class SearchRestaurants extends RestaurantEvent {
  final String query;

  const SearchRestaurants(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterRestaurantsByCategory extends RestaurantEvent {
  final String category;

  const FilterRestaurantsByCategory(this.category);

  @override
  List<Object?> get props => [category];
}
