import 'package:car_rental_application/widgets/brand_filter_chip.dart';
import 'package:car_rental_application/widgets/car_card.dart';
import 'package:car_rental_application/widgets/custom_appbar.dart';
import 'package:car_rental_application/widgets/custom_searchbar.dart';
import 'package:car_rental_application/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';
import '../../../providers/car_provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String selectedBrand = 'ALL';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CarProvider>().fetchCars();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final carProvider = context.watch<CarProvider>();
    final cars = carProvider.cars;

    // Filter cars based on selected brand
    var filteredCars = selectedBrand == 'ALL'
        ? cars
        : cars.where((car) => car.brand == selectedBrand).toList();

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filteredCars = filteredCars.where((car) {
        final query = _searchQuery.toLowerCase();
        return car.name.toLowerCase().contains(query) ||
            car.brand.toLowerCase().contains(query) ||
            car.model.toLowerCase().contains(query);
      }).toList();
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppbar(heading: "Car Rental", showSuffix: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          children: [
            CustomSearchBar(
              hintText: "Search Your Car",
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
            SizedBox(height: 10),
            Container(
              color: AppColors.background,
              height: 60,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                children: [
                  BrandFilterChip(
                    label: 'ALL',
                    icon: Icons.apps,
                    isSelected: selectedBrand == 'ALL',
                    onTap: () {
                      setState(() {
                        selectedBrand = 'ALL';
                      });
                    },
                  ),
                  BrandFilterChip(
                    label: 'Tesla',
                    icon: Icons.electric_car,
                    isSelected: selectedBrand == 'Tesla',
                    onTap: () {
                      setState(() {
                        selectedBrand = 'Tesla';
                      });
                    },
                  ),
                  BrandFilterChip(
                    label: 'Ferrari',
                    icon: Icons.speed,
                    isSelected: selectedBrand == 'Ferrari',
                    onTap: () {
                      setState(() {
                        selectedBrand = 'Ferrari';
                      });
                    },
                  ),
                  BrandFilterChip(
                    label: 'BMW',
                    icon: Icons.directions_car,
                    isSelected: selectedBrand == 'BMW',
                    onTap: () {
                      setState(() {
                        selectedBrand = 'BMW';
                      });
                    },
                  ),
                  BrandFilterChip(
                    label: 'Lamborghini',
                    icon: Icons.sports_motorsports,
                    isSelected: selectedBrand == 'Lamborghini',
                    onTap: () {
                      setState(() {
                        selectedBrand = 'Lamborghini';
                      });
                    },
                  ),
                  BrandFilterChip(
                    label: 'Porsche',
                    icon: Icons.car_rental,
                    isSelected: selectedBrand == 'Porsche',
                    onTap: () {
                      setState(() {
                        selectedBrand = 'Porsche';
                      });
                    },
                  ),
                ],
              ),
            ),

            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 8),

                    // Recommend For You Section
                    SectionHeader(
                      title: 'Recommend For You',
                      onViewAllTap: () {
                        Navigator.pushNamed(context, AppRoutes.carList);
                      },
                    ),

                    // Car Grid
                    carProvider.isLoading
                        ? const Center(
                            child: Padding(
                              padding: EdgeInsets.all(32.0),
                              child: CircularProgressIndicator(),
                            ),
                          )
                        : GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 0.68, // 👈 slightly lower
                            children: List.generate(
                              filteredCars.length > 4 ? 4 : filteredCars.length,
                              (index) {
                                final car = filteredCars[index];
                                return CarCard(
                                  car: car,
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      AppRoutes.carDetails,
                                      arguments: car,
                                    );
                                  },
                                );
                              },
                            ),
                          ),

                    const SizedBox(height: 16),

                    // Our Popular Cars Section
                    SectionHeader(
                      title: 'Our Popular Cars',
                      onViewAllTap: () {
                        Navigator.pushNamed(context, AppRoutes.carList);
                      },
                    ),

                    // Horizontal Scrollable Car List
                    SizedBox(
                      height: 280,
                      child: carProvider.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              itemCount: filteredCars.length,
                              itemBuilder: (context, index) {
                                final car = filteredCars[index];
                                return Container(
                                  width: 180,
                                  margin: const EdgeInsets.only(right: 12),
                                  child: CarCard(
                                    car: car,
                                    onTap: () {
                                      Navigator.pushNamed(
                                        context,
                                        AppRoutes.carDetails,
                                        arguments: car,
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                    ),

                    const SizedBox(height: 80), // Space for bottom nav
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
