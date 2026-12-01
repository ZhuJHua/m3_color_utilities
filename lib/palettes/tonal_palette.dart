// Copyright 2021 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import '../hct/hct.dart';
import '../utils/color_utils.dart';

final class TonalPalette {
  final double hue;
  final double chroma;
  final Hct keyColor;
  final Map<int, int> _cache = {};

  factory TonalPalette.fromInt(int argb) =>
      TonalPalette.fromHct(Hct.fromInt(argb));
  TonalPalette.fromHct(this.keyColor)
      : hue = keyColor.hue,
        chroma = keyColor.chroma;
  TonalPalette.fromHueAndChroma(this.hue, this.chroma)
      : keyColor = _KeyColor(hue, chroma).create();

  int tone(int tone) => _cache.putIfAbsent(tone, () {
        if (tone == 99 && Hct.isYellow(hue)) {
          return _averageArgb(this.tone(98), this.tone(100));
        }
        return Hct.from(hue, chroma, tone.toDouble()).toInt();
      });

  Hct getHct(double tone) => tone == 99.0 && Hct.isYellow(hue)
      ? Hct.fromInt(this.tone(99))
      : Hct.from(hue, chroma, tone);

  static int _averageArgb(int first, int second) {
    int average(int shift) =>
        ((((first >>> shift) & 255) + ((second >>> shift) & 255)) / 2.0)
            .round();
    return ColorUtils.argbFromRgb(average(16), average(8), average(0));
  }

  @override
  bool operator ==(Object other) =>
      other is TonalPalette &&
      hue == other.hue &&
      chroma == other.chroma &&
      keyColor == other.keyColor;
  @override
  int get hashCode => Object.hash(hue, chroma, keyColor);
  @override
  String toString() =>
      'TonalPalette(hue: $hue, chroma: $chroma, keyColor: $keyColor)';
}

final class _KeyColor {
  final double hue;
  final double requestedChroma;

  /// Cache that maps (hue, tone) to max chroma to avoid duplicated HCT
  /// calculation.
  final Map<int, double> _chromaCache = {};
  final double _maxChromaValue = 200.0;

  _KeyColor(this.hue, this.requestedChroma);

  /// Creates a key color from a [hue] and a [requestedChroma].
  /// The key color is the first tone, starting from T50, matching the given hue
  /// and chroma.
  ///
  /// @return Key color [Hct]
  Hct create() {
    // Pivot around T50 because T50 has the most chroma available, on
    // average. Thus it is most likely to have a direct answer.
    const pivotTone = 50;
    const toneStepSize = 1;
    // Epsilon to accept values slightly higher than the requested chroma.
    const epsilon = 0.01;

    // Binary search to find the tone that can provide a chroma that is closest
    // to the requested chroma.
    var lowerTone = 0;
    var upperTone = 100;
    while (lowerTone < upperTone) {
      final midTone = (lowerTone + upperTone) ~/ 2;
      final isAscending =
          _maxChroma(midTone) < _maxChroma(midTone + toneStepSize);
      final sufficientChroma = _maxChroma(midTone) >= requestedChroma - epsilon;

      if (sufficientChroma) {
        // Either range [lowerTone, midTone] or [midTone, upperTone] has
        // the answer, so search in the range that is closer the pivot tone.
        if ((lowerTone - pivotTone).abs() < (upperTone - pivotTone).abs()) {
          upperTone = midTone;
        } else {
          if (lowerTone == midTone) {
            return Hct.from(hue, requestedChroma, lowerTone.toDouble());
          }
          lowerTone = midTone;
        }
      } else {
        // As there is no sufficient chroma in the midTone, follow the direction
        // to the chroma peak.
        if (isAscending) {
          lowerTone = midTone + toneStepSize;
        } else {
          // Keep midTone for potential chroma peak.
          upperTone = midTone;
        }
      }
    }

    return Hct.from(hue, requestedChroma, lowerTone.toDouble());
  }

  // Find the maximum chroma for a given tone
  double _maxChroma(int tone) {
    return _chromaCache.putIfAbsent(tone, () {
      return Hct.from(hue, _maxChromaValue, tone.toDouble()).chroma;
    });
  }
}
