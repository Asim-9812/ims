import 'package:flutter/material.dart';

abstract class RadiusManager {
  static const double small = 4.0;
  static const double medium = 8.0;
  static const double large = 12.0;
  static const double extraLarge = 16.0;
  static const double rounded = 24.0;
  static const double circular = 999.0;

  // BorderRadius Conveniences
  static const BorderRadius borderSmall = BorderRadius.all(
    Radius.circular(small),
  );
  static const BorderRadius borderMedium = BorderRadius.all(
    Radius.circular(medium),
  );
  static const BorderRadius borderLarge = BorderRadius.all(
    Radius.circular(large),
  );
  static const BorderRadius borderExtraLarge = BorderRadius.all(
    Radius.circular(extraLarge),
  );
  static const BorderRadius borderRounded = BorderRadius.all(
    Radius.circular(rounded),
  );
  static const BorderRadius borderCircular = BorderRadius.all(
    Radius.circular(circular),
  );
}
