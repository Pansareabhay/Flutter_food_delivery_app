import 'package:equatable/equatable.dart';
import 'package:food_delivery_app/models/restaurant.dart';

// Restaurant Details States
abstract class RestaurantDetailsState extends Equatable {
  const RestaurantDetailsState();

  @override
  List<Object?> get props => [];
}

class RestaurantDetailsInitial extends RestaurantDetailsState {
  const RestaurantDetailsInitial();
}

class RestaurantDetailsLoading extends RestaurantDetailsState {
  const RestaurantDetailsLoading();
}

class RestaurantDetailsLoaded extends RestaurantDetailsState {
  final Restaurant restaurant;
  final int quantity;
  final String selectedSize;
  final List<String> selectedAddons;
  final bool isFavorite;
  final double totalPrice;

  const RestaurantDetailsLoaded({
    required this.restaurant,
    this.quantity = 1,
    this.selectedSize = 'Medium',
    this.selectedAddons = const [],
    this.isFavorite = false,
    this.totalPrice = 0.0,
  });

  @override
  List<Object?> get props => [
    restaurant,
    quantity,
    selectedSize,
    selectedAddons,
    isFavorite,
    totalPrice,
  ];

  RestaurantDetailsLoaded copyWith({
    Restaurant? restaurant,
    int? quantity,
    String? selectedSize,
    List<String>? selectedAddons,
    bool? isFavorite,
    double? totalPrice,
  }) {
    return RestaurantDetailsLoaded(
      restaurant: restaurant ?? this.restaurant,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedAddons: selectedAddons ?? this.selectedAddons,
      isFavorite: isFavorite ?? this.isFavorite,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }
}

class RestaurantDetailsError extends RestaurantDetailsState {
  final String message;

  const RestaurantDetailsError(this.message);

  @override
  List<Object?> get props => [message];
}

class CartItemAdded extends RestaurantDetailsState {
  final String message;
  final int quantity;
  final String restaurantName;
  final String selectedSize;

  const CartItemAdded({
    required this.message,
    required this.quantity,
    required this.restaurantName,
    required this.selectedSize,
  });

  @override
  List<Object?> get props => [message, quantity, restaurantName, selectedSize];
}

class FavoriteToggled extends RestaurantDetailsState {
  final bool isFavorite;
  final String message;

  const FavoriteToggled({required this.isFavorite, required this.message});

  @override
  List<Object?> get props => [isFavorite, message];
}
