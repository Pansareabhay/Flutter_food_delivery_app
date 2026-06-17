import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_delivery_app/bloc/restaurant_bloc.dart';
import 'package:food_delivery_app/bloc/restaurant_event.dart';
import 'package:food_delivery_app/bloc/restaurant_state.dart';
import 'package:food_delivery_app/widgets/category_chip.dart';
import 'package:food_delivery_app/widgets/restaurant_card.dart';

class RestaurantListScreen extends StatefulWidget {
  const RestaurantListScreen({super.key});

  @override
  State<RestaurantListScreen> createState() => _RestaurantListScreenState();
}

class _RestaurantListScreenState extends State<RestaurantListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.grey.shade200,
                      child: Icon(Icons.menu, color: Colors.black),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4.0),
                          child: Text(
                            'DELIVER TO',
                            style: TextStyle(
                              color: Colors.deepOrange,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Row(
                          children: const [
                            Text(
                              'Halal Lab office',
                              style: TextStyle(fontSize: 16),
                            ),
                            Icon(Icons.keyboard_arrow_down),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(width: 100),
                    Stack(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.black,
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            color: Colors.white,
                          ),
                        ),
                        Positioned(
                          left: 21,
                          bottom: 21,
                          child: CircleAvatar(
                            radius: 10,
                            backgroundColor: Colors.orange,
                            child: Text(
                              '2',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text.rich(
                      TextSpan(
                        text: 'Hey Halal, ',
                        style: TextStyle(fontSize: 16),
                        children: [
                          TextSpan(
                            text: 'Good Afternoon!',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Search Bar
                    BlocBuilder<RestaurantBloc, RestaurantState>(
                      builder: (context, state) {
                        return TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: 'Search dishes, restaurants',
                            prefixIcon: Icon(Icons.search),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: Icon(Icons.clear),
                                    onPressed: () {
                                      _searchController.clear();
                                      context.read<RestaurantBloc>().add(
                                        LoadRestaurants(),
                                      );
                                    },
                                  )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade200,
                          ),
                          onSubmitted: (query) {
                            if (query.isNotEmpty) {
                              context.read<RestaurantBloc>().add(
                                SearchRestaurants(query),
                              );
                            } else {
                              context.read<RestaurantBloc>().add(
                                LoadRestaurants(),
                              );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Categories
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'All Categories',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedCategory = 'All';
                              _searchController.clear();
                            });
                            context.read<RestaurantBloc>().add(
                              LoadRestaurants(),
                            );
                          },
                          child: Text(
                            'See All',
                            style: TextStyle(color: Colors.orange.shade700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 48,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          CategoryChip(
                            label: 'All',
                            asset: 'assets/fire.png',
                            selected: _selectedCategory == 'All',
                            onTap: () {
                              setState(() {
                                _selectedCategory = 'All';
                              });
                              context.read<RestaurantBloc>().add(
                                FilterRestaurantsByCategory('All'),
                              );
                            },
                          ),
                          CategoryChip(
                            label: 'Hot Dog',
                            asset: 'assets/hotdog.png',
                            selected: _selectedCategory == 'Hot Dog',
                            onTap: () {
                              setState(() {
                                _selectedCategory = 'Hot Dog';
                              });
                              context.read<RestaurantBloc>().add(
                                FilterRestaurantsByCategory('Hot Dog'),
                              );
                            },
                          ),
                          CategoryChip(
                            label: 'Burger',
                            asset: 'assets/burger.png',
                            selected: _selectedCategory == 'Burger',
                            onTap: () {
                              setState(() {
                                _selectedCategory = 'Burger';
                              });
                              context.read<RestaurantBloc>().add(
                                FilterRestaurantsByCategory('Burger'),
                              );
                            },
                          ),
                          CategoryChip(
                            label: 'Pizza',
                            asset: 'assets/pizza.png',
                            selected: _selectedCategory == 'Pizza',
                            onTap: () {
                              setState(() {
                                _selectedCategory = 'Pizza';
                              });
                              context.read<RestaurantBloc>().add(
                                FilterRestaurantsByCategory('Pizza'),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Open Restaurants',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'See All',
                          style: TextStyle(color: Colors.orange.shade700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Restaurant List with BLoC
                    BlocBuilder<RestaurantBloc, RestaurantState>(
                      builder: (context, state) {
                        if (state is RestaurantLoading) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(32.0),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        } else if (state is RestaurantLoaded) {
                          if (state.restaurants.isEmpty) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(32.0),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.restaurant_menu,
                                      size: 64,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'No restaurants found',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Try searching for something else',
                                      style: TextStyle(color: Colors.grey[600]),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }
                          return Column(
                            children: state.restaurants.map((restaurant) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: RestaurantCard(restaurant: restaurant),
                              );
                            }).toList(),
                          );
                        } else if (state is RestaurantError) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32.0),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    size: 64,
                                    color: Colors.red,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Error loading restaurants',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(state.message),
                                  const SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: () {
                                      context.read<RestaurantBloc>().add(
                                        LoadRestaurants(),
                                      );
                                    },
                                    child: const Text('Retry'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
