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
import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/painting.dart';
import 'package:weblibre/core/logger.dart';

/// Decoded-image budget for phones with 4 GB of RAM or less. Flutter's
/// default (100 MiB, 1000 images) is sized for phones with room to spare; on a
/// small phone it competes with Gecko's content processes and gets the app
/// killed in the background or stutters while the system reclaims memory.
const _lowMemoryImageCacheBytes = 48 << 20;
const _lowMemoryImageCacheCount = 300;

/// Shrinks Flutter's image cache on low-memory phones. Started, not awaited:
/// the first frames don't depend on it.
Future<void> applyLowMemoryTuning() async {
  if (!Platform.isAndroid) return;
  try {
    final info = await DeviceInfoPlugin().androidInfo;
    final ramMb = info.physicalRamSize;
    final lowMemory = info.isLowRamDevice || (ramMb > 0 && ramMb <= 4608);
    if (!lowMemory) return;

    PaintingBinding.instance.imageCache
      ..maximumSizeBytes = _lowMemoryImageCacheBytes
      ..maximumSize = _lowMemoryImageCacheCount;
    logger.i('Low-memory phone ($ramMb MB): image cache trimmed');
  } catch (e, s) {
    logger.w('Could not apply low-memory tuning', error: e, stackTrace: s);
  }
}
