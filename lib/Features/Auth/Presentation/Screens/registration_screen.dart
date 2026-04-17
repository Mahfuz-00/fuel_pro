import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../Core/Constants/user_type.dart';
import '../../../../Core/Theme/app_theme.dart';
import '../../../../Core/Utils/app_localizations.dart';

class RegistrationScreen extends StatelessWidget {
  final UserType userType;

  const RegistrationScreen({
    super.key,
    required this.userType,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final primary = AppTheme.primaryColor;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              primary.withOpacity(0.05),
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildProgressDots(primary),
                      const SizedBox(height: 24),
                      Text(
                        t.translate('register') ?? 'Register',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: primary,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "${t.translate('complete_registration')} ${userType.displayName(context)} ${t.translate('registration')}",
                        style: TextStyle(color: Colors.grey[600], fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildInputGroup(
                      title: t.translate('personal_information'),
                      icon: Icons.person_outline,
                      color: primary,
                      children: [
                        _modernInput(t.translate('name'), Icons.person_outline, primary),
                        _modernInput(t.translate('nid'), Icons.credit_card_outlined, primary),
                        _modernInput(t.translate('date_of_birth'), Icons.calendar_today_outlined, primary),
                        _modernInput(t.translate('phone_number'), Icons.phone_outlined, primary),
                      ],
                    ),

                    const SizedBox(height: 24),

                    _buildInputGroup(
                      title: t.translate('account_security'),
                      icon: Icons.lock_outline,
                      color: primary,
                      children: [
                        _modernInput(t.translate('email'), Icons.email_outlined, primary),
                        _modernInput(t.translate('password'), Icons.lock_outline, primary, isPassword: true),
                        _modernInput(t.translate('confirm_password'), Icons.lock_outline, primary, isPassword: true),
                      ],
                    ),

                    const SizedBox(height: 24),

                    _buildInputGroup(
                      title: t.translate("${userType.displayName(context)} ${t.translate('details')}") ?? "${userType.displayName} Details",
                      icon: Icons.assignment_outlined,
                      color: primary,
                      children: [
                        if (userType == UserType.depo) ...[
                          _modernInput(t.translate('depo_name'), Icons.business, primary),
                          _modernInput(t.translate('depo_location'), Icons.location_on_outlined, primary),
                        ],
                        if (userType == UserType.fuelStation) ...[
                          _modernInput(t.translate('fuel_station_name'), Icons.local_gas_station, primary),
                          _modernInput(t.translate('fuel_station_location'), Icons.location_on_outlined, primary),
                          _modernInput(t.translate('business_id'), Icons.badge_outlined, primary),
                          _modernInput(t.translate('max_fuel_capacity'), Icons.opacity, primary),
                        ],
                        if (userType == UserType.vehicle) ...[
                          _modernInput(t.translate('vehicle_type'), Icons.directions_car_outlined, primary),
                          _modernInput(t.translate('vehicle_number_plate'), Icons.pin_outlined, primary),
                          _modernInput(t.translate('vehicle_chassis_number'), Icons.confirmation_number_outlined, primary),
                          _modernInput(t.translate('vehicle_manufacture_date'), Icons.calendar_today_outlined, primary),
                          _modernInput(t.translate('vehicle_max_fuel_capacity'), Icons.opacity, primary),
                        ],
                      ],
                    ),

                    const SizedBox(height: 40),
                    _buildSubmitButton(context, t, primary),
                    const SizedBox(height: 40),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDots(Color activeColor) {
    return Row(
      children: [
        Container(width: 40, height: 6, decoration: BoxDecoration(color: activeColor, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 8),
        Container(width: 12, height: 6, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 8),
        Container(width: 12, height: 6, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(3))),
      ],
    );
  }

  Widget _buildInputGroup({required String title, required IconData icon, required Color color, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: color),
            const SizedBox(width: 8),
            Text(title, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 15)),
          ],
        ),
        const SizedBox(height: 16),
        ...children,
      ],
    );
  }

  Widget _modernInput(String label, IconData icon, Color accent, {bool isPassword = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 6)),
        ],
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: accent.withOpacity(0.8), size: 22),
          labelText: label,
          labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          floatingLabelStyle: TextStyle(color: accent, fontWeight: FontWeight.bold),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, AppLocalizations t, Color color) {
    return ElevatedButton(
      onPressed: () => context.push('/otp'),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 3,
      ),
      child: Text(
        (t.translate('next').toUpperCase() ?? 'NEXT').toUpperCase(),
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 1.2),
      ),
    );
  }
}