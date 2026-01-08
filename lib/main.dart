import 'package:car_rental_application/features/auth/views/resister_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/constants/app_colors.dart';
import 'core/constants/app_routes.dart';
import 'core/services/storage_service.dart';
import 'providers/auth_provider.dart';
import 'providers/car_provider.dart';
import 'providers/booking_provider.dart';
import 'models/car_model.dart';
import 'features/auth/views/login_view.dart';
import 'main_navigation_screen.dart';
import 'features/cars/views/car_list_view.dart';
import 'features/booking/views/booking_summary_view.dart';
import 'features/booking/views/booking_details_view.dart';
import 'features/booking/views/booking_confirmation_view.dart';
import 'features/cars/views/car_details_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize storage service
  await StorageService().init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CarProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
      ],
      child: MaterialApp(
        title: 'Car Rental',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.light(
            primary: AppColors.primary, // Teal
            secondary: AppColors.secondarycolor, // Medium teal
            surface: AppColors.cardBackground, // Off-white
            background: AppColors.background, // Off-white background
            error: AppColors.error,
            onPrimary: AppColors.white,
            onSecondary: AppColors.white,
            onSurface: AppColors.primaryTextcolor,
            onBackground: AppColors.primaryTextcolor,
            onError: AppColors.white,
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
            elevation: 0,
          ),
          floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.white,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
            ),
          ),
          textTheme: GoogleFonts.poppinsTextTheme().apply(
            bodyColor: AppColors.primaryTextcolor,
            displayColor: AppColors.primaryTextcolor,
          ),
          useMaterial3: true,
        ),
        initialRoute: AppRoutes.home,
        routes: {
          AppRoutes.login: (context) => const LoginView(),
          AppRoutes.home: (context) => const MainNavigationScreen(),
          AppRoutes.carList: (context) => const CarListView(),
          AppRoutes.carDetails: (context) {
            final car = ModalRoute.of(context)!.settings.arguments as Car?;
            if (car == null) return const Scaffold();
            return CarDetailsView(car: car);
          },
          AppRoutes.bookingSummary: (context) => const BookingSummaryView(),
          AppRoutes.bookingConfirmation: (context) {
            final car = ModalRoute.of(context)!.settings.arguments as Car?;
            if (car == null) return const Scaffold();
            return BookingConfirmationView(car: car);
          },
          AppRoutes.bookingDetails: (context) => const BookingDetailsView(),
          AppRoutes.register: (context) => const RegisterScreen(),
        },
      ),
    );
  }
}
