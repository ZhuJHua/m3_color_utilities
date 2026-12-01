import 'dart:math' as math;

import '../hct/hct.dart';
import '../palettes/tonal_palette.dart';
import '../scheme/scheme_cmf.dart';
import '../utils/math_utils.dart';
import 'color_spec.dart';
import 'color_specs.dart';
import 'dynamic_color.dart';
import 'material_dynamic_colors.dart';
import 'variant.dart';

enum Platform { phone, watch }

class DynamicScheme {
  static const SpecVersion defaultSpecVersion = SpecVersion.spec2021;
  static const Platform defaultPlatform = Platform.phone;
  final List<Hct> sourceColorHctList;
  Hct get sourceColorHct => sourceColorHctList.first;
  int get sourceColorArgb => sourceColorHct.toInt();
  final Variant variant;
  final bool isDark;
  final double contrastLevel;
  final SpecVersion specVersion;
  final Platform platform;
  late final TonalPalette primaryPalette;
  late final TonalPalette secondaryPalette;
  late final TonalPalette tertiaryPalette;
  late final TonalPalette neutralPalette;
  late final TonalPalette neutralVariantPalette;
  late final TonalPalette errorPalette;
  DynamicScheme({
    Hct? sourceColorHct,
    List<Hct>? sourceColorHctList,
    required this.variant,
    required this.isDark,
    this.contrastLevel = 0,
    SpecVersion specVersion = defaultSpecVersion,
    this.platform = defaultPlatform,
    TonalPalette? primaryPalette,
    TonalPalette? secondaryPalette,
    TonalPalette? tertiaryPalette,
    TonalPalette? neutralPalette,
    TonalPalette? neutralVariantPalette,
    TonalPalette? errorPalette,
  })  : sourceColorHctList = List<Hct>.unmodifiable(
            sourceColorHctList ?? [if (sourceColorHct != null) sourceColorHct]),
        specVersion = maybeFallbackSpecVersion(specVersion, variant, platform) {
    if (this.sourceColorHctList.isEmpty) {
      throw ArgumentError('At least one source color is required');
    }
    final seed = this.sourceColorHct;
    final second =
        this.sourceColorHctList.length > 1 ? this.sourceColorHctList[1] : seed;
    final spec = ColorSpecs.get(this.specVersion);
    if (variant == Variant.cmf) {
      this.primaryPalette = primaryPalette ??
          TonalPalette.fromHueAndChroma(seed.hue, seed.chroma);
      this.secondaryPalette = secondaryPalette ??
          TonalPalette.fromHueAndChroma(seed.hue, seed.chroma * 0.5);
      this.tertiaryPalette = tertiaryPalette ??
          TonalPalette.fromHueAndChroma(
              second.hue, second == seed ? seed.chroma * 0.75 : second.chroma);
      this.neutralPalette = neutralPalette ??
          TonalPalette.fromHueAndChroma(seed.hue, seed.chroma * 0.2);
      this.neutralVariantPalette = neutralVariantPalette ??
          TonalPalette.fromHueAndChroma(seed.hue, seed.chroma * 0.2);
      this.errorPalette = errorPalette ??
          TonalPalette.fromHueAndChroma(
              SchemeCmf.getErrorHue(seed.hue, second.hue),
              math.max(seed.chroma, 50));
      return;
    }
    this.primaryPalette = primaryPalette ??
        spec.getPrimaryPalette(variant, seed, isDark, platform, contrastLevel);
    this.secondaryPalette = secondaryPalette ??
        spec.getSecondaryPalette(
            variant, seed, isDark, platform, contrastLevel);
    this.tertiaryPalette = tertiaryPalette ??
        (variant == Variant.content &&
                platform == Platform.watch &&
                second != seed
            ? TonalPalette.fromHueAndChroma(second.hue, second.chroma)
            : spec.getTertiaryPalette(
                variant, seed, isDark, platform, contrastLevel));
    this.neutralPalette = neutralPalette ??
        spec.getNeutralPalette(variant, seed, isDark, platform, contrastLevel);
    this.neutralVariantPalette = neutralVariantPalette ??
        spec.getNeutralVariantPalette(
            variant, seed, isDark, platform, contrastLevel);
    this.errorPalette = errorPalette ??
        spec.getErrorPalette(variant, seed, isDark, platform, contrastLevel);
  }
  DynamicScheme.from(DynamicScheme other, {bool? isDark, double? contrastLevel})
      : this(
          sourceColorHctList: other.sourceColorHctList,
          variant: other.variant,
          isDark: isDark ?? other.isDark,
          contrastLevel: contrastLevel ?? other.contrastLevel,
          specVersion: other.specVersion,
          platform: other.platform,
          primaryPalette: other.primaryPalette,
          secondaryPalette: other.secondaryPalette,
          tertiaryPalette: other.tertiaryPalette,
          neutralPalette: other.neutralPalette,
          neutralVariantPalette: other.neutralVariantPalette,
          errorPalette: other.errorPalette,
        );
  static SpecVersion maybeFallbackSpecVersion(
      SpecVersion specVersion, Variant variant, Platform platform) {
    if (variant == Variant.cmf) return specVersion;
    if (variant == Variant.expressive ||
        variant == Variant.vibrant ||
        variant == Variant.tonalSpot ||
        variant == Variant.neutral ||
        (platform == Platform.watch && variant == Variant.content)) {
      return specVersion == SpecVersion.spec2026
          ? SpecVersion.spec2025
          : specVersion;
    }
    return SpecVersion.spec2021;
  }

  static double getPiecewiseHue(
      Hct sourceColorHct, List<double> hueBreakpoints, List<double> hues) {
    final count = math.min(hueBreakpoints.length - 1, hues.length);
    for (var index = 0; index < count; index++) {
      if (sourceColorHct.hue >= hueBreakpoints[index] &&
          sourceColorHct.hue < hueBreakpoints[index + 1]) {
        return MathUtils.sanitizeDegreesDouble(hues[index]);
      }
    }
    return sourceColorHct.hue;
  }

  static double getRotatedHue(
      Hct sourceColorHct, List<double> hueBreakpoints, List<double> rotations) {
    if (hueBreakpoints.length < 2 || rotations.isEmpty) {
      return sourceColorHct.hue;
    }
    return MathUtils.sanitizeDegreesDouble(sourceColorHct.hue +
        getPiecewiseHue(sourceColorHct, hueBreakpoints, rotations));
  }

  int getArgb(DynamicColor dynamicColor) => dynamicColor.getArgb(this);
  Hct getHct(DynamicColor dynamicColor) => dynamicColor.getHct(this);
  late final _colors = MaterialDynamicColors(specVersion);
  int get primaryPaletteKeyColor => getArgb(_colors.primaryPaletteKeyColor);
  int get secondaryPaletteKeyColor => getArgb(_colors.secondaryPaletteKeyColor);
  int get tertiaryPaletteKeyColor => getArgb(_colors.tertiaryPaletteKeyColor);
  int get neutralPaletteKeyColor => getArgb(_colors.neutralPaletteKeyColor);
  int get neutralVariantPaletteKeyColor =>
      getArgb(_colors.neutralVariantPaletteKeyColor);
  int get errorPaletteKeyColor => getArgb(_colors.errorPaletteKeyColor);
  int get background => getArgb(_colors.background);
  int get onBackground => getArgb(_colors.onBackground);
  int get surface => getArgb(_colors.surface);
  int get surfaceDim => getArgb(_colors.surfaceDim);
  int get surfaceBright => getArgb(_colors.surfaceBright);
  int get surfaceContainerLowest => getArgb(_colors.surfaceContainerLowest);
  int get surfaceContainerLow => getArgb(_colors.surfaceContainerLow);
  int get surfaceContainer => getArgb(_colors.surfaceContainer);
  int get surfaceContainerHigh => getArgb(_colors.surfaceContainerHigh);
  int get surfaceContainerHighest => getArgb(_colors.surfaceContainerHighest);
  int get onSurface => getArgb(_colors.onSurface);
  int get surfaceVariant => getArgb(_colors.surfaceVariant);
  int get onSurfaceVariant => getArgb(_colors.onSurfaceVariant);
  int get inverseSurface => getArgb(_colors.inverseSurface);
  int get inverseOnSurface => getArgb(_colors.inverseOnSurface);
  int get outline => getArgb(_colors.outline);
  int get outlineVariant => getArgb(_colors.outlineVariant);
  int get shadow => getArgb(_colors.shadow);
  int get scrim => getArgb(_colors.scrim);
  int get surfaceTint => getArgb(_colors.surfaceTint);
  int get primary => getArgb(_colors.primary);
  int? get primaryDim => _colors.primaryDim?.getArgb(this);
  int get onPrimary => getArgb(_colors.onPrimary);
  int get primaryContainer => getArgb(_colors.primaryContainer);
  int get onPrimaryContainer => getArgb(_colors.onPrimaryContainer);
  int get inversePrimary => getArgb(_colors.inversePrimary);
  int get secondary => getArgb(_colors.secondary);
  int? get secondaryDim => _colors.secondaryDim?.getArgb(this);
  int get onSecondary => getArgb(_colors.onSecondary);
  int get secondaryContainer => getArgb(_colors.secondaryContainer);
  int get onSecondaryContainer => getArgb(_colors.onSecondaryContainer);
  int get tertiary => getArgb(_colors.tertiary);
  int? get tertiaryDim => _colors.tertiaryDim?.getArgb(this);
  int get onTertiary => getArgb(_colors.onTertiary);
  int get tertiaryContainer => getArgb(_colors.tertiaryContainer);
  int get onTertiaryContainer => getArgb(_colors.onTertiaryContainer);
  int get error => getArgb(_colors.error);
  int? get errorDim => _colors.errorDim?.getArgb(this);
  int get onError => getArgb(_colors.onError);
  int get errorContainer => getArgb(_colors.errorContainer);
  int get onErrorContainer => getArgb(_colors.onErrorContainer);
  int get primaryFixed => getArgb(_colors.primaryFixed);
  int get primaryFixedDim => getArgb(_colors.primaryFixedDim);
  int get onPrimaryFixed => getArgb(_colors.onPrimaryFixed);
  int get onPrimaryFixedVariant => getArgb(_colors.onPrimaryFixedVariant);
  int get secondaryFixed => getArgb(_colors.secondaryFixed);
  int get secondaryFixedDim => getArgb(_colors.secondaryFixedDim);
  int get onSecondaryFixed => getArgb(_colors.onSecondaryFixed);
  int get onSecondaryFixedVariant => getArgb(_colors.onSecondaryFixedVariant);
  int get tertiaryFixed => getArgb(_colors.tertiaryFixed);
  int get tertiaryFixedDim => getArgb(_colors.tertiaryFixedDim);
  int get onTertiaryFixed => getArgb(_colors.onTertiaryFixed);
  int get onTertiaryFixedVariant => getArgb(_colors.onTertiaryFixedVariant);
}
