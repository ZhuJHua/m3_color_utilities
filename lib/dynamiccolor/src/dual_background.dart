import 'dart:math';

import '../../contrast/contrast.dart';
import '../dynamic_color.dart';

double resolveDualBackground(
    double tone, double background, double secondBackground, double ratio) {
  final upper = max(background, secondBackground);
  final lower = min(background, secondBackground);
  if (Contrast.ratioOfTones(upper, tone) >= ratio &&
      Contrast.ratioOfTones(lower, tone) >= ratio) {
    return tone;
  }
  final light = Contrast.lighter(upper, ratio);
  final dark = Contrast.darker(lower, ratio);
  if (DynamicColor.tonePrefersLightForeground(background) ||
      DynamicColor.tonePrefersLightForeground(secondBackground)) {
    return light ?? 100;
  }
  return dark ?? light ?? 0;
}
