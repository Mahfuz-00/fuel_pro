import 'package:flutter/material.dart';

import '../Utils/app_localizations.dart';

enum UserType {
  depo,
  fuelStation,
  vehicle;

  String displayName(BuildContext context) {
    final t = AppLocalizations.of(context);

    switch (this) {
      case UserType.depo:
        return t.translate('depo') ?? 'Depo';
      case UserType.fuelStation:
        return t.translate('fuel_station') ?? 'Fuel Station';
      case UserType.vehicle:
        return t.translate('vehicle_user') ?? 'Vehicle User';
    }
  }
}