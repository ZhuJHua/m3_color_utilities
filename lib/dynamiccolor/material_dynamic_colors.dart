import 'color_spec.dart';
import 'color_specs.dart';
import 'dynamic_color.dart';
import 'dynamic_scheme.dart';

final class MaterialDynamicColors {
  final SpecVersion specVersion;
  const MaterialDynamicColors([this.specVersion = SpecVersion.spec2026]);
  ColorSpec get _spec => ColorSpecs.spec2026;
  ColorSpec? get _dimSpec => specVersion == SpecVersion.spec2021 ? null : _spec;
  DynamicColor highestSurface(DynamicScheme scheme) =>
      ColorSpecs.get(scheme.specVersion).highestSurface(scheme);
  DynamicColor get primaryPaletteKeyColor => _spec.primaryPaletteKeyColor;
  DynamicColor get secondaryPaletteKeyColor => _spec.secondaryPaletteKeyColor;
  DynamicColor get tertiaryPaletteKeyColor => _spec.tertiaryPaletteKeyColor;
  DynamicColor get neutralPaletteKeyColor => _spec.neutralPaletteKeyColor;
  DynamicColor get neutralVariantPaletteKeyColor =>
      _spec.neutralVariantPaletteKeyColor;
  DynamicColor get errorPaletteKeyColor => _spec.errorPaletteKeyColor;
  DynamicColor get background => _spec.background;
  DynamicColor get onBackground => _spec.onBackground;
  DynamicColor get surface => _spec.surface;
  DynamicColor get surfaceDim => _spec.surfaceDim;
  DynamicColor get surfaceBright => _spec.surfaceBright;
  DynamicColor get surfaceContainerLowest => _spec.surfaceContainerLowest;
  DynamicColor get surfaceContainerLow => _spec.surfaceContainerLow;
  DynamicColor get surfaceContainer => _spec.surfaceContainer;
  DynamicColor get surfaceContainerHigh => _spec.surfaceContainerHigh;
  DynamicColor get surfaceContainerHighest => _spec.surfaceContainerHighest;
  DynamicColor get onSurface => _spec.onSurface;
  DynamicColor get surfaceVariant => _spec.surfaceVariant;
  DynamicColor get onSurfaceVariant => _spec.onSurfaceVariant;
  DynamicColor get inverseSurface => _spec.inverseSurface;
  DynamicColor get inverseOnSurface => _spec.inverseOnSurface;
  DynamicColor get outline => _spec.outline;
  DynamicColor get outlineVariant => _spec.outlineVariant;
  DynamicColor get shadow => _spec.shadow;
  DynamicColor get scrim => _spec.scrim;
  DynamicColor get surfaceTint => _spec.surfaceTint;
  DynamicColor get primary => _spec.primary;
  DynamicColor? get primaryDim => _dimSpec?.primaryDim;
  DynamicColor get onPrimary => _spec.onPrimary;
  DynamicColor get primaryContainer => _spec.primaryContainer;
  DynamicColor get onPrimaryContainer => _spec.onPrimaryContainer;
  DynamicColor get inversePrimary => _spec.inversePrimary;
  DynamicColor get secondary => _spec.secondary;
  DynamicColor? get secondaryDim => _dimSpec?.secondaryDim;
  DynamicColor get onSecondary => _spec.onSecondary;
  DynamicColor get secondaryContainer => _spec.secondaryContainer;
  DynamicColor get onSecondaryContainer => _spec.onSecondaryContainer;
  DynamicColor get tertiary => _spec.tertiary;
  DynamicColor? get tertiaryDim => _dimSpec?.tertiaryDim;
  DynamicColor get onTertiary => _spec.onTertiary;
  DynamicColor get tertiaryContainer => _spec.tertiaryContainer;
  DynamicColor get onTertiaryContainer => _spec.onTertiaryContainer;
  DynamicColor get error => _spec.error;
  DynamicColor? get errorDim => _dimSpec?.errorDim;
  DynamicColor get onError => _spec.onError;
  DynamicColor get errorContainer => _spec.errorContainer;
  DynamicColor get onErrorContainer => _spec.onErrorContainer;
  DynamicColor get primaryFixed => _spec.primaryFixed;
  DynamicColor get primaryFixedDim => _spec.primaryFixedDim;
  DynamicColor get onPrimaryFixed => _spec.onPrimaryFixed;
  DynamicColor get onPrimaryFixedVariant => _spec.onPrimaryFixedVariant;
  DynamicColor get secondaryFixed => _spec.secondaryFixed;
  DynamicColor get secondaryFixedDim => _spec.secondaryFixedDim;
  DynamicColor get onSecondaryFixed => _spec.onSecondaryFixed;
  DynamicColor get onSecondaryFixedVariant => _spec.onSecondaryFixedVariant;
  DynamicColor get tertiaryFixed => _spec.tertiaryFixed;
  DynamicColor get tertiaryFixedDim => _spec.tertiaryFixedDim;
  DynamicColor get onTertiaryFixed => _spec.onTertiaryFixed;
  DynamicColor get onTertiaryFixedVariant => _spec.onTertiaryFixedVariant;
  List<DynamicColor> get allDynamicColors => <DynamicColor?>[
        primaryPaletteKeyColor,
        secondaryPaletteKeyColor,
        tertiaryPaletteKeyColor,
        neutralPaletteKeyColor,
        neutralVariantPaletteKeyColor,
        errorPaletteKeyColor,
        background,
        onBackground,
        surface,
        surfaceDim,
        surfaceBright,
        surfaceContainerLowest,
        surfaceContainerLow,
        surfaceContainer,
        surfaceContainerHigh,
        surfaceContainerHighest,
        onSurface,
        surfaceVariant,
        onSurfaceVariant,
        inverseSurface,
        inverseOnSurface,
        outline,
        outlineVariant,
        shadow,
        scrim,
        surfaceTint,
        primary,
        primaryDim,
        onPrimary,
        primaryContainer,
        onPrimaryContainer,
        inversePrimary,
        secondary,
        secondaryDim,
        onSecondary,
        secondaryContainer,
        onSecondaryContainer,
        tertiary,
        tertiaryDim,
        onTertiary,
        tertiaryContainer,
        onTertiaryContainer,
        error,
        errorDim,
        onError,
        errorContainer,
        onErrorContainer,
        primaryFixed,
        primaryFixedDim,
        onPrimaryFixed,
        onPrimaryFixedVariant,
        secondaryFixed,
        secondaryFixedDim,
        onSecondaryFixed,
        onSecondaryFixedVariant,
        tertiaryFixed,
        tertiaryFixedDim,
        onTertiaryFixed,
        onTertiaryFixedVariant,
      ].whereType<DynamicColor>().toList();
}
