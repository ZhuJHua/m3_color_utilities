import '../contrast/contrast.dart';
import '../hct/hct.dart';
import '../palettes/tonal_palette.dart';
import 'color_spec.dart';
import 'color_specs.dart';
import 'contrast_curve.dart';
import 'dynamic_scheme.dart';
import 'tone_delta_pair.dart';

final class DynamicColor {
  final String name;
  final TonalPalette Function(DynamicScheme) palette;
  final double Function(DynamicScheme) tone;
  final bool isBackground;
  final double Function(DynamicScheme)? chromaMultiplier;
  final DynamicColor? Function(DynamicScheme)? background, secondBackground;
  final ContrastCurve? Function(DynamicScheme)? contrastCurve;
  final ToneDeltaPair? Function(DynamicScheme)? toneDeltaPair;
  final double? Function(DynamicScheme)? opacity;
  final _hctCache = Map<DynamicScheme, Hct>.identity();

  DynamicColor(
      {required this.name,
      required this.palette,
      double Function(DynamicScheme)? tone,
      this.isBackground = false,
      this.chromaMultiplier,
      this.background,
      this.secondBackground,
      this.contrastCurve,
      this.toneDeltaPair,
      this.opacity})
      : tone = tone ?? getInitialToneFromBackground(background) {
    if (background == null && secondBackground != null) {
      throw ArgumentError('A second background requires a background');
    }
    if ((background == null) != (contrastCurve == null)) {
      throw ArgumentError('Provide background and contrastCurve together');
    }
  }

  factory DynamicColor.fromArgb(String name, int argb) {
    final hct = Hct.fromInt(argb);
    final palette = TonalPalette.fromHct(hct);
    return DynamicColor(
        name: name, palette: (_) => palette, tone: (_) => hct.tone);
  }

  DynamicColor renamed(String name, {double Function(DynamicScheme)? tone}) =>
      DynamicColor(
          name: name,
          palette: palette,
          tone: tone ?? this.tone,
          isBackground: isBackground,
          chromaMultiplier: chromaMultiplier,
          background: background,
          secondBackground: secondBackground,
          contrastCurve: contrastCurve,
          toneDeltaPair: toneDeltaPair,
          opacity: opacity);

  DynamicColor extendSpecVersion(
      SpecVersion specVersion, DynamicColor extendedColor) {
    if (name != extendedColor.name ||
        isBackground != extendedColor.isBackground) {
      throw ArgumentError(
          'An extended color must have the same name and isBackground value');
    }
    DynamicColor select(DynamicScheme scheme) =>
        scheme.specVersion >= specVersion ? extendedColor : this;
    return DynamicColor(
        name: name,
        palette: (scheme) => select(scheme).palette(scheme),
        tone: (scheme) => select(scheme).tone(scheme),
        isBackground: isBackground,
        chromaMultiplier: (scheme) =>
            select(scheme).chromaMultiplier?.call(scheme) ?? 1,
        background: (scheme) => select(scheme).background?.call(scheme),
        secondBackground: (scheme) =>
            select(scheme).secondBackground?.call(scheme),
        contrastCurve: (scheme) => select(scheme).contrastCurve?.call(scheme),
        toneDeltaPair: (scheme) => select(scheme).toneDeltaPair?.call(scheme),
        opacity: (scheme) => select(scheme).opacity?.call(scheme));
  }

  int getArgb(DynamicScheme scheme) {
    final argb = getHct(scheme).toInt();
    final opacityPercentage = opacity?.call(scheme);
    if (opacityPercentage == null) return argb;
    final alpha = (opacityPercentage * 255).round().clamp(0, 255);
    return ((argb & 0x00FFFFFF) | (alpha << 24)) & 0xFFFFFFFF;
  }

  Hct getHct(DynamicScheme scheme) {
    final cached = _hctCache[scheme];
    if (cached != null) return cached;
    final hct = ColorSpecs.get(scheme.specVersion).getHct(scheme, this);
    if (_hctCache.length > 4) _hctCache.clear();
    return _hctCache[scheme] = hct;
  }

  double getTone(DynamicScheme scheme) =>
      ColorSpecs.get(scheme.specVersion).getTone(scheme, this);
  static double Function(DynamicScheme) getInitialToneFromBackground(
          DynamicColor? Function(DynamicScheme)? background) =>
      (scheme) => background?.call(scheme)?.getTone(scheme) ?? 50;
  static bool tonePrefersLightForeground(double tone) => tone.round() < 60;
  static bool toneAllowsLightForeground(double tone) => tone.round() <= 49;
  static double enableLightForeground(double tone) =>
      tonePrefersLightForeground(tone) && !toneAllowsLightForeground(tone)
          ? 49
          : tone;
  static double foregroundTone(double bgTone, double ratio) {
    final lighter = Contrast.lighterUnsafe(bgTone, ratio);
    final darker = Contrast.darkerUnsafe(bgTone, ratio);
    final lightRatio = Contrast.ratioOfTones(lighter, bgTone);
    final darkRatio = Contrast.ratioOfTones(darker, bgTone);
    if (tonePrefersLightForeground(bgTone)) {
      final negligibleDifference = (lightRatio - darkRatio).abs() < 0.1 &&
          lightRatio < ratio &&
          darkRatio < ratio;
      return lightRatio >= ratio ||
              lightRatio >= darkRatio ||
              negligibleDifference
          ? lighter
          : darker;
    }
    return darkRatio >= ratio || darkRatio >= lightRatio ? darker : lighter;
  }
}
