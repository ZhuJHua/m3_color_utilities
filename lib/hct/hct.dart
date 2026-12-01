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

import '../utils/color_utils.dart';
import 'cam16.dart';
import 'src/hct_solver.dart';
import 'viewing_conditions.dart';

/// HCT, hue, chroma, and tone. A color system that provides a perceptually
/// accurate color measurement system that can also accurately render what
/// colors will appear as in different lighting environments.
final class Hct {
  final double hue;
  final double chroma;
  final double tone;
  final int _argb;

  const Hct._(this._argb, this.hue, this.chroma, this.tone);

  factory Hct.from(double hue, double chroma, double tone) =>
      Hct.fromInt(HctSolver.solveToInt(hue, chroma, tone));

  factory Hct.fromInt(int argb) {
    final color = argb & 0xFFFFFFFF;
    final cam = Cam16.fromInt(color);
    return Hct._(color, cam.hue, cam.chroma, ColorUtils.lstarFromArgb(color));
  }

  int toInt() => _argb;
  Hct withHue(double newHue) => Hct.from(newHue, chroma, tone);
  Hct withChroma(double newChroma) => Hct.from(hue, newChroma, tone);
  Hct withTone(double newTone) => Hct.from(hue, chroma, newTone);

  static bool isBlue(double hue) => hue >= 250 && hue < 270;
  static bool isYellow(double hue) => hue >= 105 && hue < 125;
  static bool isCyan(double hue) => hue >= 170 && hue < 207;

  @override
  bool operator ==(Object other) => other is Hct && _argb == other._argb;
  @override
  int get hashCode => _argb.hashCode;
  @override
  String toString() => 'H${hue.round()} C${chroma.round()} T${tone.round()}';

  Hct inViewingConditions(ViewingConditions vc) {
    // 1. Use CAM16 to find XYZ coordinates of color in specified VC.
    final cam16 = Cam16.fromInt(toInt());
    final viewedInVc = cam16.xyzInViewingConditions(vc);

    // 2. Create CAM16 of those XYZ coordinates in default VC.
    final recastInVc = Cam16.fromXyzInViewingConditions(
      viewedInVc[0],
      viewedInVc[1],
      viewedInVc[2],
      ViewingConditions.standard,
    );

    // 3. Create HCT from:
    // - CAM16 using default VC with XYZ coordinates in specified VC.
    // - L* converted from Y in XYZ coordinates in specified VC.
    final recastHct = Hct.from(
      recastInVc.hue,
      recastInVc.chroma,
      ColorUtils.lstarFromY(viewedInVc[1]),
    );
    return recastHct;
  }
}
