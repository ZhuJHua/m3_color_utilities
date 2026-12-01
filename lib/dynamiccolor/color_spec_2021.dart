import 'dart:math' show min, max;

import '../contrast/contrast.dart';
import '../dislike/dislike_analyzer.dart';
import '../hct/hct.dart';
import '../palettes/tonal_palette.dart';
import '../temperature/temperature_cache.dart';
import '../utils/math_utils.dart';
import 'color_spec.dart';
import 'contrast_curve.dart';
import 'dynamic_color.dart';
import 'dynamic_scheme.dart';
import 'src/dual_background.dart';
import 'tone_delta_pair.dart';
import 'variant.dart';

class ColorSpec2021 implements ColorSpec {
  @override
  DynamicColor get primaryPaletteKeyColor => _primaryPaletteKeyColor;
  late final DynamicColor _primaryPaletteKeyColor = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'primary_palette_key_color',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) => scheme.primaryPalette.keyColor.tone,
  );

  @override
  DynamicColor get secondaryPaletteKeyColor => _secondaryPaletteKeyColor;
  late final DynamicColor _secondaryPaletteKeyColor = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'secondary_palette_key_color',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) => scheme.secondaryPalette.keyColor.tone,
  );

  @override
  DynamicColor get tertiaryPaletteKeyColor => _tertiaryPaletteKeyColor;
  late final DynamicColor _tertiaryPaletteKeyColor = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'tertiary_palette_key_color',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) => scheme.tertiaryPalette.keyColor.tone,
  );

  @override
  DynamicColor get neutralPaletteKeyColor => _neutralPaletteKeyColor;
  late final DynamicColor _neutralPaletteKeyColor = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'neutral_palette_key_color',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.neutralPalette.keyColor.tone,
  );

  @override
  DynamicColor get neutralVariantPaletteKeyColor =>
      _neutralVariantPaletteKeyColor;
  late final DynamicColor _neutralVariantPaletteKeyColor = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'neutral_variant_palette_key_color',
    palette: (scheme) => scheme.neutralVariantPalette,
    tone: (scheme) => scheme.neutralVariantPalette.keyColor.tone,
  );

  @override
  DynamicColor get errorPaletteKeyColor => _errorPaletteKeyColor;
  late final DynamicColor _errorPaletteKeyColor = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'error_palette_key_color',
    palette: (scheme) => scheme.errorPalette,
    tone: (scheme) => scheme.errorPalette.keyColor.tone,
  );

  @override
  DynamicColor get background => _background;
  late final DynamicColor _background = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'background',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark ? 6.0 : 98.0,
    isBackground: true,
  );

  @override
  DynamicColor get onBackground => _onBackground;
  late final DynamicColor _onBackground = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_background',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark ? 90.0 : 10.0,
    background: (scheme) => background,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 3.0, 4.5, 7.0),
  );

  @override
  DynamicColor get surface => _surface;
  late final DynamicColor _surface = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark ? 6.0 : 98.0,
    isBackground: true,
  );

  @override
  DynamicColor get surfaceDim => _surfaceDim;
  late final DynamicColor _surfaceDim = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_dim',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark
        ? 6.0
        : const ContrastCurve(87.0, 87.0, 80.0, 75.0).get(scheme.contrastLevel),
    isBackground: true,
  );

  @override
  DynamicColor get surfaceBright => _surfaceBright;
  late final DynamicColor _surfaceBright = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_bright',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark
        ? const ContrastCurve(24.0, 24.0, 29.0, 34.0).get(scheme.contrastLevel)
        : 98.0,
    isBackground: true,
  );

  @override
  DynamicColor get surfaceContainerLowest => _surfaceContainerLowest;
  late final DynamicColor _surfaceContainerLowest = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_container_lowest',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark
        ? const ContrastCurve(4.0, 4.0, 2.0, 0.0).get(scheme.contrastLevel)
        : 100.0,
    isBackground: true,
  );

  @override
  DynamicColor get surfaceContainerLow => _surfaceContainerLow;
  late final DynamicColor _surfaceContainerLow = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_container_low',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark
        ? const ContrastCurve(10.0, 10.0, 11.0, 12.0).get(scheme.contrastLevel)
        : const ContrastCurve(96.0, 96.0, 96.0, 95.0).get(scheme.contrastLevel),
    isBackground: true,
  );

  @override
  DynamicColor get surfaceContainer => _surfaceContainer;
  late final DynamicColor _surfaceContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_container',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark
        ? const ContrastCurve(12.0, 12.0, 16.0, 20.0).get(scheme.contrastLevel)
        : const ContrastCurve(94.0, 94.0, 92.0, 90.0).get(scheme.contrastLevel),
    isBackground: true,
  );

  @override
  DynamicColor get surfaceContainerHigh => _surfaceContainerHigh;
  late final DynamicColor _surfaceContainerHigh = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_container_high',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark
        ? const ContrastCurve(17.0, 17.0, 21.0, 25.0).get(scheme.contrastLevel)
        : const ContrastCurve(92.0, 92.0, 88.0, 85.0).get(scheme.contrastLevel),
    isBackground: true,
  );

  @override
  DynamicColor get surfaceContainerHighest => _surfaceContainerHighest;
  late final DynamicColor _surfaceContainerHighest = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_container_highest',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark
        ? const ContrastCurve(22.0, 22.0, 26.0, 30.0).get(scheme.contrastLevel)
        : const ContrastCurve(90.0, 90.0, 84.0, 80.0).get(scheme.contrastLevel),
    isBackground: true,
  );

  @override
  DynamicColor get onSurface => _onSurface;
  late final DynamicColor _onSurface = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_surface',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark ? 90.0 : 10.0,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get surfaceVariant => _surfaceVariant;
  late final DynamicColor _surfaceVariant = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_variant',
    palette: (scheme) => scheme.neutralVariantPalette,
    tone: (scheme) => scheme.isDark ? 30.0 : 90.0,
    isBackground: true,
  );

  @override
  DynamicColor get onSurfaceVariant => _onSurfaceVariant;
  late final DynamicColor _onSurfaceVariant = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_surface_variant',
    palette: (scheme) => scheme.neutralVariantPalette,
    tone: (scheme) => scheme.isDark ? 80.0 : 30.0,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor get inverseSurface => _inverseSurface;
  late final DynamicColor _inverseSurface = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'inverse_surface',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark ? 90.0 : 20.0,
    isBackground: true,
  );

  @override
  DynamicColor get inverseOnSurface => _inverseOnSurface;
  late final DynamicColor _inverseOnSurface = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'inverse_on_surface',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => scheme.isDark ? 20.0 : 95.0,
    background: (scheme) => inverseSurface,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get outline => _outline;
  late final DynamicColor _outline = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'outline',
    palette: (scheme) => scheme.neutralVariantPalette,
    tone: (scheme) => scheme.isDark ? 60.0 : 50.0,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.5, 3.0, 4.5, 7.0),
  );

  @override
  DynamicColor get outlineVariant => _outlineVariant;
  late final DynamicColor _outlineVariant = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'outline_variant',
    palette: (scheme) => scheme.neutralVariantPalette,
    tone: (scheme) => scheme.isDark ? 30.0 : 80.0,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
  );

  @override
  DynamicColor get shadow => _shadow;
  late final DynamicColor _shadow = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'shadow',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => 0.0,
  );

  @override
  DynamicColor get scrim => _scrim;
  late final DynamicColor _scrim = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'scrim',
    palette: (scheme) => scheme.neutralPalette,
    tone: (scheme) => 0.0,
  );

  @override
  DynamicColor get surfaceTint => _surfaceTint;
  late final DynamicColor _surfaceTint = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'surface_tint',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) => scheme.isDark ? 80.0 : 40.0,
    isBackground: true,
  );

  @override
  DynamicColor get primary => _primary;
  late final DynamicColor _primary = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'primary',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 100.0 : 0.0;
      }
      return scheme.isDark ? 80.0 : 40.0;
    },
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 7.0),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        primaryContainer, primary, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor? get primaryDim => null;

  @override
  DynamicColor get onPrimary => _onPrimary;
  late final DynamicColor _onPrimary = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_primary',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 10.0 : 90.0;
      }
      return scheme.isDark ? 20.0 : 100.0;
    },
    background: (scheme) => primary,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get primaryContainer => _primaryContainer;
  late final DynamicColor _primaryContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'primary_container',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) {
      if (_isFidelity(scheme)) {
        return scheme.sourceColorHct.tone;
      }
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 85.0 : 25.0;
      }
      return scheme.isDark ? 30.0 : 90.0;
    },
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        primaryContainer, primary, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor get onPrimaryContainer => _onPrimaryContainer;
  late final DynamicColor _onPrimaryContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_primary_container',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) {
      if (_isFidelity(scheme)) {
        return DynamicColor.foregroundTone(primaryContainer.tone(scheme), 4.5);
      }
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 0.0 : 100.0;
      }
      return scheme.isDark ? 90.0 : 30.0;
    },
    background: (scheme) => primaryContainer,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor get inversePrimary => _inversePrimary;
  late final DynamicColor _inversePrimary = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'inverse_primary',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) => scheme.isDark ? 40.0 : 80.0,
    background: (scheme) => inverseSurface,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 7.0),
  );

  @override
  DynamicColor get secondary => _secondary;
  late final DynamicColor _secondary = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'secondary',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) => scheme.isDark ? 80.0 : 40.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 7.0),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        secondaryContainer, secondary, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor? get secondaryDim => null;

  @override
  DynamicColor get onSecondary => _onSecondary;
  late final DynamicColor _onSecondary = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_secondary',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 10.0 : 100.0;
      }
      return scheme.isDark ? 20.0 : 100.0;
    },
    background: (scheme) => secondary,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get secondaryContainer => _secondaryContainer;
  late final DynamicColor _secondaryContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'secondary_container',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) {
      final double initialTone = scheme.isDark ? 30.0 : 90.0;
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 30.0 : 85.0;
      }
      if (!_isFidelity(scheme)) {
        return initialTone;
      }
      return _findDesiredChromaByTone(scheme.secondaryPalette.hue,
          scheme.secondaryPalette.chroma, initialTone, !scheme.isDark);
    },
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        secondaryContainer, secondary, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor get onSecondaryContainer => _onSecondaryContainer;
  late final DynamicColor _onSecondaryContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_secondary_container',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 90.0 : 10.0;
      }
      if (!_isFidelity(scheme)) {
        return scheme.isDark ? 90.0 : 30.0;
      }
      return DynamicColor.foregroundTone(secondaryContainer.tone(scheme), 4.5);
    },
    background: (scheme) => secondaryContainer,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor get tertiary => _tertiary;
  late final DynamicColor _tertiary = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'tertiary',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 90.0 : 25.0;
      }
      return scheme.isDark ? 80.0 : 40.0;
    },
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 7.0),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        tertiaryContainer, tertiary, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor? get tertiaryDim => null;

  @override
  DynamicColor get onTertiary => _onTertiary;
  late final DynamicColor _onTertiary = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_tertiary',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 10.0 : 90.0;
      }
      return scheme.isDark ? 20.0 : 100.0;
    },
    background: (scheme) => tertiary,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get tertiaryContainer => _tertiaryContainer;
  late final DynamicColor _tertiaryContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'tertiary_container',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 60.0 : 49.0;
      }
      if (!_isFidelity(scheme)) {
        return scheme.isDark ? 30.0 : 90.0;
      }
      final Hct proposedHct =
          scheme.tertiaryPalette.getHct(scheme.sourceColorHct.tone);
      return DislikeAnalyzer.fixIfDisliked(proposedHct).tone;
    },
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        tertiaryContainer, tertiary, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor get onTertiaryContainer => _onTertiaryContainer;
  late final DynamicColor _onTertiaryContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_tertiary_container',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 0.0 : 100.0;
      }
      if (!_isFidelity(scheme)) {
        return scheme.isDark ? 90.0 : 30.0;
      }
      return DynamicColor.foregroundTone(tertiaryContainer.tone(scheme), 4.5);
    },
    background: (scheme) => tertiaryContainer,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor get error => _error;
  late final DynamicColor _error = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'error',
    palette: (scheme) => scheme.errorPalette,
    tone: (scheme) => scheme.isDark ? 80.0 : 40.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 7.0),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        errorContainer, error, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor? get errorDim => null;

  @override
  DynamicColor get onError => _onError;
  late final DynamicColor _onError = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_error',
    palette: (scheme) => scheme.errorPalette,
    tone: (scheme) => scheme.isDark ? 20.0 : 100.0,
    background: (scheme) => error,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get errorContainer => _errorContainer;
  late final DynamicColor _errorContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'error_container',
    palette: (scheme) => scheme.errorPalette,
    tone: (scheme) => scheme.isDark ? 30.0 : 90.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        errorContainer, error, 10.0, TonePolarity.nearer,
        stayTogether: false),
  );

  @override
  DynamicColor get onErrorContainer => _onErrorContainer;
  late final DynamicColor _onErrorContainer = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_error_container',
    palette: (scheme) => scheme.errorPalette,
    tone: (scheme) {
      if (_isMonochrome(scheme)) {
        return scheme.isDark ? 90.0 : 10.0;
      }
      return scheme.isDark ? 90.0 : 30.0;
    },
    background: (scheme) => errorContainer,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor get primaryFixed => _primaryFixed;
  late final DynamicColor _primaryFixed = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'primary_fixed',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 40.0 : 90.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        primaryFixed, primaryFixedDim, 10.0, TonePolarity.lighter,
        stayTogether: true),
  );

  @override
  DynamicColor get primaryFixedDim => _primaryFixedDim;
  late final DynamicColor _primaryFixedDim = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'primary_fixed_dim',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 30.0 : 80.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        primaryFixed, primaryFixedDim, 10.0, TonePolarity.lighter,
        stayTogether: true),
  );

  @override
  DynamicColor get onPrimaryFixed => _onPrimaryFixed;
  late final DynamicColor _onPrimaryFixed = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_primary_fixed',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 100.0 : 10.0,
    background: (scheme) => primaryFixedDim,
    secondBackground: (scheme) => primaryFixed,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get onPrimaryFixedVariant => _onPrimaryFixedVariant;
  late final DynamicColor _onPrimaryFixedVariant = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_primary_fixed_variant',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 90.0 : 30.0,
    background: (scheme) => primaryFixedDim,
    secondBackground: (scheme) => primaryFixed,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor get secondaryFixed => _secondaryFixed;
  late final DynamicColor _secondaryFixed = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'secondary_fixed',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 80.0 : 90.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        secondaryFixed, secondaryFixedDim, 10.0, TonePolarity.lighter,
        stayTogether: true),
  );

  @override
  DynamicColor get secondaryFixedDim => _secondaryFixedDim;
  late final DynamicColor _secondaryFixedDim = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'secondary_fixed_dim',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 70.0 : 80.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        secondaryFixed, secondaryFixedDim, 10.0, TonePolarity.lighter,
        stayTogether: true),
  );

  @override
  DynamicColor get onSecondaryFixed => _onSecondaryFixed;
  late final DynamicColor _onSecondaryFixed = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_secondary_fixed',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) => 10.0,
    background: (scheme) => secondaryFixedDim,
    secondBackground: (scheme) => secondaryFixed,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get onSecondaryFixedVariant => _onSecondaryFixedVariant;
  late final DynamicColor _onSecondaryFixedVariant = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_secondary_fixed_variant',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 25.0 : 30.0,
    background: (scheme) => secondaryFixedDim,
    secondBackground: (scheme) => secondaryFixed,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor get tertiaryFixed => _tertiaryFixed;
  late final DynamicColor _tertiaryFixed = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'tertiary_fixed',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 40.0 : 90.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        tertiaryFixed, tertiaryFixedDim, 10.0, TonePolarity.lighter,
        stayTogether: true),
  );

  @override
  DynamicColor get tertiaryFixedDim => _tertiaryFixedDim;
  late final DynamicColor _tertiaryFixedDim = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'tertiary_fixed_dim',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 30.0 : 80.0,
    isBackground: true,
    background: highestSurface,
    contrastCurve: (scheme) => const ContrastCurve(1.0, 1.0, 3.0, 4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        tertiaryFixed, tertiaryFixedDim, 10.0, TonePolarity.lighter,
        stayTogether: true),
  );

  @override
  DynamicColor get onTertiaryFixed => _onTertiaryFixed;
  late final DynamicColor _onTertiaryFixed = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_tertiary_fixed',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 100.0 : 10.0,
    background: (scheme) => tertiaryFixedDim,
    secondBackground: (scheme) => tertiaryFixed,
    contrastCurve: (scheme) => const ContrastCurve(4.5, 7.0, 11.0, 21.0),
  );

  @override
  DynamicColor get onTertiaryFixedVariant => _onTertiaryFixedVariant;
  late final DynamicColor _onTertiaryFixedVariant = DynamicColor(
    maxSpecVersion: SpecVersion.spec2021,
    name: 'on_tertiary_fixed_variant',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) => _isMonochrome(scheme) ? 90.0 : 30.0,
    background: (scheme) => tertiaryFixedDim,
    secondBackground: (scheme) => tertiaryFixed,
    contrastCurve: (scheme) => const ContrastCurve(3.0, 4.5, 7.0, 11.0),
  );

  @override
  DynamicColor highestSurface(DynamicScheme scheme) {
    return scheme.isDark ? surfaceBright : surfaceDim;
  }

  bool _isFidelity(DynamicScheme scheme) {
    return scheme.variant == Variant.fidelity ||
        scheme.variant == Variant.content;
  }

  static bool _isMonochrome(DynamicScheme scheme) {
    return scheme.variant == Variant.monochrome;
  }

  static double _findDesiredChromaByTone(
      double hue, double chroma, double tone, bool byDecreasingTone) {
    double answer = tone;

    Hct closestToChroma = Hct.from(hue, chroma, tone);
    if (closestToChroma.chroma < chroma) {
      double chromaPeak = closestToChroma.chroma;
      while (closestToChroma.chroma < chroma) {
        answer += byDecreasingTone ? -1.0 : 1.0;
        final Hct potentialSolution = Hct.from(hue, chroma, answer);
        if (chromaPeak > potentialSolution.chroma) {
          break;
        }
        if ((potentialSolution.chroma - chroma).abs() < 0.4) {
          break;
        }

        final double potentialDelta = (potentialSolution.chroma - chroma).abs();
        final double currentDelta = (closestToChroma.chroma - chroma).abs();
        if (potentialDelta < currentDelta) {
          closestToChroma = potentialSolution;
        }
        chromaPeak = max(chromaPeak, potentialSolution.chroma);
      }
    }

    return answer;
  }

  @override
  Hct getHct(DynamicScheme scheme, DynamicColor color) {
    final double tone = getTone(scheme, color);
    return color.palette(scheme).getHct(tone);
  }

  @override
  double getTone(DynamicScheme scheme, DynamicColor color) {
    final bool decreasingContrast = scheme.contrastLevel < 0;
    final toneDeltaPair = color.toneDeltaPair?.call(scheme);

    if (toneDeltaPair != null) {
      final DynamicColor roleA = toneDeltaPair.roleA;
      final DynamicColor roleB = toneDeltaPair.roleB;
      final double delta = toneDeltaPair.delta;
      final TonePolarity polarity = toneDeltaPair.polarity;
      final bool stayTogether = toneDeltaPair.stayTogether;

      final bool aIsNearer = (polarity == TonePolarity.nearer ||
          (polarity == TonePolarity.lighter && !scheme.isDark) ||
          (polarity == TonePolarity.darker && scheme.isDark));
      final DynamicColor nearer = aIsNearer ? roleA : roleB;
      final DynamicColor farther = aIsNearer ? roleB : roleA;
      final bool amNearer = color.name == nearer.name;
      final double expansionDirection = scheme.isDark ? 1 : -1;
      double nearerTone = nearer.tone(scheme);
      double fartherTone = farther.tone(scheme);

      final bg = color.background?.call(scheme);
      final nearerCurve = nearer.contrastCurve?.call(scheme);
      final fartherCurve = farther.contrastCurve?.call(scheme);
      if (bg != null && nearerCurve != null && fartherCurve != null) {
        final double nearerContrast = nearerCurve.get(scheme.contrastLevel);
        final double fartherContrast = fartherCurve.get(scheme.contrastLevel);
        final double bgTone = bg.getTone(scheme);

        if (decreasingContrast ||
            Contrast.ratioOfTones(bgTone, nearerTone) < nearerContrast) {
          nearerTone = DynamicColor.foregroundTone(bgTone, nearerContrast);
        }

        if (decreasingContrast ||
            Contrast.ratioOfTones(bgTone, fartherTone) < fartherContrast) {
          fartherTone = DynamicColor.foregroundTone(bgTone, fartherContrast);
        }
      }

      if ((fartherTone - nearerTone) * expansionDirection < delta) {
        fartherTone = MathUtils.clampDouble(
            0, 100, nearerTone + delta * expansionDirection);

        if ((fartherTone - nearerTone) * expansionDirection < delta) {
          nearerTone = MathUtils.clampDouble(
              0, 100, fartherTone - delta * expansionDirection);
        }
      }

      if (50 <= nearerTone && nearerTone < 60) {
        if (expansionDirection > 0) {
          nearerTone = 60;
          fartherTone =
              max(fartherTone, nearerTone + delta * expansionDirection);
        } else {
          nearerTone = 49;
          fartherTone =
              min(fartherTone, nearerTone + delta * expansionDirection);
        }
      } else if (50 <= fartherTone && fartherTone < 60) {
        if (stayTogether) {
          if (expansionDirection > 0) {
            nearerTone = 60;
            fartherTone =
                max(fartherTone, nearerTone + delta * expansionDirection);
          } else {
            nearerTone = 49;
            fartherTone =
                min(fartherTone, nearerTone + delta * expansionDirection);
          }
        } else {
          if (expansionDirection > 0) {
            fartherTone = 60;
          } else {
            fartherTone = 49;
          }
        }
      }

      return amNearer ? nearerTone : fartherTone;
    } else {
      double answer = color.tone(scheme);

      final background = color.background?.call(scheme);
      final curve = color.contrastCurve?.call(scheme);
      if (background == null || curve == null) return answer;
      final bgTone = background.getTone(scheme);
      final desiredRatio = curve.get(scheme.contrastLevel);

      if (decreasingContrast ||
          Contrast.ratioOfTones(bgTone, answer) < desiredRatio) {
        answer = DynamicColor.foregroundTone(bgTone, desiredRatio);
      }

      if (color.isBackground && 50 <= answer && answer < 60) {
        if (Contrast.ratioOfTones(49, bgTone) >= desiredRatio) {
          answer = 49;
        } else {
          answer = 60;
        }
      }

      final second = color.secondBackground?.call(scheme);
      if (second == null) return answer;
      return resolveDualBackground(
          answer, bgTone, second.getTone(scheme), desiredRatio);
    }
  }

  @override
  TonalPalette getPrimaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.content || Variant.fidelity:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, sourceColorHct.chroma);
      case Variant.fruitSalad:
        return TonalPalette.fromHueAndChroma(
            MathUtils.sanitizeDegreesDouble(sourceColorHct.hue - 50.0), 48.0);
      case Variant.monochrome:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 0.0);
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 12.0);
      case Variant.rainbow:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 48.0);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 36.0);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            MathUtils.sanitizeDegreesDouble(sourceColorHct.hue + 240), 40);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 200.0);
      default:
        throw ArgumentError.value(variant, 'variant');
    }
  }

  @override
  TonalPalette getSecondaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.content || Variant.fidelity:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue,
            max(sourceColorHct.chroma - 32.0, sourceColorHct.chroma * 0.5));
      case Variant.fruitSalad:
        return TonalPalette.fromHueAndChroma(
            MathUtils.sanitizeDegreesDouble(sourceColorHct.hue - 50.0), 36.0);
      case Variant.monochrome:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 0.0);
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 8.0);
      case Variant.rainbow:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 16.0);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 16.0);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            DynamicScheme.getRotatedHue(
                sourceColorHct,
                const [0, 21, 51, 121, 151, 191, 271, 321, 360],
                const [45, 95, 45, 20, 45, 90, 45, 45, 45]),
            24.0);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(
            DynamicScheme.getRotatedHue(
                sourceColorHct,
                const [0, 41, 61, 101, 131, 181, 251, 301, 360],
                const [18, 15, 10, 12, 15, 18, 15, 12, 12]),
            24.0);
      default:
        throw ArgumentError.value(variant, 'variant');
    }
  }

  @override
  TonalPalette getTertiaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.content:
        return TonalPalette.fromHct(DislikeAnalyzer.fixIfDisliked(
            TemperatureCache(sourceColorHct)
                .analogous(count: 3, divisions: 6)[2]));
      case Variant.fidelity:
        return TonalPalette.fromHct(DislikeAnalyzer.fixIfDisliked(
            TemperatureCache(sourceColorHct).complement));
      case Variant.fruitSalad:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 36.0);
      case Variant.monochrome:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 0.0);
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 16.0);
      case Variant.rainbow || Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(
            MathUtils.sanitizeDegreesDouble(sourceColorHct.hue + 60.0), 24.0);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            DynamicScheme.getRotatedHue(
                sourceColorHct,
                const [0, 21, 51, 121, 151, 191, 271, 321, 360],
                const [120, 120, 20, 45, 20, 15, 20, 120, 120]),
            32.0);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(
            DynamicScheme.getRotatedHue(
                sourceColorHct,
                const [0, 41, 61, 101, 131, 181, 251, 301, 360],
                const [35, 30, 20, 25, 30, 35, 30, 25, 25]),
            32.0);
      default:
        throw ArgumentError.value(variant, 'variant');
    }
  }

  @override
  TonalPalette getNeutralPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.content || Variant.fidelity:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, sourceColorHct.chroma / 8.0);
      case Variant.fruitSalad:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 10.0);
      case Variant.monochrome:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 0.0);
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 2.0);
      case Variant.rainbow:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 0.0);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 6.0);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            MathUtils.sanitizeDegreesDouble(sourceColorHct.hue + 15), 8);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 10);
      default:
        throw ArgumentError.value(variant, 'variant');
    }
  }

  @override
  TonalPalette getNeutralVariantPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.content:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, (sourceColorHct.chroma / 8.0) + 4.0);
      case Variant.fidelity:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, (sourceColorHct.chroma / 8.0) + 4.0);
      case Variant.fruitSalad:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 16.0);
      case Variant.monochrome:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 0.0);
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 2.0);
      case Variant.rainbow:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 0.0);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 8.0);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            MathUtils.sanitizeDegreesDouble(sourceColorHct.hue + 15), 12);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 12);
      default:
        throw ArgumentError.value(variant, 'variant');
    }
  }

  @override
  TonalPalette getErrorPalette(Variant variant, Hct sourceColorHct, bool isDark,
      Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.content ||
            Variant.fidelity ||
            Variant.fruitSalad ||
            Variant.monochrome ||
            Variant.neutral ||
            Variant.rainbow ||
            Variant.tonalSpot ||
            Variant.expressive ||
            Variant.vibrant:
        return TonalPalette.fromHueAndChroma(25, 84);
      default:
        throw ArgumentError.value(variant, 'variant');
    }
  }
}
