import 'package:car_rental_application/core/constants/app_colors.dart';
import 'package:car_rental_application/core/constants/app_fonts.dart';
import 'package:car_rental_application/widgets/common_button.dart';
import 'package:car_rental_application/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BookingDetailsView extends StatefulWidget {
  const BookingDetailsView({super.key});

  @override
  State<BookingDetailsView> createState() => _BookingDetailsViewState();
}

class _BookingDetailsViewState extends State<BookingDetailsView> {
  int _currentStep = 0;
  bool _bookWithDriver = false;
  String _selectedGender = 'Male';
  String _selectedRentalType = 'Day';
  DateTime? _pickupDate;
  DateTime? _returnDate;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _contactController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isPickup) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isPickup) {
          _pickupDate = picked;
        } else {
          _returnDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppbar(
        heading: "Booking Details",
        showBack: true,
        showSuffix: true,
      ),
      body: Column(
        children: [
          // Progress Stepper
          _buildProgressStepper(),
          const SizedBox(height: 20),

          // Scrollable Form Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Book with Driver Toggle
                  _buildDriverToggle(),
                  const SizedBox(height: 20),

                  // Form Fields
                  _buildTextField(
                    controller: _nameController,
                    label: 'Full Name*',
                    icon: Icons.person_outline,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _emailController,
                    label: 'Email Address*',
                    icon: Icons.email_outlined,
                  ),
                  const SizedBox(height: 16),
                  _buildTextField(
                    controller: _contactController,
                    label: 'Contact*',
                    icon: Icons.phone_outlined,
                  ),
                  const SizedBox(height: 20),

                  // Gender Selection
                  Text(
                    'Gender',
                    style: AppFonts.heading.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildGenderSelection(),
                  const SizedBox(height: 20),

                  // Rental Date & Time
                  Text(
                    'Rental Date & Time',
                    style: AppFonts.heading.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildRentalTypeSelection(),
                  const SizedBox(height: 16),

                  // Date Selection
                  Row(
                    children: [
                      Expanded(
                        child: _buildDatePicker(
                          label: 'Pick up Date',
                          date: _pickupDate,
                          onTap: () => _selectDate(context, true),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDatePicker(
                          label: 'Return Date',
                          date: _returnDate,
                          onTap: () => _selectDate(context, false),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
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
          child: CommonButton(
            text: '\$1400  Pay Now',
            onPressed: () {},
            backgroundColor: AppColors.black2,
          ),
        ),
      ),
    );
  }

  Widget _buildProgressStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      color: AppColors.white,
      child: Row(
        children: [
          _buildStepIndicator(0, 'Booking details', true),
          Expanded(child: _buildStepLine(0)),
          _buildStepIndicator(1, 'Payment methods', false),
          Expanded(child: _buildStepLine(1)),
          _buildStepIndicator(2, 'confirmation', false),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label, bool isActive) {
    final isCompleted = step < _currentStep;
    final isCurrent = step == _currentStep;

    return Column(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isCurrent || isCompleted
                ? AppColors.black2
                : AppColors.white,
            border: Border.all(
              color: isCurrent || isCompleted
                  ? AppColors.black2
                  : AppColors.borderclr,
              width: 2,
            ),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: isCurrent ? AppColors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: AppFonts.text.copyWith(
            fontSize: 11,
            color: isCurrent ? AppColors.black2 : AppColors.greyText,
            fontWeight: isCurrent ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(int step) {
    return Container(
      height: 2,
      margin: const EdgeInsets.only(bottom: 20),
      color: step < _currentStep ? AppColors.black2 : AppColors.borderclr,
    );
  }

  Widget _buildDriverToggle() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderclr),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Book with driver',
                  style: AppFonts.heading.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Don\'t have a driver? book with driver.',
                  style: AppFonts.text.copyWith(
                    fontSize: 12,
                    color: AppColors.greyText,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _bookWithDriver,
            onChanged: (value) {
              setState(() {
                _bookWithDriver = value;
              });
            },
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderclr),
      ),
      child: TextField(
        controller: controller,
        style: AppFonts.text16_w400bRC,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: AppFonts.text.copyWith(
            color: AppColors.greyText,
            fontSize: 14,
          ),
          prefixIcon: Icon(icon, color: AppColors.greyText, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildGenderSelection() {
    return Row(
      children: [
        Expanded(child: _buildGenderChip('Male', Icons.male)),
        const SizedBox(width: 12),
        Expanded(child: _buildGenderChip('Female', Icons.female)),
        const SizedBox(width: 12),
        Expanded(child: _buildGenderChip('Others', Icons.transgender)),
      ],
    );
  }

  Widget _buildGenderChip(String gender, IconData icon) {
    final isSelected = _selectedGender == gender;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedGender = gender;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black2 : AppColors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppColors.black2 : AppColors.borderclr,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? AppColors.white : AppColors.greyText,
            ),
            const SizedBox(width: 6),
            Text(
              gender,
              style: AppFonts.text.copyWith(
                fontSize: 13,
                color: isSelected ? AppColors.white : AppColors.greyText,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRentalTypeSelection() {
    return Row(
      children: [
        _buildRentalTypeChip('Hour'),
        const SizedBox(width: 10),
        _buildRentalTypeChip('Day'),
        const SizedBox(width: 10),
        _buildRentalTypeChip('Weekly'),
        const SizedBox(width: 10),
        _buildRentalTypeChip('Monthly'),
      ],
    );
  }

  Widget _buildRentalTypeChip(String type) {
    final isSelected = _selectedRentalType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRentalType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.black2 : AppColors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppColors.black2 : AppColors.borderclr,
          ),
        ),
        child: Text(
          type,
          style: AppFonts.text.copyWith(
            fontSize: 13,
            color: isSelected ? AppColors.white : AppColors.greyText,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _buildDatePicker({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderclr),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppFonts.text.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 16,
                  color: AppColors.greyText,
                ),
                const SizedBox(width: 8),
                Text(
                  date != null
                      ? DateFormat('dd, MMMM yyyy').format(date)
                      : '19, January 2024',
                  style: AppFonts.text.copyWith(
                    fontSize: 12,
                    color: AppColors.greyText,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
