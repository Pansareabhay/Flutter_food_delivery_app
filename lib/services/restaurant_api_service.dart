import 'package:food_delivery_app/models/restaurant.dart';

class RestaurantApiService {
  // Using JSONPlaceholder with custom restaurant data structure
  // In a real app, this would be your actual restaurant API endpoint
  static const String baseUrl = 'https://dummyjson.com/c/3f05-c464-4f11-b7eb';

  // mock restaurant data since json paceholder doesn't have restaurant endpoints
  static final List<Map<String, dynamic>> _mockRestaurants = [
    {
      'id': 1,
      'name': 'Rose Garden Restaurant',
      'description': 'Fresh and delicious meals with garden-fresh ingredients',
      'cuisine': 'International',
      'rating': 4.7,
      'deliveryTime': 20,
      'deliveryFee': 0.0,
      'imageUrl':
          'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=400&h=300&fit=crop',
      'address': '123 Garden Street, Food District',
    },
    {
      'id': 2,
      'name': 'Tasty Burger Co.',
      'description': 'Juicy burgers made with premium beef and fresh toppings',
      'cuisine': 'Burger',
      'rating': 4.5,
      'deliveryTime': 15,
      'deliveryFee': 2.99,
      'imageUrl':
          'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&h=300&fit=crop',
      'address': '456 Burger Lane, Downtown',
    },
    {
      'id': 3,
      'name': 'Pizza Palace',
      'description': 'Authentic Italian pizza with hand-tossed dough',
      'cuisine': 'Pizza',
      'rating': 4.8,
      'deliveryTime': 25,
      'deliveryFee': 1.99,
      'imageUrl':
          'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400&h=300&fit=crop',
      'address': '789 Pizza Street, Little Italy',
    },
    {
      'id': 4,
      'name': 'Healthy Bowls',
      'description':
          'Nutritious and delicious bowl meals for a healthy lifestyle',
      'cuisine': 'Healthy',
      'rating': 4.6,
      'deliveryTime': 18,
      'deliveryFee': 3.49,
      'imageUrl':
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400&h=300&fit=crop',
      'address': '321 Health Avenue, Wellness District',
    },
    {
      'id': 5,
      'name': 'Hot Dog Haven',
      'description': 'Classic American hot dogs with a variety of toppings',
      'cuisine': 'Hot Dog',
      'rating': 4.3,
      'deliveryTime': 12,
      'deliveryFee': 1.49,
      'imageUrl':
          'https://images.unsplash.com/photo-1504940892017-d23b9053d5d4?w=400&h=300&fit=crop',
      'address': '654 Hot Dog Blvd, Sports Complex',
    },
    {
      'id': 6,
      'name': 'Gourmet Dogs',
      'description':
          'Premium hot dogs with artisanal sausages and unique toppings',
      'cuisine': 'Hot Dog',
      'rating': 4.7,
      'deliveryTime': 20,
      'deliveryFee': 2.99,
      'imageUrl':
          'https://images.unsplash.com/photo-1551782450-17144efb9c50?w=400&h=300&fit=crop',
      'address': '987 Gourmet Street, Foodie District',
    },
    {
      'id': 7,
      'name': 'Asian Fusion',
      'description': 'Modern Asian cuisine with a contemporary twist',
      'cuisine': 'Asian',
      'rating': 4.9,
      'deliveryTime': 30,
      'deliveryFee': 4.99,
      'imageUrl':
          'https://images.unsplash.com/photo-1559847844-5315695dadae?w=400&h=300&fit=crop',
      'address': '147 Fusion Road, International Quarter',
    },
    {
      'id': 8,
      'name': 'Street Hot Dogs',
      'description': 'Classic street-style hot dogs just like from the cart',
      'cuisine': 'Hot Dog',
      'rating': 4.2,
      'deliveryTime': 10,
      'deliveryFee': 0.99,
      'imageUrl':
          'https://images.unsplash.com/photo-1546833999-b9f581a1996d?w=400&h=300&fit=crop',
      'address': '258 Street Food Plaza, Market District',
    },
  ];

  Future<List<Restaurant>> getRestaurants() async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 800));

      return _mockRestaurants.map((json) => Restaurant.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load restaurants: $e');
    }
  }

  Future<List<Restaurant>> searchRestaurants(String query) async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      final allRestaurants = _mockRestaurants
          .map((json) => Restaurant.fromJson(json))
          .toList();

      if (query.isEmpty) {
        return allRestaurants;
      }

      return allRestaurants.where((restaurant) {
        return restaurant.name.toLowerCase().contains(query.toLowerCase()) ||
            restaurant.cuisine.toLowerCase().contains(query.toLowerCase()) ||
            restaurant.description.toLowerCase().contains(query.toLowerCase());
      }).toList();
    } catch (e) {
      throw Exception('Failed to search restaurants: $e');
    }
  }

  Future<List<Restaurant>> getRestaurantsByCategory(String category) async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 500));

      final allRestaurants = _mockRestaurants
          .map((json) => Restaurant.fromJson(json))
          .toList();

      if (category.toLowerCase() == 'all') {
        return allRestaurants;
      }

      return allRestaurants.where((restaurant) {
        return restaurant.cuisine.toLowerCase() == category.toLowerCase();
      }).toList();
    } catch (e) {
      throw Exception('Failed to load restaurants by category: $e');
    }
  }

  Future<Restaurant?> getRestaurantById(int id) async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 300));

      final restaurantData = _mockRestaurants.firstWhere(
        (restaurant) => restaurant['id'] == id,
        orElse: () => <String, dynamic>{},
      );

      if (restaurantData.isEmpty) {
        return null;
      }

      return Restaurant.fromJson(restaurantData);
    } catch (e) {
      throw Exception('Failed to load restaurant: $e');
    }
  }
}
