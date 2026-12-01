import '../hct/hct.dart';
import '../palettes/tonal_palette.dart';
import 'dynamic_color.dart';
import 'dynamic_scheme.dart';
import 'variant.dart';

enum SpecVersion implements Comparable<SpecVersion> {
  spec2021,
  spec2025,
  spec2026;

  @override
  int compareTo(SpecVersion other) => index.compareTo(other.index);
  bool operator >=(SpecVersion other) => index >= other.index;
  bool operator <=(SpecVersion other) => index <= other.index;
  bool operator >(SpecVersion other) => index > other.index;
  bool operator <(SpecVersion other) => index < other.index;
}

abstract interface class ColorSpec {
  DynamicColor get primaryPaletteKeyColor;
  DynamicColor get secondaryPaletteKeyColor;
  DynamicColor get tertiaryPaletteKeyColor;
  DynamicColor get neutralPaletteKeyColor;
  DynamicColor get neutralVariantPaletteKeyColor;
  DynamicColor get errorPaletteKeyColor;
  DynamicColor get background;
  DynamicColor get onBackground;
  DynamicColor get surface;
  DynamicColor get surfaceDim;
  DynamicColor get surfaceBright;
  DynamicColor get surfaceContainerLowest;
  DynamicColor get surfaceContainerLow;
  DynamicColor get surfaceContainer;
  DynamicColor get surfaceContainerHigh;
  DynamicColor get surfaceContainerHighest;
  DynamicColor get onSurface;
  DynamicColor get surfaceVariant;
  DynamicColor get onSurfaceVariant;
  DynamicColor get inverseSurface;
  DynamicColor get inverseOnSurface;
  DynamicColor get outline;
  DynamicColor get outlineVariant;
  DynamicColor get shadow;
  DynamicColor get scrim;
  DynamicColor get surfaceTint;
  DynamicColor get primary;
  DynamicColor? get primaryDim;
  DynamicColor get onPrimary;
  DynamicColor get primaryContainer;
  DynamicColor get onPrimaryContainer;
  DynamicColor get inversePrimary;
  DynamicColor get secondary;
  DynamicColor? get secondaryDim;
  DynamicColor get onSecondary;
  DynamicColor get secondaryContainer;
  DynamicColor get onSecondaryContainer;
  DynamicColor get tertiary;
  DynamicColor? get tertiaryDim;
  DynamicColor get onTertiary;
  DynamicColor get tertiaryContainer;
  DynamicColor get onTertiaryContainer;
  DynamicColor get error;
  DynamicColor? get errorDim;
  DynamicColor get onError;
  DynamicColor get errorContainer;
  DynamicColor get onErrorContainer;
  DynamicColor get primaryFixed;
  DynamicColor get primaryFixedDim;
  DynamicColor get onPrimaryFixed;
  DynamicColor get onPrimaryFixedVariant;
  DynamicColor get secondaryFixed;
  DynamicColor get secondaryFixedDim;
  DynamicColor get onSecondaryFixed;
  DynamicColor get onSecondaryFixedVariant;
  DynamicColor get tertiaryFixed;
  DynamicColor get tertiaryFixedDim;
  DynamicColor get onTertiaryFixed;
  DynamicColor get onTertiaryFixedVariant;
  DynamicColor highestSurface(DynamicScheme scheme);
  Hct getHct(DynamicScheme scheme, DynamicColor color);
  double getTone(DynamicScheme scheme, DynamicColor color);
  TonalPalette getPrimaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel);
  TonalPalette getSecondaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel);
  TonalPalette getTertiaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel);
  TonalPalette getNeutralPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel);
  TonalPalette getNeutralVariantPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel);
  TonalPalette getErrorPalette(Variant variant, Hct sourceColorHct, bool isDark,
      Platform platform, double contrastLevel);
}
