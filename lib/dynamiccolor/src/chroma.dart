import '../../hct/hct.dart';
import '../../palettes/tonal_palette.dart';
import '../../utils/math_utils.dart';
import '../contrast_curve.dart';

double _findBestToneForChroma(
    double hue, double chroma, double tone, bool byDecreasingTone) {
  double answer = tone;
  Hct bestCandidate = Hct.from(hue, chroma, answer);
  while (bestCandidate.chroma < chroma) {
    if (tone < 0 || tone > 100) {
      break;
    }
    tone += byDecreasingTone ? -1.0 : 1.0;
    final Hct newCandidate = Hct.from(hue, chroma, tone);
    if (bestCandidate.chroma < newCandidate.chroma) {
      bestCandidate = newCandidate;
      answer = tone;
    }
  }
  return answer;
}

double tMaxC(TonalPalette palette,
    [double lowerBound = 0,
    double upperBound = 100,
    double chromaMultiplier = 1]) {
  final double answer = _findBestToneForChroma(
      palette.hue, palette.chroma * chromaMultiplier, 100, true);
  return MathUtils.clampDouble(lowerBound, upperBound, answer);
}

double tMinC(TonalPalette palette,
    [double lowerBound = 0, double upperBound = 100]) {
  final double answer =
      _findBestToneForChroma(palette.hue, palette.chroma, 0, false);
  return MathUtils.clampDouble(lowerBound, upperBound, answer);
}

ContrastCurve getContrastCurve(double defaultContrast) {
  if (defaultContrast == 1.5) {
    return const ContrastCurve(1.5, 1.5, 3, 5.5);
  } else if (defaultContrast == 3) {
    return const ContrastCurve(3, 3, 4.5, 7);
  } else if (defaultContrast == 4.5) {
    return const ContrastCurve(4.5, 4.5, 7, 11);
  } else if (defaultContrast == 6) {
    return const ContrastCurve(6, 6, 7, 11);
  } else if (defaultContrast == 7) {
    return const ContrastCurve(7, 7, 11, 21);
  } else if (defaultContrast == 9) {
    return const ContrastCurve(9, 9, 11, 21);
  } else if (defaultContrast == 11) {
    return const ContrastCurve(11, 11, 21, 21);
  } else if (defaultContrast == 21) {
    return const ContrastCurve(21, 21, 21, 21);
  } else {
    return ContrastCurve(defaultContrast, defaultContrast, 7, 21);
  }
}
