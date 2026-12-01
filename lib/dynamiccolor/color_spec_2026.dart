import 'dart:math' as math;

import '../hct/hct.dart';
import '../palettes/tonal_palette.dart';
import '../scheme/scheme_cmf.dart';
import '../utils/math_utils.dart';
import 'color_spec.dart';
import 'color_spec_2025.dart';
import 'dynamic_color.dart';
import 'dynamic_scheme.dart';
import 'src/chroma.dart';
import 'tone_delta_pair.dart';
import 'variant.dart';

class ColorSpec2026 extends ColorSpec2025 {
  @override
  TonalPalette getPrimaryPalette(Variant variant, Hct sourceColorHct,
          bool isDark, Platform platform, double contrastLevel) =>
      variant == Variant.cmf
          ? TonalPalette.fromHueAndChroma(
              sourceColorHct.hue, sourceColorHct.chroma)
          : super.getPrimaryPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);

  @override
  TonalPalette getSecondaryPalette(Variant variant, Hct sourceColorHct,
          bool isDark, Platform platform, double contrastLevel) =>
      variant == Variant.cmf
          ? TonalPalette.fromHueAndChroma(
              sourceColorHct.hue, sourceColorHct.chroma * 0.5)
          : super.getSecondaryPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);

  @override
  TonalPalette getTertiaryPalette(Variant variant, Hct sourceColorHct,
          bool isDark, Platform platform, double contrastLevel) =>
      variant == Variant.cmf
          ? TonalPalette.fromHueAndChroma(
              sourceColorHct.hue, sourceColorHct.chroma * 0.75)
          : super.getTertiaryPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);

  @override
  TonalPalette getNeutralPalette(Variant variant, Hct sourceColorHct,
          bool isDark, Platform platform, double contrastLevel) =>
      variant == Variant.cmf
          ? TonalPalette.fromHueAndChroma(
              sourceColorHct.hue, sourceColorHct.chroma * 0.2)
          : super.getNeutralPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);

  @override
  TonalPalette getNeutralVariantPalette(Variant variant, Hct sourceColorHct,
          bool isDark, Platform platform, double contrastLevel) =>
      variant == Variant.cmf
          ? getNeutralPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel)
          : super.getNeutralVariantPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);

  @override
  TonalPalette getErrorPalette(Variant variant, Hct sourceColorHct, bool isDark,
          Platform platform, double contrastLevel) =>
      variant == Variant.cmf
          ? cmfErrorPalette(sourceColorHct, sourceColorHct)
          : super.getErrorPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);

  static TonalPalette cmfErrorPalette(Hct primarySeed, Hct tertiarySeed) =>
      TonalPalette.fromHueAndChroma(
          SchemeCmf.getErrorHue(primarySeed.hue, tertiarySeed.hue),
          math.max(primarySeed.chroma, 50.0));

  @override
  DynamicColor get surface => _surface;
  late final DynamicColor _surface = super.surface.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'surface',
        palette: (scheme) => scheme.neutralPalette,
        tone: (scheme) {
          if (scheme.variant == Variant.cmf) {
            return scheme.isDark ? 4.0 : 98.0;
          } else {
            return 0.0;
          }
        },
        isBackground: true,
      ));

  @override
  DynamicColor get surfaceDim => _surfaceDim;
  late final DynamicColor _surfaceDim = super.surfaceDim.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'surface_dim',
        palette: (scheme) => scheme.neutralPalette,
        tone: (scheme) {
          if (scheme.variant == Variant.cmf) {
            return scheme.isDark ? 4.0 : 87.0;
          } else {
            return 0.0;
          }
        },
        chromaMultiplier: (scheme) {
          if (scheme.variant == Variant.cmf) {
            return scheme.isDark ? 1.0 : 1.7;
          } else {
            return 0.0;
          }
        },
        isBackground: true,
      ));

  @override
  DynamicColor get surfaceBright => _surfaceBright;
  late final DynamicColor _surfaceBright =
      super.surfaceBright.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'surface_bright',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return scheme.isDark ? 18.0 : 98.0;
              } else {
                return 0.0;
              }
            },
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return scheme.isDark ? 1.7 : 1.0;
              } else {
                return 0.0;
              }
            },
            isBackground: true,
          ));

  @override
  DynamicColor get surfaceContainerLowest => _surfaceContainerLowest;
  late final DynamicColor _surfaceContainerLowest =
      super.surfaceContainerLowest.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'surface_container_lowest',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return scheme.isDark ? 0.0 : 100.0;
              } else {
                return 0.0;
              }
            },
            isBackground: true,
          ));

  @override
  DynamicColor get surfaceContainerLow => _surfaceContainerLow;
  late final DynamicColor _surfaceContainerLow =
      super.surfaceContainerLow.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'surface_container_low',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return scheme.isDark ? 6.0 : 96.0;
              } else {
                return 0.0;
              }
            },
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return 1.25;
              } else {
                return 0.0;
              }
            },
            isBackground: true,
          ));

  @override
  DynamicColor get surfaceContainer => _surfaceContainer;
  late final DynamicColor _surfaceContainer =
      super.surfaceContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'surface_container',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return scheme.isDark ? 9.0 : 94.0;
              } else {
                return 0.0;
              }
            },
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return 1.4;
              } else {
                return 0.0;
              }
            },
            isBackground: true,
          ));

  @override
  DynamicColor get surfaceContainerHigh => _surfaceContainerHigh;
  late final DynamicColor _surfaceContainerHigh =
      super.surfaceContainerHigh.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'surface_container_high',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return scheme.isDark ? 12.0 : 92.0;
              } else {
                return 0.0;
              }
            },
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return 1.5;
              } else {
                return 0.0;
              }
            },
            isBackground: true,
          ));

  @override
  DynamicColor get surfaceContainerHighest => _surfaceContainerHighest;
  late final DynamicColor _surfaceContainerHighest =
      super.surfaceContainerHighest.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'surface_container_highest',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return scheme.isDark ? 15.0 : 90.0;
              } else {
                return 0.0;
              }
            },
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return 1.7;
              } else {
                return 0.0;
              }
            },
            isBackground: true,
          ));

  @override
  DynamicColor get onSurface => _onSurface;
  late final DynamicColor _onSurface = super.onSurface.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'on_surface',
        palette: (scheme) => scheme.neutralPalette,
        chromaMultiplier: (scheme) {
          if (scheme.variant == Variant.cmf) {
            return 1.7;
          } else {
            return 0.0;
          }
        },
        background: highestSurface,
        contrastCurve: (scheme) =>
            scheme.isDark ? getContrastCurve(11) : getContrastCurve(9),
      ));

  @override
  DynamicColor get onSurfaceVariant => _onSurfaceVariant;
  late final DynamicColor _onSurfaceVariant =
      super.onSurfaceVariant.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_surface_variant',
            palette: (scheme) => scheme.neutralPalette,
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return 1.7;
              } else {
                return 0.0;
              }
            },
            background: highestSurface,
            contrastCurve: (scheme) =>
                scheme.isDark ? getContrastCurve(6) : getContrastCurve(4.5),
          ));

  @override
  DynamicColor get outline => _outline;
  late final DynamicColor _outline = super.outline.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'outline',
        palette: (scheme) => scheme.neutralPalette,
        chromaMultiplier: (scheme) {
          if (scheme.variant == Variant.cmf) {
            return 1.7;
          } else {
            return 0.0;
          }
        },
        background: highestSurface,
        contrastCurve: (scheme) => getContrastCurve(3),
      ));

  @override
  DynamicColor get outlineVariant => _outlineVariant;
  late final DynamicColor _outlineVariant =
      super.outlineVariant.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'outline_variant',
            palette: (scheme) => scheme.neutralPalette,
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return 1.7;
              } else {
                return 0.0;
              }
            },
            background: highestSurface,
            contrastCurve: (scheme) => getContrastCurve(1.5),
          ));

  @override
  DynamicColor get inverseSurface => _inverseSurface;
  late final DynamicColor _inverseSurface =
      super.inverseSurface.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'inverse_surface',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) => scheme.isDark ? 98.0 : 4.0,
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.cmf) {
                return 1.7;
              } else {
                return 0.0;
              }
            },
            isBackground: true,
          ));

  @override
  DynamicColor get inverseOnSurface => _inverseOnSurface;
  late final DynamicColor _inverseOnSurface =
      super.inverseOnSurface.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'inverse_on_surface',
            palette: (scheme) => scheme.neutralPalette,
            background: (scheme) => inverseSurface,
            contrastCurve: (scheme) => getContrastCurve(7),
          ));

  @override
  DynamicColor get primary => _primary;
  late final DynamicColor _primary = super.primary.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'primary',
        palette: (scheme) => scheme.primaryPalette,
        tone: (scheme) => scheme.sourceColorHct.chroma <= 12
            ? (scheme.isDark ? 80.0 : 40.0)
            : scheme.sourceColorHct.tone,
        isBackground: true,
        background: highestSurface,
        contrastCurve: (scheme) => getContrastCurve(4.5),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(
                primaryContainer, primary, 5, TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get primaryDim => _primaryDim;
  late final DynamicColor _primaryDim = super
      .primaryDim
      .extendSpecVersion(SpecVersion.spec2026, primary.renamed('primary_dim'));

  @override
  DynamicColor get onPrimary => _onPrimary;
  late final DynamicColor _onPrimary = super.onPrimary.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'on_primary',
        palette: (scheme) => scheme.primaryPalette,
        background: (scheme) => primary,
        contrastCurve: (scheme) => getContrastCurve(6),
      ));

  @override
  DynamicColor get primaryContainer => _primaryContainer;
  late final DynamicColor _primaryContainer =
      super.primaryContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'primary_container',
            palette: (scheme) => scheme.primaryPalette,
            tone: (scheme) {
              if (!scheme.isDark && scheme.sourceColorHct.chroma <= 12) {
                return 90.0;
              }
              return scheme.sourceColorHct.tone > 55
                  ? MathUtils.clampDouble(61, 90, scheme.sourceColorHct.tone)
                  : MathUtils.clampDouble(30, 49, scheme.sourceColorHct.tone);
            },
            isBackground: true,
            background: highestSurface,
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get onPrimaryContainer => _onPrimaryContainer;
  late final DynamicColor _onPrimaryContainer =
      super.onPrimaryContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_primary_container',
            palette: (scheme) => scheme.primaryPalette,
            background: (scheme) => primaryContainer,
            contrastCurve: (scheme) => getContrastCurve(6),
          ));

  @override
  DynamicColor get primaryFixed => _primaryFixed;
  late final DynamicColor _primaryFixed = super.primaryFixed.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'primary_fixed',
        palette: (scheme) => scheme.primaryPalette,
        tone: (scheme) {
          final DynamicScheme tempS =
              DynamicScheme.from(scheme, isDark: false, contrastLevel: 0.0);
          return primaryContainer.getTone(tempS);
        },
        isBackground: true,
        background: highestSurface,
        contrastCurve: (scheme) =>
            scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
      ));

  @override
  DynamicColor get primaryFixedDim => _primaryFixedDim;
  late final DynamicColor _primaryFixedDim =
      super.primaryFixedDim.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'primary_fixed_dim',
            palette: (scheme) => scheme.primaryPalette,
            tone: (scheme) => primaryFixed.getTone(scheme),
            isBackground: true,
            background: highestSurface,
            toneDeltaPair: (scheme) => ToneDeltaPair(
                primaryFixedDim, primaryFixed, 5, TonePolarity.darker,
                constraint: DeltaConstraint.exact),
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get onPrimaryFixed => _onPrimaryFixed;
  late final DynamicColor _onPrimaryFixed =
      super.onPrimaryFixed.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_primary_fixed',
            palette: (scheme) => scheme.primaryPalette,
            background: (scheme) => primaryFixed.getTone(scheme) > 57
                ? primaryFixedDim
                : primaryFixed,
            contrastCurve: (scheme) => getContrastCurve(7),
          ));

  @override
  DynamicColor get onPrimaryFixedVariant => _onPrimaryFixedVariant;
  late final DynamicColor _onPrimaryFixedVariant =
      super.onPrimaryFixedVariant.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_primary_fixed_variant',
            palette: (scheme) => scheme.primaryPalette,
            background: (scheme) => primaryFixed.getTone(scheme) > 57
                ? primaryFixedDim
                : primaryFixed,
            contrastCurve: (scheme) => getContrastCurve(4.5),
          ));

  @override
  DynamicColor get secondary => _secondary;
  late final DynamicColor _secondary = super.secondary.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'secondary',
        palette: (scheme) => scheme.secondaryPalette,
        tone: (scheme) => scheme.isDark
            ? tMinC(scheme.secondaryPalette)
            : tMaxC(scheme.secondaryPalette),
        isBackground: true,
        background: highestSurface,
        contrastCurve: (scheme) => getContrastCurve(4.5),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(
                secondaryContainer, secondary, 5, TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get secondaryDim => _secondaryDim;
  late final DynamicColor _secondaryDim = super.secondaryDim.extendSpecVersion(
      SpecVersion.spec2026, secondary.renamed('secondary_dim'));

  @override
  DynamicColor get onSecondary => _onSecondary;
  late final DynamicColor _onSecondary = super.onSecondary.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'on_secondary',
        palette: (scheme) => scheme.secondaryPalette,
        background: (scheme) => secondary,
        contrastCurve: (scheme) => getContrastCurve(6),
      ));

  @override
  DynamicColor get secondaryContainer => _secondaryContainer;
  late final DynamicColor _secondaryContainer =
      super.secondaryContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'secondary_container',
            palette: (scheme) => scheme.secondaryPalette,
            tone: (scheme) => scheme.isDark
                ? tMinC(scheme.secondaryPalette, 20, 49)
                : tMaxC(scheme.secondaryPalette, 61, 90),
            isBackground: true,
            background: highestSurface,
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get onSecondaryContainer => _onSecondaryContainer;
  late final DynamicColor _onSecondaryContainer =
      super.onSecondaryContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_secondary_container',
            palette: (scheme) => scheme.secondaryPalette,
            background: (scheme) => secondaryContainer,
            contrastCurve: (scheme) => getContrastCurve(6),
          ));

  @override
  DynamicColor get secondaryFixed => _secondaryFixed;
  late final DynamicColor _secondaryFixed =
      super.secondaryFixed.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'secondary_fixed',
            palette: (scheme) => scheme.secondaryPalette,
            tone: (scheme) {
              final DynamicScheme tempS =
                  DynamicScheme.from(scheme, isDark: false, contrastLevel: 0.0);
              return secondaryContainer.getTone(tempS);
            },
            isBackground: true,
            background: highestSurface,
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get secondaryFixedDim => _secondaryFixedDim;
  late final DynamicColor _secondaryFixedDim =
      super.secondaryFixedDim.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'secondary_fixed_dim',
            palette: (scheme) => scheme.secondaryPalette,
            tone: (scheme) => secondaryFixed.getTone(scheme),
            isBackground: true,
            background: highestSurface,
            toneDeltaPair: (scheme) => ToneDeltaPair(
                secondaryFixedDim, secondaryFixed, 5, TonePolarity.darker,
                constraint: DeltaConstraint.exact),
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get onSecondaryFixed => _onSecondaryFixed;
  late final DynamicColor _onSecondaryFixed =
      super.onSecondaryFixed.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_secondary_fixed',
            palette: (scheme) => scheme.secondaryPalette,
            background: (scheme) => secondaryFixed.getTone(scheme) > 57
                ? secondaryFixedDim
                : secondaryFixed,
            contrastCurve: (scheme) => getContrastCurve(7),
          ));

  @override
  DynamicColor get onSecondaryFixedVariant => _onSecondaryFixedVariant;
  late final DynamicColor _onSecondaryFixedVariant =
      super.onSecondaryFixedVariant.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_secondary_fixed_variant',
            palette: (scheme) => scheme.secondaryPalette,
            background: (scheme) => secondaryFixed.getTone(scheme) > 57
                ? secondaryFixedDim
                : secondaryFixed,
            contrastCurve: (scheme) => getContrastCurve(4.5),
          ));

  @override
  DynamicColor get tertiary => _tertiary;
  late final DynamicColor _tertiary = super.tertiary.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'tertiary',
        palette: (scheme) => scheme.tertiaryPalette,
        tone: (scheme) => scheme.sourceColorHctList.length > 1
            ? scheme.sourceColorHctList[1].tone
            : scheme.sourceColorHct.tone,
        isBackground: true,
        background: highestSurface,
        contrastCurve: (scheme) => getContrastCurve(4.5),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(
                tertiaryContainer, tertiary, 5, TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get tertiaryDim => _tertiaryDim;
  late final DynamicColor _tertiaryDim = super.tertiaryDim.extendSpecVersion(
      SpecVersion.spec2026, tertiary.renamed('tertiary_dim'));

  @override
  DynamicColor get onTertiary => _onTertiary;
  late final DynamicColor _onTertiary = super.onTertiary.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'on_tertiary',
        palette: (scheme) => scheme.tertiaryPalette,
        background: (scheme) => tertiary,
        contrastCurve: (scheme) => getContrastCurve(6),
      ));

  @override
  DynamicColor get tertiaryContainer => _tertiaryContainer;
  late final DynamicColor _tertiaryContainer =
      super.tertiaryContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'tertiary_container',
            palette: (scheme) => scheme.tertiaryPalette,
            tone: (scheme) {
              final Hct secondarySourceColorHct =
                  scheme.sourceColorHctList.length > 1
                      ? scheme.sourceColorHctList[1]
                      : scheme.sourceColorHct;
              return secondarySourceColorHct.tone > 55
                  ? MathUtils.clampDouble(61, 90, secondarySourceColorHct.tone)
                  : MathUtils.clampDouble(20, 49, secondarySourceColorHct.tone);
            },
            isBackground: true,
            background: highestSurface,
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get onTertiaryContainer => _onTertiaryContainer;
  late final DynamicColor _onTertiaryContainer =
      super.onTertiaryContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_tertiary_container',
            palette: (scheme) => scheme.tertiaryPalette,
            background: (scheme) => tertiaryContainer,
            contrastCurve: (scheme) => getContrastCurve(6),
          ));

  @override
  DynamicColor get tertiaryFixed => _tertiaryFixed;
  late final DynamicColor _tertiaryFixed =
      super.tertiaryFixed.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'tertiary_fixed',
            palette: (scheme) => scheme.tertiaryPalette,
            tone: (scheme) {
              final DynamicScheme tempS =
                  DynamicScheme.from(scheme, isDark: false, contrastLevel: 0.0);
              return tertiaryContainer.getTone(tempS);
            },
            isBackground: true,
            background: highestSurface,
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get tertiaryFixedDim => _tertiaryFixedDim;
  late final DynamicColor _tertiaryFixedDim =
      super.tertiaryFixedDim.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'tertiary_fixed_dim',
            palette: (scheme) => scheme.tertiaryPalette,
            tone: (scheme) => tertiaryFixed.getTone(scheme),
            isBackground: true,
            background: highestSurface,
            toneDeltaPair: (scheme) => ToneDeltaPair(
                tertiaryFixedDim, tertiaryFixed, 5, TonePolarity.darker,
                constraint: DeltaConstraint.exact),
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get onTertiaryFixed => _onTertiaryFixed;
  late final DynamicColor _onTertiaryFixed =
      super.onTertiaryFixed.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_tertiary_fixed',
            palette: (scheme) => scheme.tertiaryPalette,
            background: (scheme) => tertiaryFixed.getTone(scheme) > 57
                ? tertiaryFixedDim
                : tertiaryFixed,
            contrastCurve: (scheme) => getContrastCurve(7),
          ));

  @override
  DynamicColor get onTertiaryFixedVariant => _onTertiaryFixedVariant;
  late final DynamicColor _onTertiaryFixedVariant =
      super.onTertiaryFixedVariant.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_tertiary_fixed_variant',
            palette: (scheme) => scheme.tertiaryPalette,
            background: (scheme) => tertiaryFixed.getTone(scheme) > 57
                ? tertiaryFixedDim
                : tertiaryFixed,
            contrastCurve: (scheme) => getContrastCurve(4.5),
          ));

  @override
  DynamicColor get error => _error;
  late final DynamicColor _error = super.error.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'error',
        palette: (scheme) => scheme.errorPalette,
        tone: (scheme) => tMaxC(scheme.errorPalette),
        isBackground: true,
        background: highestSurface,
        contrastCurve: (scheme) => getContrastCurve(4.5),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(
                errorContainer, error, 5, TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get errorDim => _errorDim;
  late final DynamicColor _errorDim = super
      .errorDim
      .extendSpecVersion(SpecVersion.spec2026, error.renamed('error_dim'));

  @override
  DynamicColor get onError => _onError;
  late final DynamicColor _onError = super.onError.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: 'on_error',
        palette: (scheme) => scheme.errorPalette,
        background: (scheme) => error,
        contrastCurve: (scheme) => getContrastCurve(6),
      ));

  @override
  DynamicColor get errorContainer => _errorContainer;
  late final DynamicColor _errorContainer =
      super.errorContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'error_container',
            palette: (scheme) => scheme.errorPalette,
            tone: (scheme) => scheme.isDark
                ? tMinC(scheme.errorPalette)
                : tMaxC(scheme.errorPalette),
            isBackground: true,
            background: highestSurface,
            contrastCurve: (scheme) =>
                scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null,
          ));

  @override
  DynamicColor get onErrorContainer => _onErrorContainer;
  late final DynamicColor _onErrorContainer =
      super.onErrorContainer.extendSpecVersion(
          SpecVersion.spec2026,
          DynamicColor(
            name: 'on_error_container',
            palette: (scheme) => scheme.errorPalette,
            background: (scheme) => errorContainer,
            contrastCurve: (scheme) => getContrastCurve(6),
          ));
}
