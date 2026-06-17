import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/bloc/restaurant_details_event.dart';
import 'package:food_delivery_app/bloc/restaurant_details_state.dart';
import 'package:food_delivery_app/services/restaurant_api_service.dart';

class RestaurantDetailsBloc
    extends Bloc<RestaurantDetailsEvent, RestaurantDetailsState> {
  final RestaurantApiService _apiService;

  // Available sizes and their price modifiers
  static const Map<String, double> _sizePrices = {
    'Small': -2.00,
    'Medium': 0.00,
    'Large': 3.00,
  };

  // Available add-ons and their prices
  static const Map<String, double> _addonPrices = {
    'Extra Cheese': 2.50,
    'Bacon': 3.00,
    'Mushrooms': 1.50,
    'Pepperoni': 2.00,
    'Olives': 1.00,
  };

  static const double _basePrice = 15.99;

  RestaurantDetailsBloc({RestaurantApiService? apiService})
    : _apiService = apiService ?? RestaurantApiService(),
      super(const RestaurantDetailsInitial()) {
    on<LoadRestaurantDetails>(_onLoadRestaurantDetails);
    on<UpdateQuantity>(_onUpdateQuantity);
    on<UpdateSelectedSize>(_onUpdateSelectedSize);
    on<ToggleAddon>(_onToggleAddon);
    on<AddToCart>(_onAddToCart);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  void _onLoadRestaurantDetails(
    LoadRestaurantDetails event,
    Emitter<RestaurantDetailsState> emit,
  ) async {
    try {
      emit(const RestaurantDetailsLoading());

      final restaurant = await _apiService.getRestaurantById(
        event.restaurantId,
      );

      if (restaurant == null) {
        emit(const RestaurantDetailsError('Restaurant not found'));
        return;
      }

      final totalPrice = _calculateTotalPrice(1, 'Medium', []);

      emit(
        RestaurantDetailsLoaded(
          restaurant: restaurant,
          quantity: 1,
          selectedSize: 'Medium',
          selectedAddons: const [],
          isFavorite: false,
          totalPrice: totalPrice,
        ),
      );
    } catch (e) {
      emit(RestaurantDetailsError('Failed to load restaurant details: $e'));
    }
  }

  void _onUpdateQuantity(
    UpdateQuantity event,
    Emitter<RestaurantDetailsState> emit,
  ) {
    final currentState = state;
    if (currentState is RestaurantDetailsLoaded) {
      final totalPrice = _calculateTotalPrice(
        event.quantity,
        currentState.selectedSize,
        currentState.selectedAddons,
      );

      emit(
        currentState.copyWith(quantity: event.quantity, totalPrice: totalPrice),
      );
    }
  }

  void _onUpdateSelectedSize(
    UpdateSelectedSize event,
    Emitter<RestaurantDetailsState> emit,
  ) {
    final currentState = state;
    if (currentState is RestaurantDetailsLoaded) {
      final totalPrice = _calculateTotalPrice(
        currentState.quantity,
        event.size,
        currentState.selectedAddons,
      );

      emit(
        currentState.copyWith(selectedSize: event.size, totalPrice: totalPrice),
      );
    }
  }

  void _onToggleAddon(ToggleAddon event, Emitter<RestaurantDetailsState> emit) {
    final currentState = state;
    if (currentState is RestaurantDetailsLoaded) {
      final updatedAddons = List<String>.from(currentState.selectedAddons);

      if (updatedAddons.contains(event.addonName)) {
        updatedAddons.remove(event.addonName);
      } else {
        updatedAddons.add(event.addonName);
      }

      final totalPrice = _calculateTotalPrice(
        currentState.quantity,
        currentState.selectedSize,
        updatedAddons,
      );

      emit(
        currentState.copyWith(
          selectedAddons: updatedAddons,
          totalPrice: totalPrice,
        ),
      );
    }
  }

  void _onAddToCart(
    AddToCart event,
    Emitter<RestaurantDetailsState> emit,
  ) async {
    final currentState = state;
    if (currentState is RestaurantDetailsLoaded) {
      try {
        // Simulate adding to cart (in a real app, this would be an API call)
        await Future.delayed(const Duration(milliseconds: 500));

        emit(
          CartItemAdded(
            message: 'Successfully added to cart!',
            quantity: event.quantity,
            restaurantName: currentState.restaurant.name,
            selectedSize: event.selectedSize,
          ),
        );

        // Return to the loaded state after showing the success message
        await Future.delayed(const Duration(milliseconds: 100));
        emit(currentState);
      } catch (e) {
        emit(RestaurantDetailsError('Failed to add item to cart: $e'));
      }
    }
  }

  void _onToggleFavorite(
    ToggleFavorite event,
    Emitter<RestaurantDetailsState> emit,
  ) async {
    final currentState = state;
    if (currentState is RestaurantDetailsLoaded) {
      try {
        // Simulate API call to toggle favorite
        await Future.delayed(const Duration(milliseconds: 300));

        final newFavoriteStatus = !currentState.isFavorite;

        emit(
          FavoriteToggled(
            isFavorite: newFavoriteStatus,
            message: newFavoriteStatus
                ? 'Added to favorites!'
                : 'Removed from favorites!',
          ),
        );

        // Return to the loaded state with updated favorite status
        await Future.delayed(const Duration(milliseconds: 100));
        emit(currentState.copyWith(isFavorite: newFavoriteStatus));
      } catch (e) {
        emit(RestaurantDetailsError('Failed to update favorite status: $e'));
      }
    }
  }

  double _calculateTotalPrice(int quantity, String size, List<String> addons) {
    double sizePrice = _sizePrices[size] ?? 0.0;

    double addonsPrice = 0.0;
    for (String addonName in addons) {
      addonsPrice += _addonPrices[addonName] ?? 0.0;
    }

    return (_basePrice + sizePrice + addonsPrice) * quantity;
  }

  // Helper getters for UI
  static List<String> get availableSizes => _sizePrices.keys.toList();

  static List<Map<String, dynamic>> get availableAddons {
    return _addonPrices.entries
        .map((entry) => {'name': entry.key, 'price': entry.value})
        .toList();
  }

  static double get basePrice => _basePrice;
}
