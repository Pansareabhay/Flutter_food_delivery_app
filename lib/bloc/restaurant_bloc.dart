import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/bloc/restaurant_event.dart';
import 'package:food_delivery_app/bloc/restaurant_state.dart';
import 'package:food_delivery_app/services/restaurant_api_service.dart';

// BLoC
class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final RestaurantApiService _apiService;

  RestaurantBloc({RestaurantApiService? apiService})
    : _apiService = apiService ?? RestaurantApiService(),
      super(RestaurantInitial()) {
    on<LoadRestaurants>(_onLoadRestaurants);
    on<SearchRestaurants>(_onSearchRestaurants);
    on<FilterRestaurantsByCategory>(_onFilterRestaurantsByCategory);
  }

  Future<void> _onLoadRestaurants(
    LoadRestaurants event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    try {
      final restaurants = await _apiService.getRestaurants();
      emit(RestaurantLoaded(restaurants: restaurants));
    } catch (e) {
      emit(RestaurantError(e.toString()));
    }
  }

  Future<void> _onSearchRestaurants(
    SearchRestaurants event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    try {
      final restaurants = await _apiService.searchRestaurants(event.query);
      emit(
        RestaurantLoaded(restaurants: restaurants, searchQuery: event.query),
      );
    } catch (e) {
      emit(RestaurantError(e.toString()));
    }
  }

  Future<void> _onFilterRestaurantsByCategory(
    FilterRestaurantsByCategory event,
    Emitter<RestaurantState> emit,
  ) async {
    emit(RestaurantLoading());
    try {
      final restaurants = await _apiService.getRestaurantsByCategory(
        event.category,
      );
      emit(
        RestaurantLoaded(
          restaurants: restaurants,
          selectedCategory: event.category,
        ),
      );
    } catch (e) {
      emit(RestaurantError(e.toString()));
    }
  }
}
