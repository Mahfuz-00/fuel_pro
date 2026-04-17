import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../Core/Constants/user_type.dart';
/// AUTH
import '../../Auth/Presentation/Screens/login_screen.dart';
import '../../Auth/Presentation/Screens/onboarding_screen.dart';
import '../../Auth/Presentation/Screens/splash_screen.dart';
import '../../Auth/Presentation/Screens/user_type_screen.dart';
import '../../Auth/Presentation/Screens/registration_screen.dart';
import '../../Auth/Presentation/Screens/reg_otp_screen.dart';
import '../../Auth/Presentation/Screens/registration_success_screen.dart';
import '../../Auth/Presentation/Screens/forgot_password_screen.dart';
import '../../Auth/Presentation/Screens/forgot_otp_screen.dart';
import '../../Auth/Presentation/Screens/new_password_screen.dart';
import '../../Auth/Presentation/Screens/reset_success_screen.dart';

/// DEPO
import '../../Depo/Presentation/Screens/depo_home_screen.dart';
import '../../Depo/Presentation/Screens/distribution_details.dart';
import '../../Depo/Presentation/Screens/distribution_form_screen.dart';
import '../../Depo/Presentation/Screens/distribution_history.dart';
import '../../Depo/Presentation/Screens/profile.dart';
import '../../Depo/Presentation/Screens/shipment_form.dart';
import '../../Depo/Presentation/Screens/stock_history.dart';
import '../../Depo/Presentation/Screens/stock_screen.dart';

/// FUEL STATION
import '../../Fuel_Station/Presentation/Screens/add_received_fuel_form_screen.dart';
import '../../Fuel_Station/Presentation/Screens/station_distribution_details_screen.dart';
import '../../Fuel_Station/Presentation/Screens/station_distribution_form_screen.dart';
import '../../Fuel_Station/Presentation/Screens/station_distribution_history_screen.dart';
import '../../Fuel_Station/Presentation/Screens/station_home_screen.dart';
import '../../Fuel_Station/Presentation/Screens/station_profile.dart';
import '../../Fuel_Station/Presentation/Screens/station_qr_screen.dart';
import '../../Fuel_Station/Presentation/Screens/station_stock_history_screen.dart';
import '../../Fuel_Station/Presentation/Screens/stock_management_screen.dart';
import '../../Fuel_Station/Presentation/Screens/user_qr_scan_screen.dart';

/// VEHICLE
import '../../Vehicle/Presentation/Screens/vehicle_fuel_history_screen.dart';
import '../../Vehicle/Presentation/Screens/vehicle_fuel_purchase_details_screen.dart';
import '../../Vehicle/Presentation/Screens/vehicle_generate_qr_code_screen.dart';
import '../../Vehicle/Presentation/Screens/vehicle_home_screen.dart';
import '../../Vehicle/Presentation/Screens/vehicle_profile_screen.dart';
import '../../Vehicle/Presentation/Screens/vehicle_station_scan_code_screen.dart';

/// COMMON
import '../Bottom_Nav_Bar/main_scaffold.dart';

class AppRouter {
  /// Helper to create a consistent Slide Transition (Right to Left)
  static CustomTransitionPage _slideTransition({
    required LocalKey key,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionDuration: const Duration(milliseconds: 350),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: animation.drive(
            Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeInOutCubic)),
          ),
          child: child,
        );
      },
    );
  }

  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      /// 🔥 SPLASH & ONBOARDING (Default Transitions)
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      /// 🔐 AUTH FLOW (Slide Transitions)
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: '/user-type',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const UserTypeScreen(),
        ),
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (context, state) {
          final type = state.extra as UserType;
          return _slideTransition(
            key: state.pageKey,
            child: RegistrationScreen(userType: type),
          );
        },
      ),
      GoRoute(
        path: '/otp',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const OTPScreen(),
        ),
      ),
      GoRoute(
        path: '/register-success',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const RegistrationSuccessScreen(),
        ),
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: '/forgot-otp',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const ForgotOTPScreen(),
        ),
      ),
      GoRoute(
        path: '/new-password',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const NewPasswordScreen(),
        ),
      ),
      GoRoute(
        path: '/reset-success',
        pageBuilder: (context, state) => _slideTransition(
          key: state.pageKey,
          child: const ResetSuccessScreen(),
        ),
      ),

      /// 🧠 MAIN APP (BOTTOM NAV)
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          /// 🛢️ DEPO
          GoRoute(
            path: '/depo/home',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const DepoHomeScreen(),
            ),
          ),
          GoRoute(
            path: '/depo/distribution',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const DistributionFormScreen(),
            ),
          ),
          GoRoute(
            path: '/depo/stock',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StockScreen(),
            ),
          ),
          GoRoute(
            path: '/depo/shipment',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const ShipmentFormScreen(),
            ),
          ),
          GoRoute(
            path: '/depo/stock-history',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const AllStockHistoryScreen(),
            ),
          ),
          GoRoute(
            path: '/depo/distribution-list',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const AllDistributionScreen(),
            ),
          ),
          GoRoute(
            path: '/depo/distribution-details',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const DistributionDetailsScreen(),
            ),
          ),
          GoRoute(
            path: '/depo/profile',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const DepoProfileScreen(),
            ),
          ),

          /// ⛽ STATION
          GoRoute(
            path: '/station/home',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const FuelStationHomeScreen(),
            ),
          ),
          GoRoute(
            path: '/station/scan-user',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationUserScannerScreen(),
            ),
          ),
          GoRoute(
            path: '/station/distribution-form',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationDistributionFormScreen(),
            ),
          ),
          GoRoute(
            path: '/station/station-qr',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationQrScreen(),
            ),
          ),
          GoRoute(
            path: '/station/stock',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationStockManagementScreen(),
            ),
          ),
          GoRoute(
            path: '/station/add-received',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationAddReceivedFuelScreen(),
            ),
          ),
          GoRoute(
            path: '/station/stock-history',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationStockHistoryScreen(),
            ),
          ),
          GoRoute(
            path: '/station/distribution-history',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationDistributionHistoryScreen(),
            ),
          ),
          GoRoute(
            path: '/station/distribution-details',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationDistributionDetailScreen(),
            ),
          ),
          GoRoute(
            path: '/station/profile',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const StationProfileScreen(),
            ),
          ),

          /// 🚗 VEHICLE
          GoRoute(
            path: '/vehicle/home',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const VehicleUserHomeScreen(),
            ),
          ),
          GoRoute(
            path: '/vehicle/purchase/generate-qr',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const VehicleGeneratePurchaseQrScreen(),
            ),
          ),
          GoRoute(
            path: '/vehicle/purchase/scan-station',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const VehicleScanStationQrScreen(),
            ),
          ),
          GoRoute(
            path: '/vehicle/fuel-history',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const VehicleFuelHistoryScreen(),
            ),
          ),
          GoRoute(
            path: '/vehicle/fuel-details/:id',
            pageBuilder: (context, state) {
              final id = state.pathParameters['id'] ?? '';
              return _slideTransition(
                key: state.pageKey,
                child: VehicleFuelDetailsScreen(id: id),
              );
            },
          ),
          GoRoute(
            path: '/vehicle/profile',
            pageBuilder: (context, state) => _slideTransition(
              key: state.pageKey,
              child: const VehicleUserProfileScreen(),
            ),
          ),
        ],
      ),
    ],
  );
}