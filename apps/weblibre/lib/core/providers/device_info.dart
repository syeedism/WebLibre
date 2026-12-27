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
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_info.g.dart';

@Riverpod(keepAlive: true)
class AndroidDeviceInfo extends _$AndroidDeviceInfo {
  @override
  Future<AndroidDeviceInfoData?> build() async {
    if (!Platform.isAndroid) return null;

    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;

    return AndroidDeviceInfoData(
      sdkInt: androidInfo.version.sdkInt,
      manufacturer: androidInfo.manufacturer,
      model: androidInfo.model,
      isLowRamDevice: androidInfo.isLowRamDevice,
      physicalRamMb: androidInfo.physicalRamSize,
    );
  }
}

class AndroidDeviceInfoData {
  final int sdkInt;
  final String manufacturer;
  final String model;

  /// Android's own low-RAM flag (Android Go and similar devices).
  final bool isLowRamDevice;

  /// Total RAM in MB, as Android reports it (a little under the nominal size).
  final int physicalRamMb;

  const AndroidDeviceInfoData({
    required this.sdkInt,
    required this.manufacturer,
    required this.model,
    this.isLowRamDevice = false,
    this.physicalRamMb = 0,
  });

  /// Phones with 4 GB of RAM or less, where HourBrowse trims engine and image
  /// caches. A nominal 4 GB phone reports around 3.6 to 3.8 GB.
  bool get isLowMemory =>
      isLowRamDevice || (physicalRamMb > 0 && physicalRamMb <= 4608);

  String get deviceName => '$manufacturer $model';
}
