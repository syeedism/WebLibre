/*
 * Copyright (c) 2024-2026 Fabian Freund.
 *
 * This file is part of WebLibre
 * (see https://weblibre.eu).
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU Affero General Public License as
 * published by the Free Software Foundation, either version 3 of the
 * License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU Affero General Public License for more details.
 *
 * You should have received a copy of the GNU Affero General Public License
 * along with this program. If not, see <http://www.gnu.org/licenses/>.
 */
import 'package:material_ui/material_ui.dart';

/// HourBrowse colour schemes, taken from the logo: a yellow hourglass block
/// (primary), an orange block (secondary) and a red block (tertiary) on a
/// near-black background.
///
/// Written out as constants instead of [ColorScheme.fromSeed]: no tonal
/// palette derivation at startup, and the logo's colours are used as they are
/// rather than re-toned. The wallpaper-based (Material You) palette is no
/// longer applied, so the app looks the same on every phone.
abstract final class BrandTheme {
  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFFECC335),
    onPrimary: Color(0xFF241A00),
    primaryContainer: Color(0xFF5A4500),
    onPrimaryContainer: Color(0xFFFFE08F),
    primaryFixed: Color(0xFFFFE08F),
    primaryFixedDim: Color(0xFFECC335),
    onPrimaryFixed: Color(0xFF241A00),
    onPrimaryFixedVariant: Color(0xFF5A4500),
    secondary: Color(0xFFF08A4B),
    onSecondary: Color(0xFF2E1200),
    secondaryContainer: Color(0xFF6E2C07),
    onSecondaryContainer: Color(0xFFFFDBCB),
    secondaryFixed: Color(0xFFFFDBCB),
    secondaryFixedDim: Color(0xFFF08A4B),
    onSecondaryFixed: Color(0xFF2E1200),
    onSecondaryFixedVariant: Color(0xFF6E2C07),
    tertiary: Color(0xFFEF6A5F),
    onTertiary: Color(0xFF2F0605),
    tertiaryContainer: Color(0xFF731714),
    onTertiaryContainer: Color(0xFFFFDAD5),
    tertiaryFixed: Color(0xFFFFDAD5),
    tertiaryFixedDim: Color(0xFFEF6A5F),
    onTertiaryFixed: Color(0xFF2F0605),
    onTertiaryFixedVariant: Color(0xFF731714),
    error: Color(0xFFFFB4AB),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    surface: Color(0xFF141414),
    onSurface: Color(0xFFEDE9E2),
    surfaceDim: Color(0xFF141414),
    surfaceBright: Color(0xFF3A3936),
    surfaceContainerLowest: Color(0xFF0E0E0E),
    surfaceContainerLow: Color(0xFF1A1A19),
    surfaceContainer: Color(0xFF1F1E1C),
    surfaceContainerHigh: Color(0xFF292825),
    surfaceContainerHighest: Color(0xFF34332F),
    onSurfaceVariant: Color(0xFFD1C7B3),
    outline: Color(0xFF9A917F),
    outlineVariant: Color(0xFF4D473A),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFFEDE9E2),
    onInverseSurface: Color(0xFF31302D),
    inversePrimary: Color(0xFF765B00),
    surfaceTint: Color(0xFFECC335),
  );

  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF765B00),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFFFE08F),
    onPrimaryContainer: Color(0xFF241A00),
    primaryFixed: Color(0xFFFFE08F),
    primaryFixedDim: Color(0xFFECC335),
    onPrimaryFixed: Color(0xFF241A00),
    onPrimaryFixedVariant: Color(0xFF5A4500),
    secondary: Color(0xFFA8430F),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFFFDBCB),
    onSecondaryContainer: Color(0xFF360F00),
    secondaryFixed: Color(0xFFFFDBCB),
    secondaryFixedDim: Color(0xFFF08A4B),
    onSecondaryFixed: Color(0xFF2E1200),
    onSecondaryFixedVariant: Color(0xFF6E2C07),
    tertiary: Color(0xFFB3261E),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFFFDAD5),
    onTertiaryContainer: Color(0xFF410002),
    tertiaryFixed: Color(0xFFFFDAD5),
    tertiaryFixedDim: Color(0xFFEF6A5F),
    onTertiaryFixed: Color(0xFF2F0605),
    onTertiaryFixedVariant: Color(0xFF731714),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),
    surface: Color(0xFFFFF8F2),
    onSurface: Color(0xFF1F1B13),
    surfaceDim: Color(0xFFE2D9CC),
    surfaceBright: Color(0xFFFFF8F2),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFCF2E5),
    surfaceContainer: Color(0xFFF6ECDF),
    surfaceContainerHigh: Color(0xFFF0E7D9),
    surfaceContainerHighest: Color(0xFFEBE1D4),
    onSurfaceVariant: Color(0xFF4D4639),
    outline: Color(0xFF7F7667),
    outlineVariant: Color(0xFFD0C5B4),
    shadow: Color(0xFF000000),
    scrim: Color(0xFF000000),
    inverseSurface: Color(0xFF353027),
    onInverseSurface: Color(0xFFF9EFE2),
    inversePrimary: Color(0xFFECC335),
    surfaceTint: Color(0xFF765B00),
  );
}
