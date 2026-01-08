import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/core/constants/app_fonts.dart';
import 'package:car_rental_application/core/constants/app_routes.dart';
import 'package:car_rental_application/models/car_model.dart';
import 'package:car_rental_application/widgets/common_button.dart';
import 'package:car_rental_application/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

class CarDetailsView extends StatelessWidget {
  final Car car;

  const CarDetailsView({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppbar(heading: car.brand, showBack: true),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Car Image Hero Section
                  _buildHeroImage(),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Car Name & Rating
                        _buildCarHeader(),
                        const SizedBox(height: 20),

                        // Price Card
                        _buildPriceCard(),
                        const SizedBox(height: 24),

                        // Availability Status
                        _buildAvailabilityBadge(),
                        const SizedBox(height: 24),

                        // Specifications
                        Text(
                          'Specifications',
                          style: AppFonts.heading.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildSpecifications(),
                        const SizedBox(height: 24),

                        // Features
                        Text(
                          'Features',
                          style: AppFonts.heading.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildFeatures(),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildHeroImage() {
    return Container(
      height: 260,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.primaryLight.withOpacity(0.2),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            car.imageUrl,
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }

  Widget _buildCarHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                car.name,
                style: AppFonts.heading.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${car.model} • ${car.year}',
                style: AppFonts.text.copyWith(
                  fontSize: 15,
                  color: AppColors.greyText,
                ),
              ),
            ],
          ),
        ),
        // Rating
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.starRating.withAlpha(26),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(Icons.star, color: AppColors.starRating, size: 18),
              const SizedBox(width: 4),
              Text(
                car.rating.toStringAsFixed(1),
                style: AppFonts.text.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black2,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPriceCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondarycolor],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withAlpha(77),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rental Price',
                style: AppFonts.text.copyWith(
                  fontSize: 13,
                  color: AppColors.white.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${car.pricePerDay.toStringAsFixed(0)}',
                    style: AppFonts.heading.copyWith(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4, left: 4),
                    child: Text(
                      '/day',
                      style: AppFonts.text.copyWith(
                        fontSize: 14,
                        color: AppColors.white.withOpacity(0.8),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.attach_money,
              color: AppColors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: car.isAvailable
            ? AppColors.success.withAlpha(26)
            : AppColors.error.withAlpha(26),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: car.isAvailable ? AppColors.success : AppColors.error,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            car.isAvailable ? Icons.check_circle : Icons.cancel,
            color: car.isAvailable ? AppColors.success : AppColors.error,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            car.isAvailable ? 'Available Now' : 'Not Available',
            style: AppFonts.text.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: car.isAvailable ? AppColors.success : AppColors.error,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSpecifications() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(13),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildSpecItem(
                  Icons.event_seat,
                  'Seating',
                  '${car.seats} Seats',
                  AppColors.blue,
                ),
              ),
              Expanded(
                child: _buildSpecItem(
                  Icons.settings,
                  'Transmission',
                  car.transmission,
                  AppColors.orange,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildSpecItem(
                  Icons.local_gas_station,
                  'Fuel Type',
                  car.fuelType,
                  AppColors.success,
                ),
              ),
              Expanded(
                child: _buildSpecItem(
                  Icons.calendar_today,
                  'Model Year',
                  car.year.toString(),
                  AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSpecItem(
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withAlpha(26),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: AppFonts.text.copyWith(
            fontSize: 11,
            color: AppColors.greyText,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppFonts.text.copyWith(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildFeatures() {
    final features = [
      {'icon': Icons.ac_unit, 'label': 'Air Conditioning'},
      {'icon': Icons.bluetooth, 'label': 'Bluetooth'},
      {'icon': Icons.camera_rear, 'label': 'Rear Camera'},
      {'icon': Icons.wifi, 'label': 'WiFi Hotspot'},
      {'icon': Icons.gps_fixed, 'label': 'GPS Navigation'},
      {'icon': Icons.security, 'label': 'Security System'},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: features.map((feature) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.borderclr, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                feature['icon'] as IconData,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                feature['label'] as String,
                style: AppFonts.text.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(13),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Location Info
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Location',
                    style: AppFonts.text.copyWith(
                      fontSize: 12,
                      color: AppColors.greyText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          car.location,
                          style: AppFonts.text.copyWith(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            // Book Now Button
            CommonButton(
              text: 'Book Now',
              onPressed: car.isAvailable
                  ? () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.bookingConfirmation,
                        arguments: car,
                      );
                    }
                  : null,
              width: 180,
              icon: Icons.arrow_forward,
            ),
          ],
        ),
      ),
    );
  }
}
