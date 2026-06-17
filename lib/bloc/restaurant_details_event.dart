import 'package:equatable/equatable.dart';

// Restaurant Details Events
abstract class RestaurantDetailsEvent extends Equatable {
  const RestaurantDetailsEvent();

  @override
  List<Object?> get props => [];
}

class LoadRestaurantDetails extends RestaurantDetailsEvent {
  final int restaurantId;

  const LoadRestaurantDetails(this.restaurantId);

  @override
  List<Object?> get props => [restaurantId];
}

class UpdateQuantity extends RestaurantDetailsEvent {
  final int quantity;

  const UpdateQuantity(this.quantity);

  @override
  List<Object?> get props => [quantity];
}

class UpdateSelectedSize extends RestaurantDetailsEvent {
  final String size;

  const UpdateSelectedSize(this.size);

  @override
  List<Object?> get props => [size];
}

class ToggleAddon extends RestaurantDetailsEvent {
  final String addonName;

  const ToggleAddon(this.addonName);

  @override
  List<Object?> get props => [addonName];
}

class AddToCart extends RestaurantDetailsEvent {
  final int restaurantId;
  final int quantity;
  final String selectedSize;
  final List<String> selectedAddons;

  const AddToCart({
    required this.restaurantId,
    required this.quantity,
    required this.selectedSize,
    required this.selectedAddons,
  });

  @override
  List<Object?> get props => [
    restaurantId,
    quantity,
    selectedSize,
    selectedAddons,
  ];
}

class ToggleFavorite extends RestaurantDetailsEvent {
  final int restaurantId;

  const ToggleFavorite(this.restaurantId);

  @override
  List<Object?> get props => [restaurantId];
}
