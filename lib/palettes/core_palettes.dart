/*
 * Copyright 2024 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import 'tonal_palette.dart';

/// Comprises foundational palettes to build a color scheme. Generated from a
/// source color, these palettes will then be part of a [DynamicScheme] together
/// with appearance preferences.
final class CorePalettes {
  final TonalPalette primary;
  final TonalPalette secondary;
  final TonalPalette tertiary;
  final TonalPalette neutral;
  final TonalPalette neutralVariant;
  const CorePalettes(
    this.primary,
    this.secondary,
    this.tertiary,
    this.neutral,
    this.neutralVariant,
  );
  @override
  bool operator ==(Object other) =>
      other is CorePalettes &&
      primary == other.primary &&
      secondary == other.secondary &&
      tertiary == other.tertiary &&
      neutral == other.neutral &&
      neutralVariant == other.neutralVariant;
  @override
  int get hashCode =>
      Object.hash(primary, secondary, tertiary, neutral, neutralVariant);
  @override
  String toString() =>
      'CorePalettes(primary: $primary, secondary: $secondary, tertiary: $tertiary, neutral: $neutral, neutralVariant: $neutralVariant)';
}
