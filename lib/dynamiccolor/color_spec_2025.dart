import 'dart:math' show min, max;

import '../contrast/contrast.dart';
import '../hct/hct.dart';
import '../palettes/tonal_palette.dart';
import '../utils/math_utils.dart';
import 'color_spec.dart';
import 'color_spec_2021.dart';
import 'contrast_curve.dart';
import 'dynamic_color.dart';
import 'dynamic_scheme.dart';
import 'src/chroma.dart';
import 'src/dual_background.dart';
import 'tone_delta_pair.dart';
import 'variant.dart';

class ColorSpec2025 extends ColorSpec2021 {
  @override
  DynamicColor get background => _background;
  late final DynamicColor _background = super
      .background
      .extendSpecVersion(SpecVersion.spec2025, surface.renamed('background'));

  @override
  DynamicColor get onBackground => _onBackground;
  late final DynamicColor _onBackground = super.onBackground.extendSpecVersion(
      SpecVersion.spec2025,
      onSurface.renamed('on_background',
          tone: (scheme) => scheme.platform == Platform.watch
              ? 100
              : onSurface.getTone(scheme)));

  @override
  DynamicColor get surface => _surface;
  late final DynamicColor _surface = super.surface.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'surface',
        palette: (scheme) => scheme.neutralPalette,
        tone: (scheme) {
          if (scheme.platform == Platform.phone) {
            if (scheme.isDark) {
              return 4.0;
            } else {
              if (Hct.isYellow(scheme.neutralPalette.hue)) {
                return 99.0;
              } else if (scheme.variant == Variant.vibrant) {
                return 97.0;
              } else {
                return 98.0;
              }
            }
          } else {
            return 0.0;
          }
        },
        isBackground: true,
      ));

  @override
  DynamicColor get surfaceDim => _surfaceDim;
  late final DynamicColor _surfaceDim = super.surfaceDim.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'surface_dim',
        palette: (scheme) => scheme.neutralPalette,
        tone: (scheme) {
          if (scheme.isDark || scheme.platform == Platform.watch) {
            return 4.0;
          } else {
            if (Hct.isYellow(scheme.neutralPalette.hue)) {
              return 90.0;
            } else if (scheme.variant == Variant.vibrant) {
              return 85.0;
            } else {
              return 87.0;
            }
          }
        },
        isBackground: true,
        chromaMultiplier: (scheme) {
          if (!scheme.isDark && scheme.platform == Platform.phone) {
            if (scheme.variant == Variant.neutral) {
              return 2.5;
            } else if (scheme.variant == Variant.tonalSpot) {
              return 1.7;
            } else if (scheme.variant == Variant.expressive) {
              return Hct.isYellow(scheme.neutralPalette.hue) ? 2.7 : 1.75;
            } else if (scheme.variant == Variant.vibrant) {
              return 1.36;
            }
          }
          return 1.0;
        },
      ));

  @override
  DynamicColor get surfaceBright => _surfaceBright;
  late final DynamicColor _surfaceBright =
      super.surfaceBright.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'surface_bright',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.isDark || scheme.platform == Platform.watch) {
                return 18.0;
              } else {
                if (Hct.isYellow(scheme.neutralPalette.hue)) {
                  return 99.0;
                } else if (scheme.variant == Variant.vibrant) {
                  return 97.0;
                } else {
                  return 98.0;
                }
              }
            },
            isBackground: true,
            chromaMultiplier: (scheme) {
              if (scheme.isDark || scheme.platform == Platform.watch) {
                if (scheme.variant == Variant.neutral) {
                  return 2.5;
                } else if (scheme.variant == Variant.tonalSpot) {
                  return 1.7;
                } else if (scheme.variant == Variant.expressive) {
                  return Hct.isYellow(scheme.neutralPalette.hue) ? 2.7 : 1.75;
                } else if (scheme.variant == Variant.vibrant) {
                  return 1.36;
                }
              }
              return 1.0;
            },
          ));

  @override
  DynamicColor get surfaceContainerLowest => _surfaceContainerLowest;
  late final DynamicColor _surfaceContainerLowest =
      super.surfaceContainerLowest.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'surface_container_lowest',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) =>
                (scheme.isDark || scheme.platform == Platform.watch)
                    ? 0.0
                    : 100.0,
            isBackground: true,
          ));

  @override
  DynamicColor get surfaceContainerLow => _surfaceContainerLow;
  late final DynamicColor _surfaceContainerLow =
      super.surfaceContainerLow.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'surface_container_low',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.isDark) {
                  return 6.0;
                } else {
                  if (Hct.isYellow(scheme.neutralPalette.hue)) {
                    return 98.0;
                  } else if (scheme.variant == Variant.vibrant) {
                    return 95.0;
                  } else {
                    return 96.0;
                  }
                }
              } else {
                return 15.0;
              }
            },
            isBackground: true,
            chromaMultiplier: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.variant == Variant.neutral) {
                  return 1.3;
                } else if (scheme.variant == Variant.tonalSpot) {
                  return 1.25;
                } else if (scheme.variant == Variant.expressive) {
                  return Hct.isYellow(scheme.neutralPalette.hue) ? 1.3 : 1.15;
                } else if (scheme.variant == Variant.vibrant) {
                  return 1.08;
                }
              }
              return 1.0;
            },
          ));

  @override
  DynamicColor get surfaceContainer => _surfaceContainer;
  late final DynamicColor _surfaceContainer =
      super.surfaceContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'surface_container',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.isDark) {
                  return 9.0;
                } else {
                  if (Hct.isYellow(scheme.neutralPalette.hue)) {
                    return 96.0;
                  } else if (scheme.variant == Variant.vibrant) {
                    return 92.0;
                  } else {
                    return 94.0;
                  }
                }
              } else {
                return 20.0;
              }
            },
            isBackground: true,
            chromaMultiplier: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.variant == Variant.neutral) {
                  return 1.6;
                } else if (scheme.variant == Variant.tonalSpot) {
                  return 1.4;
                } else if (scheme.variant == Variant.expressive) {
                  return Hct.isYellow(scheme.neutralPalette.hue) ? 1.6 : 1.3;
                } else if (scheme.variant == Variant.vibrant) {
                  return 1.15;
                }
              }
              return 1.0;
            },
          ));

  @override
  DynamicColor get surfaceContainerHigh => _surfaceContainerHigh;
  late final DynamicColor _surfaceContainerHigh =
      super.surfaceContainerHigh.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'surface_container_high',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.isDark) {
                  return 12.0;
                } else {
                  if (Hct.isYellow(scheme.neutralPalette.hue)) {
                    return 94.0;
                  } else if (scheme.variant == Variant.vibrant) {
                    return 90.0;
                  } else {
                    return 92.0;
                  }
                }
              } else {
                return 25.0;
              }
            },
            isBackground: true,
            chromaMultiplier: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.variant == Variant.neutral) {
                  return 1.9;
                } else if (scheme.variant == Variant.tonalSpot) {
                  return 1.5;
                } else if (scheme.variant == Variant.expressive) {
                  return Hct.isYellow(scheme.neutralPalette.hue) ? 1.95 : 1.45;
                } else if (scheme.variant == Variant.vibrant) {
                  return 1.22;
                }
              }
              return 1.0;
            },
          ));

  @override
  DynamicColor get surfaceContainerHighest => _surfaceContainerHighest;
  late final DynamicColor _surfaceContainerHighest =
      super.surfaceContainerHighest.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'surface_container_highest',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) {
              if (scheme.isDark || scheme.platform == Platform.watch) {
                return 15.0;
              } else {
                if (Hct.isYellow(scheme.neutralPalette.hue)) {
                  return 92.0;
                } else if (scheme.variant == Variant.vibrant) {
                  return 88.0;
                } else {
                  return 90.0;
                }
              }
            },
            isBackground: true,
            chromaMultiplier: (scheme) {
              if (scheme.variant == Variant.neutral) {
                return 2.2;
              } else if (scheme.variant == Variant.tonalSpot) {
                return 1.7;
              } else if (scheme.variant == Variant.expressive) {
                return Hct.isYellow(scheme.neutralPalette.hue) ? 2.3 : 1.6;
              } else if (scheme.variant == Variant.vibrant) {
                return 1.29;
              }
              return 1.0;
            },
          ));

  DynamicColor _onSurfaceBackground(DynamicScheme scheme) {
    if (scheme.platform == Platform.watch) return surfaceContainerHigh;
    return scheme.isDark ? surfaceBright : surfaceDim;
  }

  @override
  DynamicColor get onSurface => _onSurface;
  late final DynamicColor _onSurface = super.onSurface.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'on_surface',
        palette: (scheme) => scheme.neutralPalette,
        tone: (scheme) {
          if (scheme.platform == Platform.phone &&
              scheme.variant == Variant.vibrant) {
            return tMaxC(scheme.neutralPalette, 0, 100, 1.1);
          } else {
            return _onSurfaceBackground(scheme).getTone(scheme);
          }
        },
        chromaMultiplier: (scheme) {
          if (scheme.platform == Platform.phone) {
            if (scheme.variant == Variant.neutral) {
              return 2.2;
            } else if (scheme.variant == Variant.tonalSpot) {
              return 1.7;
            } else if (scheme.variant == Variant.expressive) {
              return Hct.isYellow(scheme.neutralPalette.hue)
                  ? (scheme.isDark ? 3.0 : 2.3)
                  : 1.6;
            }
          }
          return 1.0;
        },
        background: _onSurfaceBackground,
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? (scheme.isDark ? getContrastCurve(11) : getContrastCurve(9))
            : const ContrastCurve(4.5, 9.0, 11.0, 21.0),
      ));

  @override
  DynamicColor get surfaceVariant => _surfaceVariant;
  late final DynamicColor _surfaceVariant = super
      .surfaceVariant
      .extendSpecVersion(SpecVersion.spec2025,
          surfaceContainerHighest.renamed('surface_variant'));

  @override
  DynamicColor get onSurfaceVariant => _onSurfaceVariant;
  late final DynamicColor _onSurfaceVariant =
      super.onSurfaceVariant.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_surface_variant',
            palette: (scheme) => scheme.platform == Platform.watch
                ? scheme.neutralVariantPalette
                : scheme.neutralPalette,
            chromaMultiplier: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.variant == Variant.neutral) {
                  return 2.2;
                } else if (scheme.variant == Variant.tonalSpot) {
                  return 1.7;
                } else if (scheme.variant == Variant.expressive) {
                  return Hct.isYellow(scheme.neutralPalette.hue)
                      ? (scheme.isDark ? 3.0 : 2.3)
                      : 1.6;
                }
              }
              return 1.0;
            },
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? (scheme.isDark ? getContrastCurve(6) : getContrastCurve(4.5))
                : const ContrastCurve(3.0, 7.0, 7.0, 11.0),
          ));

  @override
  DynamicColor get inverseSurface => _inverseSurface;
  late final DynamicColor _inverseSurface =
      super.inverseSurface.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'inverse_surface',
            palette: (scheme) => scheme.neutralPalette,
            tone: (scheme) =>
                (scheme.isDark || scheme.platform == Platform.watch)
                    ? 98.0
                    : 4.0,
            isBackground: true,
          ));

  @override
  DynamicColor get inverseOnSurface => _inverseOnSurface;
  late final DynamicColor _inverseOnSurface =
      super.inverseOnSurface.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'inverse_on_surface',
            palette: (scheme) => scheme.neutralPalette,
            background: (scheme) => inverseSurface,
            contrastCurve: (scheme) => getContrastCurve(7),
          ));

  @override
  DynamicColor get outline => _outline;
  late final DynamicColor _outline = super.outline.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'outline',
        palette: (scheme) => scheme.platform == Platform.watch
            ? scheme.neutralVariantPalette
            : scheme.neutralPalette,
        chromaMultiplier: (scheme) {
          if (scheme.platform == Platform.phone) {
            if (scheme.variant == Variant.neutral) {
              return 2.2;
            } else if (scheme.variant == Variant.tonalSpot) {
              return 1.7;
            } else if (scheme.variant == Variant.expressive) {
              return Hct.isYellow(scheme.neutralPalette.hue)
                  ? (scheme.isDark ? 3.0 : 2.3)
                  : 1.6;
            }
          }
          return 1.0;
        },
        background: (scheme) {
          if (scheme.platform == Platform.phone) {
            return scheme.isDark ? surfaceBright : surfaceDim;
          } else {
            return surfaceContainerHigh;
          }
        },
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(3)
            : const ContrastCurve(1.5, 4.5, 4.5, 7.0),
      ));

  @override
  DynamicColor get outlineVariant => _outlineVariant;
  late final DynamicColor _outlineVariant =
      super.outlineVariant.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'outline_variant',
            palette: (scheme) => scheme.platform == Platform.watch
                ? scheme.neutralVariantPalette
                : scheme.neutralPalette,
            chromaMultiplier: (scheme) {
              if (scheme.platform == Platform.phone) {
                if (scheme.variant == Variant.neutral) {
                  return 2.2;
                } else if (scheme.variant == Variant.tonalSpot) {
                  return 1.7;
                } else if (scheme.variant == Variant.expressive) {
                  return Hct.isYellow(scheme.neutralPalette.hue)
                      ? (scheme.isDark ? 3.0 : 2.3)
                      : 1.6;
                }
              }
              return 1.0;
            },
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? getContrastCurve(1.5)
                : const ContrastCurve(1.0, 3.0, 3.0, 4.5),
          ));

  @override
  DynamicColor get surfaceTint => _surfaceTint;
  late final DynamicColor _surfaceTint = super
      .surfaceTint
      .extendSpecVersion(SpecVersion.spec2025, primary.renamed('surface_tint'));

  @override
  DynamicColor get primary => _primary;
  late final DynamicColor _primary = super.primary.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'primary',
        palette: (scheme) => scheme.primaryPalette,
        tone: (scheme) {
          if (scheme.platform == Platform.watch) {
            return scheme.variant == Variant.neutral
                ? 90.0
                : _mainTone(scheme.primaryPalette,
                    scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
          } else if (scheme.variant == Variant.neutral) {
            return scheme.isDark ? 80.0 : 40.0;
          } else if (scheme.variant == Variant.tonalSpot) {
            return scheme.isDark ? 80.0 : tMaxC(scheme.primaryPalette);
          } else if (scheme.variant == Variant.expressive) {
            return tMaxC(
                scheme.primaryPalette,
                0,
                scheme.isDark
                    ? (Hct.isCyan(scheme.primaryPalette.hue) ? 88 : 98)
                    : (Hct.isYellow(scheme.primaryPalette.hue) ? 25 : 98));
          } else {
            return tMaxC(scheme.primaryPalette, 0,
                Hct.isCyan(scheme.primaryPalette.hue) ? 88 : 98);
          }
        },
        isBackground: true,
        background: (scheme) {
          if (scheme.platform == Platform.phone) {
            return scheme.isDark ? surfaceBright : surfaceDim;
          } else {
            return surfaceContainerHigh;
          }
        },
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(4.5)
            : getContrastCurve(7),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(
                primaryContainer, primary, 5.0, TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get primaryDim => _primaryDim;
  late final DynamicColor _primaryDim = DynamicColor(
    minSpecVersion: SpecVersion.spec2025,
    maxSpecVersion: SpecVersion.spec2025,
    name: 'primary_dim',
    palette: (scheme) => scheme.primaryPalette,
    tone: (scheme) {
      if (scheme.platform == Platform.watch) {
        return scheme.variant == Variant.neutral
            ? 85.0
            : _dimTone(scheme.primaryPalette,
                scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
      } else if (scheme.variant == Variant.neutral) {
        return 85.0;
      } else if (scheme.variant == Variant.tonalSpot) {
        return tMaxC(scheme.primaryPalette, 0, 90);
      } else {
        return tMaxC(scheme.primaryPalette);
      }
    },
    isBackground: true,
    background: (scheme) => surfaceContainerHigh,
    contrastCurve: (scheme) => scheme.platform == Platform.watch
        ? const ContrastCurve(4.5, 4.5, 4.5, 4.5)
        : getContrastCurve(4.5),
    toneDeltaPair: (scheme) => scheme.platform == Platform.watch
        ? null
        : ToneDeltaPair(primaryDim, primary, 5.0, TonePolarity.darker,
            constraint: DeltaConstraint.farther),
  );

  @override
  DynamicColor get onPrimary => _onPrimary;
  late final DynamicColor _onPrimary = super.onPrimary.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'on_primary',
        palette: (scheme) => scheme.primaryPalette,
        background: (scheme) =>
            scheme.platform == Platform.phone ? primary : primaryDim,
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(6)
            : getContrastCurve(7),
      ));

  @override
  DynamicColor get primaryContainer => _primaryContainer;
  late final DynamicColor _primaryContainer =
      super.primaryContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'primary_container',
            palette: (scheme) => scheme.primaryPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return 30.0;
              } else if (scheme.variant == Variant.neutral) {
                return scheme.isDark ? 30.0 : 90.0;
              } else if (scheme.variant == Variant.tonalSpot) {
                return scheme.isDark
                    ? tMinC(scheme.primaryPalette, 35, 93)
                    : tMaxC(scheme.primaryPalette, 0, 90);
              } else if (scheme.variant == Variant.expressive) {
                return scheme.isDark
                    ? tMinC(scheme.primaryPalette, 30, 93)
                    : tMaxC(scheme.primaryPalette, 78,
                        Hct.isCyan(scheme.primaryPalette.hue) ? 88 : 90);
              } else {
                return scheme.isDark
                    ? tMinC(scheme.primaryPalette, 66, 93)
                    : tMaxC(scheme.primaryPalette, 66,
                        Hct.isCyan(scheme.primaryPalette.hue) ? 88 : 93);
              }
            },
            isBackground: true,
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            toneDeltaPair: (scheme) => scheme.platform == Platform.watch
                ? ToneDeltaPair(
                    primaryContainer, primaryDim, 10.0, TonePolarity.darker,
                    constraint: DeltaConstraint.farther)
                : null,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? (scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null)
                : const ContrastCurve(1.0, 1.0, 3.0, 4.5),
          ));

  @override
  DynamicColor get onPrimaryContainer => _onPrimaryContainer;
  late final DynamicColor _onPrimaryContainer =
      super.onPrimaryContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_primary_container',
            palette: (scheme) => scheme.primaryPalette,
            background: (scheme) => primaryContainer,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? getContrastCurve(6)
                : const ContrastCurve(3.0, 7.0, 7.0, 11.0),
          ));

  @override
  DynamicColor get inversePrimary => _inversePrimary;
  late final DynamicColor _inversePrimary =
      super.inversePrimary.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'inverse_primary',
            palette: (scheme) => scheme.primaryPalette,
            tone: (scheme) => tMaxC(scheme.primaryPalette),
            background: (scheme) => inverseSurface,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? getContrastCurve(6)
                : getContrastCurve(7),
          ));

  @override
  DynamicColor get secondary => _secondary;
  late final DynamicColor _secondary = super.secondary.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'secondary',
        palette: (scheme) => scheme.secondaryPalette,
        tone: (scheme) {
          if (scheme.platform == Platform.watch) {
            return scheme.variant == Variant.neutral
                ? 90.0
                : _mainTone(scheme.secondaryPalette, 90.0);
          } else if (scheme.variant == Variant.neutral) {
            return scheme.isDark
                ? tMinC(scheme.secondaryPalette, 0, 98)
                : tMaxC(scheme.secondaryPalette);
          } else if (scheme.variant == Variant.vibrant) {
            return tMaxC(scheme.secondaryPalette, 0, scheme.isDark ? 90 : 98);
          } else {
            return scheme.isDark ? 80.0 : tMaxC(scheme.secondaryPalette);
          }
        },
        isBackground: true,
        background: (scheme) {
          if (scheme.platform == Platform.phone) {
            return scheme.isDark ? surfaceBright : surfaceDim;
          } else {
            return surfaceContainerHigh;
          }
        },
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(4.5)
            : getContrastCurve(7),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(secondaryContainer, secondary, 5.0,
                TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get secondaryDim => _secondaryDim;
  late final DynamicColor _secondaryDim = DynamicColor(
    minSpecVersion: SpecVersion.spec2025,
    maxSpecVersion: SpecVersion.spec2025,
    name: 'secondary_dim',
    palette: (scheme) => scheme.secondaryPalette,
    tone: (scheme) {
      if (scheme.platform == Platform.watch) {
        return scheme.variant == Variant.neutral
            ? 85.0
            : _dimTone(scheme.secondaryPalette, 90.0);
      } else if (scheme.variant == Variant.neutral) {
        return 85.0;
      } else {
        return tMaxC(scheme.secondaryPalette, 0, 90);
      }
    },
    isBackground: true,
    background: (scheme) => surfaceContainerHigh,
    contrastCurve: (scheme) => scheme.platform == Platform.watch
        ? const ContrastCurve(4.5, 4.5, 4.5, 4.5)
        : getContrastCurve(4.5),
    toneDeltaPair: (scheme) => scheme.platform == Platform.watch
        ? null
        : ToneDeltaPair(secondaryDim, secondary, 5.0, TonePolarity.darker,
            constraint: DeltaConstraint.farther),
  );

  @override
  DynamicColor get onSecondary => _onSecondary;
  late final DynamicColor _onSecondary = super.onSecondary.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'on_secondary',
        palette: (scheme) => scheme.secondaryPalette,
        background: (scheme) =>
            scheme.platform == Platform.phone ? secondary : secondaryDim,
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(6)
            : getContrastCurve(7),
      ));

  @override
  DynamicColor get secondaryContainer => _secondaryContainer;
  late final DynamicColor _secondaryContainer =
      super.secondaryContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'secondary_container',
            palette: (scheme) => scheme.secondaryPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return 30.0;
              } else if (scheme.variant == Variant.vibrant) {
                return scheme.isDark
                    ? tMinC(scheme.secondaryPalette, 30, 40)
                    : tMaxC(scheme.secondaryPalette, 84, 90);
              } else if (scheme.variant == Variant.expressive) {
                return scheme.isDark
                    ? 15.0
                    : tMaxC(scheme.secondaryPalette, 90, 95);
              } else {
                return scheme.isDark ? 25.0 : 90.0;
              }
            },
            isBackground: true,
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            toneDeltaPair: (scheme) => scheme.platform == Platform.watch
                ? ToneDeltaPair(
                    secondaryContainer, secondaryDim, 10.0, TonePolarity.darker,
                    constraint: DeltaConstraint.farther)
                : null,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? (scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null)
                : const ContrastCurve(1.0, 1.0, 3.0, 4.5),
          ));

  @override
  DynamicColor get onSecondaryContainer => _onSecondaryContainer;
  late final DynamicColor _onSecondaryContainer =
      super.onSecondaryContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_secondary_container',
            palette: (scheme) => scheme.secondaryPalette,
            background: (scheme) => secondaryContainer,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? getContrastCurve(6)
                : const ContrastCurve(3.0, 7.0, 7.0, 11.0),
          ));

  @override
  DynamicColor get tertiary => _tertiary;
  late final DynamicColor _tertiary = super.tertiary.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'tertiary',
        palette: (scheme) => scheme.tertiaryPalette,
        tone: (scheme) {
          if (scheme.platform == Platform.watch) {
            return _mainTone(scheme.tertiaryPalette,
                scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
          } else if (scheme.variant == Variant.expressive ||
              scheme.variant == Variant.vibrant) {
            return tMaxC(
                scheme.tertiaryPalette,
                0,
                Hct.isCyan(scheme.tertiaryPalette.hue)
                    ? 88
                    : (scheme.isDark ? 98 : 100));
          } else {
            return scheme.isDark
                ? tMaxC(scheme.tertiaryPalette, 0, 98)
                : tMaxC(scheme.tertiaryPalette);
          }
        },
        isBackground: true,
        background: (scheme) {
          if (scheme.platform == Platform.phone) {
            return scheme.isDark ? surfaceBright : surfaceDim;
          } else {
            return surfaceContainerHigh;
          }
        },
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(4.5)
            : getContrastCurve(7),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(
                tertiaryContainer, tertiary, 5.0, TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get tertiaryDim => _tertiaryDim;
  late final DynamicColor _tertiaryDim = DynamicColor(
    minSpecVersion: SpecVersion.spec2025,
    maxSpecVersion: SpecVersion.spec2025,
    name: 'tertiary_dim',
    palette: (scheme) => scheme.tertiaryPalette,
    tone: (scheme) {
      if (scheme.platform == Platform.watch) {
        return _dimTone(scheme.tertiaryPalette,
            scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
      } else if (scheme.variant == Variant.tonalSpot) {
        return tMaxC(scheme.tertiaryPalette, 0, 90);
      } else {
        return tMaxC(scheme.tertiaryPalette);
      }
    },
    isBackground: true,
    background: (scheme) => surfaceContainerHigh,
    contrastCurve: (scheme) => scheme.platform == Platform.watch
        ? const ContrastCurve(4.5, 4.5, 4.5, 4.5)
        : getContrastCurve(4.5),
    toneDeltaPair: (scheme) => scheme.platform == Platform.watch
        ? null
        : ToneDeltaPair(tertiaryDim, tertiary, 5.0, TonePolarity.darker,
            constraint: DeltaConstraint.farther),
  );

  @override
  DynamicColor get onTertiary => _onTertiary;
  late final DynamicColor _onTertiary = super.onTertiary.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'on_tertiary',
        palette: (scheme) => scheme.tertiaryPalette,
        background: (scheme) =>
            scheme.platform == Platform.phone ? tertiary : tertiaryDim,
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(6)
            : getContrastCurve(7),
      ));

  @override
  DynamicColor get tertiaryContainer => _tertiaryContainer;
  late final DynamicColor _tertiaryContainer =
      super.tertiaryContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'tertiary_container',
            palette: (scheme) => scheme.tertiaryPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return _containerTone(scheme.tertiaryPalette,
                    scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
              } else {
                if (scheme.variant == Variant.neutral) {
                  return scheme.isDark
                      ? tMaxC(scheme.tertiaryPalette, 0, 93)
                      : tMaxC(scheme.tertiaryPalette, 0, 96);
                } else if (scheme.variant == Variant.tonalSpot) {
                  return tMaxC(
                      scheme.tertiaryPalette, 0, scheme.isDark ? 93 : 100);
                } else if (scheme.variant == Variant.expressive) {
                  return tMaxC(
                      scheme.tertiaryPalette,
                      75,
                      Hct.isCyan(scheme.tertiaryPalette.hue)
                          ? 88
                          : (scheme.isDark ? 93 : 100));
                } else {
                  return scheme.isDark
                      ? tMaxC(scheme.tertiaryPalette, 0, 93)
                      : tMaxC(scheme.tertiaryPalette, 72, 100);
                }
              }
            },
            isBackground: true,
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? (scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null)
                : const ContrastCurve(1.0, 1.0, 3.0, 4.5),
          ));

  @override
  DynamicColor get onTertiaryContainer => _onTertiaryContainer;
  late final DynamicColor _onTertiaryContainer =
      super.onTertiaryContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_tertiary_container',
            palette: (scheme) => scheme.tertiaryPalette,
            background: (scheme) => tertiaryContainer,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? getContrastCurve(6)
                : const ContrastCurve(3.0, 7.0, 7.0, 11.0),
          ));

  @override
  DynamicColor get error => _error;
  late final DynamicColor _error = super.error.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'error',
        palette: (scheme) => scheme.errorPalette,
        tone: (scheme) {
          if (scheme.platform == Platform.phone) {
            return scheme.isDark
                ? tMinC(scheme.errorPalette, 0, 98)
                : tMaxC(scheme.errorPalette);
          } else {
            final double startingTone = DynamicColor.foregroundTone(25.0, 7.0);
            return _findDesiredChromaByTone(scheme.errorPalette.hue,
                scheme.errorPalette.chroma, startingTone, 100.0);
          }
        },
        isBackground: true,
        background: (scheme) {
          if (scheme.platform == Platform.phone) {
            return scheme.isDark ? surfaceBright : surfaceDim;
          } else {
            return surfaceContainerHigh;
          }
        },
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(4.5)
            : const ContrastCurve(3.0, 7.0, 7.0, 7.0),
        toneDeltaPair: (scheme) => scheme.platform == Platform.phone
            ? ToneDeltaPair(
                errorContainer, error, 5.0, TonePolarity.relativeLighter,
                constraint: DeltaConstraint.farther)
            : null,
      ));

  @override
  DynamicColor get errorDim => _errorDim;
  late final DynamicColor _errorDim = DynamicColor(
    minSpecVersion: SpecVersion.spec2025,
    maxSpecVersion: SpecVersion.spec2025,
    name: 'error_dim',
    palette: (scheme) => scheme.errorPalette,
    tone: (scheme) => tMinC(scheme.errorPalette),
    isBackground: true,
    background: (scheme) => surfaceContainerHigh,
    contrastCurve: (scheme) => getContrastCurve(4.5),
    toneDeltaPair: (scheme) => ToneDeltaPair(
        errorDim, error, 5.0, TonePolarity.darker,
        constraint: DeltaConstraint.farther),
  );

  @override
  DynamicColor get onError => _onError;
  late final DynamicColor _onError = super.onError.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'on_error',
        palette: (scheme) => scheme.errorPalette,
        background: (scheme) =>
            scheme.platform == Platform.phone ? error : errorDim,
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? getContrastCurve(6)
            : const ContrastCurve(4.5, 7.0, 11.0, 21.0),
      ));

  @override
  DynamicColor get errorContainer => _errorContainer;
  late final DynamicColor _errorContainer =
      super.errorContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'error_container',
            palette: (scheme) => scheme.errorPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return 30.0;
              } else {
                return scheme.isDark
                    ? tMinC(scheme.errorPalette, 30, 93)
                    : tMaxC(scheme.errorPalette, 0, 90);
              }
            },
            isBackground: true,
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            toneDeltaPair: (scheme) => scheme.platform == Platform.watch
                ? ToneDeltaPair(
                    errorContainer, errorDim, 10.0, TonePolarity.darker,
                    constraint: DeltaConstraint.farther)
                : null,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? (scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null)
                : const ContrastCurve(1.0, 1.0, 3.0, 4.5),
          ));

  @override
  DynamicColor get onErrorContainer => _onErrorContainer;
  late final DynamicColor _onErrorContainer =
      super.onErrorContainer.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_error_container',
            palette: (scheme) => scheme.errorPalette,
            background: (scheme) => errorContainer,
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? getContrastCurve(4.5)
                : const ContrastCurve(3.0, 7.0, 7.0, 11.0),
          ));

  @override
  DynamicColor get primaryFixed => _primaryFixed;
  late final DynamicColor _primaryFixed = super.primaryFixed.extendSpecVersion(
      SpecVersion.spec2025,
      DynamicColor(
        name: 'primary_fixed',
        palette: (scheme) => scheme.primaryPalette,
        tone: (scheme) {
          if (scheme.platform == Platform.watch) {
            return scheme.variant == Variant.neutral
                ? 90.0
                : _mainTone(scheme.primaryPalette,
                    scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
          }
          final DynamicScheme tempS =
              DynamicScheme.from(scheme, isDark: false, contrastLevel: 0.0);
          return primaryContainer.getTone(tempS);
        },
        isBackground: true,
        background: (scheme) {
          if (scheme.platform == Platform.phone) {
            return scheme.isDark ? surfaceBright : surfaceDim;
          } else {
            return surfaceContainerHigh;
          }
        },
        contrastCurve: (scheme) => scheme.platform == Platform.phone
            ? (scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null)
            : const ContrastCurve(7.0, 7.0, 7.0, 7.0),
      ));

  @override
  DynamicColor get primaryFixedDim => _primaryFixedDim;
  late final DynamicColor _primaryFixedDim =
      super.primaryFixedDim.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'primary_fixed_dim',
            palette: (scheme) => scheme.primaryPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return scheme.variant == Variant.neutral
                    ? 85.0
                    : _dimTone(scheme.primaryPalette,
                        scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
              }
              return primaryFixed.getTone(scheme);
            },
            isBackground: true,
            background: (scheme) =>
                scheme.platform == Platform.watch ? surfaceContainerHigh : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(4.5, 4.5, 4.5, 4.5)
                : null,
            toneDeltaPair: (scheme) => scheme.platform == Platform.watch
                ? null
                : ToneDeltaPair(
                    primaryFixedDim, primaryFixed, 5.0, TonePolarity.darker,
                    constraint: DeltaConstraint.exact),
          ));

  @override
  DynamicColor get onPrimaryFixed => _onPrimaryFixed;
  late final DynamicColor _onPrimaryFixed =
      super.onPrimaryFixed.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_primary_fixed',
            palette: (scheme) => scheme.primaryPalette,
            background: (scheme) => primaryFixedDim,
            secondBackground: (scheme) =>
                scheme.platform == Platform.watch ? primaryFixed : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(4.5, 7.0, 11.0, 21.0)
                : getContrastCurve(7),
          ));

  @override
  DynamicColor get onPrimaryFixedVariant => _onPrimaryFixedVariant;
  late final DynamicColor _onPrimaryFixedVariant =
      super.onPrimaryFixedVariant.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_primary_fixed_variant',
            palette: (scheme) => scheme.primaryPalette,
            tone: (scheme) => scheme.platform == Platform.watch
                ? 30.0
                : primaryFixedDim.getTone(scheme),
            background: (scheme) => primaryFixedDim,
            secondBackground: (scheme) =>
                scheme.platform == Platform.watch ? primaryFixed : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(3.0, 4.5, 7.0, 11.0)
                : getContrastCurve(4.5),
          ));

  @override
  DynamicColor get secondaryFixed => _secondaryFixed;
  late final DynamicColor _secondaryFixed =
      super.secondaryFixed.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'secondary_fixed',
            palette: (scheme) => scheme.secondaryPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return scheme.variant == Variant.neutral
                    ? 90.0
                    : _mainTone(scheme.secondaryPalette, 90.0);
              }
              final DynamicScheme tempS =
                  DynamicScheme.from(scheme, isDark: false, contrastLevel: 0.0);
              return secondaryContainer.getTone(tempS);
            },
            isBackground: true,
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? (scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null)
                : const ContrastCurve(7.0, 7.0, 7.0, 7.0),
          ));

  @override
  DynamicColor get secondaryFixedDim => _secondaryFixedDim;
  late final DynamicColor _secondaryFixedDim =
      super.secondaryFixedDim.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'secondary_fixed_dim',
            palette: (scheme) => scheme.secondaryPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return scheme.variant == Variant.neutral
                    ? 85.0
                    : _dimTone(scheme.secondaryPalette, 90.0);
              }
              return secondaryFixed.getTone(scheme);
            },
            isBackground: true,
            background: (scheme) =>
                scheme.platform == Platform.watch ? surfaceContainerHigh : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(4.5, 4.5, 4.5, 4.5)
                : null,
            toneDeltaPair: (scheme) => scheme.platform == Platform.watch
                ? null
                : ToneDeltaPair(
                    secondaryFixedDim, secondaryFixed, 5.0, TonePolarity.darker,
                    constraint: DeltaConstraint.exact),
          ));

  @override
  DynamicColor get onSecondaryFixed => _onSecondaryFixed;
  late final DynamicColor _onSecondaryFixed =
      super.onSecondaryFixed.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_secondary_fixed',
            palette: (scheme) => scheme.secondaryPalette,
            background: (scheme) => secondaryFixedDim,
            secondBackground: (scheme) =>
                scheme.platform == Platform.watch ? secondaryFixed : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(4.5, 7.0, 11.0, 21.0)
                : getContrastCurve(7),
          ));

  @override
  DynamicColor get onSecondaryFixedVariant => _onSecondaryFixedVariant;
  late final DynamicColor _onSecondaryFixedVariant =
      super.onSecondaryFixedVariant.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_secondary_fixed_variant',
            palette: (scheme) => scheme.secondaryPalette,
            tone: (scheme) => scheme.platform == Platform.watch
                ? 30.0
                : secondaryFixedDim.getTone(scheme),
            background: (scheme) => secondaryFixedDim,
            secondBackground: (scheme) =>
                scheme.platform == Platform.watch ? secondaryFixed : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(3.0, 4.5, 7.0, 11.0)
                : getContrastCurve(4.5),
          ));

  @override
  DynamicColor get tertiaryFixed => _tertiaryFixed;
  late final DynamicColor _tertiaryFixed =
      super.tertiaryFixed.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'tertiary_fixed',
            palette: (scheme) => scheme.tertiaryPalette,
            tone: (scheme) {
              if (scheme.platform == Platform.watch) {
                return _mainTone(scheme.tertiaryPalette,
                    scheme.variant == Variant.tonalSpot ? 90.0 : 100.0);
              }
              final DynamicScheme tempS =
                  DynamicScheme.from(scheme, isDark: false, contrastLevel: 0.0);
              return tertiaryContainer.getTone(tempS);
            },
            isBackground: true,
            background: (scheme) {
              if (scheme.platform == Platform.phone) {
                return scheme.isDark ? surfaceBright : surfaceDim;
              } else {
                return surfaceContainerHigh;
              }
            },
            contrastCurve: (scheme) => scheme.platform == Platform.phone
                ? (scheme.contrastLevel > 0 ? getContrastCurve(1.5) : null)
                : const ContrastCurve(7.0, 7.0, 7.0, 7.0),
          ));

  @override
  DynamicColor get tertiaryFixedDim => _tertiaryFixedDim;
  late final DynamicColor _tertiaryFixedDim =
      super.tertiaryFixedDim.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'tertiary_fixed_dim',
            palette: (scheme) => scheme.tertiaryPalette,
            tone: (scheme) => scheme.platform == Platform.watch
                ? _dimTone(scheme.tertiaryPalette,
                    scheme.variant == Variant.tonalSpot ? 90.0 : 100.0)
                : tertiaryFixed.getTone(scheme),
            isBackground: true,
            background: (scheme) =>
                scheme.platform == Platform.watch ? surfaceContainerHigh : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(4.5, 4.5, 4.5, 4.5)
                : null,
            toneDeltaPair: (scheme) => scheme.platform == Platform.watch
                ? null
                : ToneDeltaPair(
                    tertiaryFixedDim, tertiaryFixed, 5.0, TonePolarity.darker,
                    constraint: DeltaConstraint.exact),
          ));

  @override
  DynamicColor get onTertiaryFixed => _onTertiaryFixed;
  late final DynamicColor _onTertiaryFixed =
      super.onTertiaryFixed.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_tertiary_fixed',
            palette: (scheme) => scheme.tertiaryPalette,
            background: (scheme) => tertiaryFixedDim,
            secondBackground: (scheme) =>
                scheme.platform == Platform.watch ? tertiaryFixed : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(4.5, 7.0, 11.0, 21.0)
                : getContrastCurve(7),
          ));

  @override
  DynamicColor get onTertiaryFixedVariant => _onTertiaryFixedVariant;
  late final DynamicColor _onTertiaryFixedVariant =
      super.onTertiaryFixedVariant.extendSpecVersion(
          SpecVersion.spec2025,
          DynamicColor(
            name: 'on_tertiary_fixed_variant',
            palette: (scheme) => scheme.tertiaryPalette,
            tone: (scheme) => scheme.platform == Platform.watch
                ? 30.0
                : tertiaryFixedDim.getTone(scheme),
            background: (scheme) => tertiaryFixedDim,
            secondBackground: (scheme) =>
                scheme.platform == Platform.watch ? tertiaryFixed : null,
            contrastCurve: (scheme) => scheme.platform == Platform.watch
                ? const ContrastCurve(3.0, 4.5, 7.0, 11.0)
                : getContrastCurve(4.5),
          ));

  static bool _isCloseToChroma(Hct hct, double chroma) {
    return (hct.chroma - chroma).abs() < 0.4;
  }

  static double _findDesiredChromaByTone(
      double hue, double chroma, double startingTone, double endingTone) {
    if (endingTone == startingTone) {
      return startingTone;
    }

    double answer = startingTone;
    double potentialAnswer = answer;

    Hct closestToChroma = Hct.from(hue, chroma, startingTone);
    if (closestToChroma.chroma < chroma &&
        !_isCloseToChroma(closestToChroma, chroma)) {
      while (closestToChroma.chroma < chroma) {
        final double increment = endingTone < startingTone ? -1.0 : 1.0;
        potentialAnswer += increment;
        if (potentialAnswer < endingTone && endingTone < startingTone) {
          return answer;
        } else if (potentialAnswer > endingTone && endingTone > startingTone) {
          return answer;
        }
        final Hct potentialSolution = Hct.from(hue, chroma, potentialAnswer);
        if (_isCloseToChroma(potentialSolution, chroma)) {
          return potentialAnswer;
        }

        final double potentialDelta = (potentialSolution.chroma - chroma).abs();
        final double currentDelta = (closestToChroma.chroma - chroma).abs();
        if (potentialDelta < currentDelta) {
          closestToChroma = potentialSolution;
          answer = potentialAnswer;
        }
      }
    }

    return answer;
  }

  static double _mainTone(TonalPalette tonalPalette, double maxTone) {
    final double initialTone = maxTone;
    final double endingTone = DynamicColor.foregroundTone(25.0, 7.0);
    return _findDesiredChromaByTone(
        tonalPalette.hue, tonalPalette.chroma, initialTone, endingTone);
  }

  static double _dimTone(TonalPalette tonalPalette, double maxTone) {
    final double initialTone =
        min(_mainTone(tonalPalette, maxTone) - 5.0, maxTone);
    final double endingTone = DynamicColor.foregroundTone(25.0, 4.5);
    return _findDesiredChromaByTone(
        tonalPalette.hue, tonalPalette.chroma, initialTone, endingTone);
  }

  static double _containerTone(TonalPalette tonalPalette, double maxTone) {
    final double initialTone =
        min(_dimTone(tonalPalette, maxTone) - 5.0, maxTone);
    final double endingTone = DynamicColor.foregroundTone(0.0, 7.0);
    return _findDesiredChromaByTone(
        tonalPalette.hue, tonalPalette.chroma, initialTone, endingTone);
  }

  @override
  Hct getHct(DynamicScheme scheme, DynamicColor color) {
    final TonalPalette palette = color.palette(scheme);
    final double tone = getTone(scheme, color);
    final double chromaMultiplier = color.chromaMultiplier?.call(scheme) ?? 1.0;
    if (chromaMultiplier == 1.0) {
      return palette.getHct(tone);
    }

    final double chroma = palette.chroma * chromaMultiplier;
    if (tone == 99.0 && Hct.isYellow(palette.hue)) {
      return TonalPalette.fromHueAndChroma(palette.hue, chroma).getHct(tone);
    }
    return Hct.from(palette.hue, chroma, tone);
  }

  @override
  double getTone(DynamicScheme scheme, DynamicColor color) {
    final toneDeltaPair = color.toneDeltaPair?.call(scheme);

    if (toneDeltaPair != null) {
      final DynamicColor roleA = toneDeltaPair.roleA;
      final DynamicColor roleB = toneDeltaPair.roleB;
      final TonePolarity polarity = toneDeltaPair.polarity;
      final DeltaConstraint constraint = toneDeltaPair.constraint;
      final double absoluteDelta = polarity == TonePolarity.darker ||
              (polarity == TonePolarity.relativeLighter && scheme.isDark) ||
              (polarity == TonePolarity.relativeDarker && !scheme.isDark)
          ? -toneDeltaPair.delta
          : toneDeltaPair.delta;

      final bool amRoleA = color.name == roleA.name;
      final DynamicColor selfRole = amRoleA ? roleA : roleB;
      final DynamicColor referenceRole = amRoleA ? roleB : roleA;
      double selfTone = selfRole.tone(scheme);
      final double referenceTone = referenceRole.getTone(scheme);
      final double relativeDelta = absoluteDelta * (amRoleA ? 1 : -1);

      switch (constraint) {
        case DeltaConstraint.exact:
          selfTone =
              MathUtils.clampDouble(0, 100, referenceTone + relativeDelta);
        case DeltaConstraint.nearer:
          if (relativeDelta > 0) {
            selfTone = MathUtils.clampDouble(
                0,
                100,
                MathUtils.clampDouble(
                    referenceTone, referenceTone + relativeDelta, selfTone));
          } else {
            selfTone = MathUtils.clampDouble(
                0,
                100,
                MathUtils.clampDouble(
                    referenceTone + relativeDelta, referenceTone, selfTone));
          }
        case DeltaConstraint.farther:
          if (relativeDelta > 0) {
            selfTone = MathUtils.clampDouble(
                referenceTone + relativeDelta, 100, selfTone);
          } else {
            selfTone = MathUtils.clampDouble(
                0, referenceTone + relativeDelta, selfTone);
          }
      }

      final background = color.background?.call(scheme);
      final contrastCurve = color.contrastCurve?.call(scheme);
      if (background != null && contrastCurve != null) {
        final double bgTone = background.getTone(scheme);
        final double selfContrast = contrastCurve.get(scheme.contrastLevel);
        selfTone = Contrast.ratioOfTones(bgTone, selfTone) >= selfContrast &&
                scheme.contrastLevel >= 0
            ? selfTone
            : DynamicColor.foregroundTone(bgTone, selfContrast);
      }

      if (scheme.platform == Platform.phone &&
          color.isBackground &&
          !color.name.endsWith('_fixed_dim')) {
        if (selfTone >= 57) {
          selfTone = MathUtils.clampDouble(65, 100, selfTone);
        } else {
          selfTone = MathUtils.clampDouble(0, 49, selfTone);
        }
      }

      return selfTone;
    } else {
      double answer = color.tone(scheme);

      final background = color.background?.call(scheme);
      final curve = color.contrastCurve?.call(scheme);
      if (background == null || curve == null) return answer;
      final bgTone = background.getTone(scheme);
      final desiredRatio = curve.get(scheme.contrastLevel);

      answer = Contrast.ratioOfTones(bgTone, answer) >= desiredRatio &&
              scheme.contrastLevel >= 0
          ? answer
          : DynamicColor.foregroundTone(bgTone, desiredRatio);

      if (scheme.platform == Platform.phone &&
          color.isBackground &&
          !color.name.endsWith('_fixed_dim')) {
        if (answer >= 57) {
          answer = MathUtils.clampDouble(65, 100, answer);
        } else {
          answer = MathUtils.clampDouble(0, 49, answer);
        }
      } else if (scheme.platform == Platform.watch &&
          color.isBackground &&
          50 <= answer &&
          answer < 60) {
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
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue,
            platform == Platform.phone
                ? (Hct.isBlue(sourceColorHct.hue) ? 12 : 8)
                : (_isWatchBlueHue(sourceColorHct) ? 16 : 12));
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, platform == Platform.phone && isDark ? 26 : 32);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue,
            platform == Platform.phone ? (isDark ? 36 : 48) : 40);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, platform == Platform.phone ? 74 : 48);
      case Variant.content:
        return platform == Platform.watch
            ? TonalPalette.fromHueAndChroma(
                sourceColorHct.hue, sourceColorHct.chroma)
            : super.getPrimaryPalette(
                variant, sourceColorHct, isDark, platform, contrastLevel);
      default:
        return super.getPrimaryPalette(
            variant, sourceColorHct, isDark, platform, contrastLevel);
    }
  }

  @override
  TonalPalette getSecondaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue,
            platform == Platform.phone
                ? (Hct.isBlue(sourceColorHct.hue) ? 6 : 4)
                : (_isWatchBlueHue(sourceColorHct) ? 10 : 6));
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 16);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            platform == Platform.watch
                ? DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 21, 51, 121, 151, 191, 271, 321, 360],
                    const [204, 175, 155, 150, 204, 260, 204, 204, 204])
                : DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 105, 140, 204, 253, 278, 300, 333, 360],
                    const [-160, 155, -100, 96, -96, -156, -165, -160]),
            platform == Platform.phone ? (isDark ? 16 : 24) : 24);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(
            platform == Platform.watch
                ? DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 41, 61, 101, 131, 181, 251, 301, 360],
                    const [-14, 0, 355, 357, 0, 3, 10, 331, 331])
                : DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 38, 105, 140, 333, 360],
                    const [-14, 10, -14, 10, -14]),
            platform == Platform.phone ? 56 : 36);
      case Variant.content:
        return platform == Platform.watch
            ? TonalPalette.fromHueAndChroma(sourceColorHct.hue,
                MathUtils.clampDouble(16.0, 36.0, sourceColorHct.chroma * 0.5))
            : super.getSecondaryPalette(
                variant, sourceColorHct, isDark, platform, contrastLevel);
      default:
        return super.getSecondaryPalette(
            variant, sourceColorHct, isDark, platform, contrastLevel);
    }
  }

  @override
  TonalPalette getTertiaryPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(
            platform == Platform.watch
                ? DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 41, 61, 101, 131, 181, 250, 270, 360],
                    const [25, 25, 26, 25, -39, 25, 28, 25, 25])
                : DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 38, 105, 161, 204, 278, 333, 360],
                    const [-32, 26, 10, -39, 24, -15, -32]),
            platform == Platform.phone ? 20 : 36);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(
            platform == Platform.watch
                ? DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 40, 101, 210, 301, 360],
                    const [-32, 32, -32, 32, -32, -32])
                : DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 20, 71, 161, 333, 360],
                    const [-40, 48, -32, 40, -32]),
            platform == Platform.phone ? 28 : 32);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            platform == Platform.watch
                ? DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 21, 51, 121, 151, 191, 271, 321, 360],
                    const [200, 200, 160, 169, 200, 220, 200, 200, 200])
                : DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 105, 140, 204, 253, 278, 300, 333, 360],
                    const [-165, 160, -105, 101, -101, -160, -170, -165]),
            48);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(
            platform == Platform.watch
                ? DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 41, 61, 101, 131, 181, 251, 301, 360],
                    const [-72, 55, 45, 50, 55, 50, 62, 303, 303])
                : DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 38, 71, 105, 140, 161, 253, 333, 360],
                    const [-72, 35, 24, -24, 62, 50, 62, -72]),
            platform == Platform.phone ? 56 : 48);
      case Variant.content:
        return platform == Platform.watch
            ? TonalPalette.fromHueAndChroma(
                DynamicScheme.getRotatedHue(
                    sourceColorHct,
                    const [0, 40, 101, 210, 301, 360],
                    const [-32, 32, -32, 32, -32, -32]),
                sourceColorHct.chroma)
            : super.getTertiaryPalette(
                variant, sourceColorHct, isDark, platform, contrastLevel);
      default:
        return super.getTertiaryPalette(
            variant, sourceColorHct, isDark, platform, contrastLevel);
    }
  }

  @override
  TonalPalette getNeutralPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    switch (variant) {
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, platform == Platform.phone ? 1.4 : 6);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(
            sourceColorHct.hue, platform == Platform.phone ? 5 : 10);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            _getExpressiveNeutralHue(sourceColorHct, platform),
            _getExpressiveNeutralChroma(sourceColorHct, isDark, platform));
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(
            _getVibrantNeutralHue(sourceColorHct, platform),
            _getVibrantNeutralChroma(sourceColorHct, platform));
      case Variant.content:
        return platform == Platform.watch
            ? TonalPalette.fromHueAndChroma(sourceColorHct.hue,
                MathUtils.clampDouble(6.0, 20.0, sourceColorHct.chroma * 0.333))
            : super.getNeutralPalette(
                variant, sourceColorHct, isDark, platform, contrastLevel);
      default:
        return super.getNeutralPalette(
            variant, sourceColorHct, isDark, platform, contrastLevel);
    }
  }

  @override
  TonalPalette getNeutralVariantPalette(Variant variant, Hct sourceColorHct,
      bool isDark, Platform platform, double contrastLevel) {
    if (platform == Platform.watch) {
      switch (variant) {
        case Variant.neutral ||
              Variant.tonalSpot ||
              Variant.expressive ||
              Variant.vibrant ||
              Variant.content:
          return getNeutralPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);
        default:
          return super.getNeutralVariantPalette(
              variant, sourceColorHct, isDark, platform, contrastLevel);
      }
    }
    switch (variant) {
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 1.4 * 2.2);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(sourceColorHct.hue, 5 * 1.7);
      case Variant.expressive:
        final double expressiveNeutralHue =
            _getExpressiveNeutralHue(sourceColorHct, platform);
        final double expressiveNeutralChroma =
            _getExpressiveNeutralChroma(sourceColorHct, isDark, platform);
        return TonalPalette.fromHueAndChroma(
            expressiveNeutralHue,
            expressiveNeutralChroma *
                (expressiveNeutralHue >= 105 && expressiveNeutralHue < 125
                    ? 1.6
                    : 2.3));
      case Variant.vibrant:
        final double vibrantNeutralHue =
            _getVibrantNeutralHue(sourceColorHct, platform);
        final double vibrantNeutralChroma =
            _getVibrantNeutralChroma(sourceColorHct, platform);
        return TonalPalette.fromHueAndChroma(
            vibrantNeutralHue, vibrantNeutralChroma * 1.29);
      default:
        return super.getNeutralVariantPalette(
            variant, sourceColorHct, isDark, platform, contrastLevel);
    }
  }

  @override
  TonalPalette getErrorPalette(Variant variant, Hct sourceColorHct, bool isDark,
      Platform platform, double contrastLevel) {
    final double errorHue = DynamicScheme.getPiecewiseHue(
        sourceColorHct,
        const [0, 3, 13, 23, 33, 43, 153, 273, 360],
        const [12, 22, 32, 12, 22, 32, 22, 12]);
    switch (variant) {
      case Variant.neutral:
        return TonalPalette.fromHueAndChroma(
            errorHue, platform == Platform.phone ? 50 : 40);
      case Variant.tonalSpot:
        return TonalPalette.fromHueAndChroma(
            errorHue, platform == Platform.phone ? 60 : 48);
      case Variant.expressive:
        return TonalPalette.fromHueAndChroma(
            errorHue, platform == Platform.phone ? 64 : 48);
      case Variant.vibrant:
        return TonalPalette.fromHueAndChroma(
            errorHue, platform == Platform.phone ? 80 : 48);
      case Variant.content:
        return platform == Platform.watch
            ? TonalPalette.fromHueAndChroma(
                errorHue, max(40.0, sourceColorHct.chroma))
            : super.getErrorPalette(
                variant, sourceColorHct, isDark, platform, contrastLevel);
      default:
        return super.getErrorPalette(
            variant, sourceColorHct, isDark, platform, contrastLevel);
    }
  }

  static bool _isWatchBlueHue(Hct sourceColorHct) {
    return 250 <= sourceColorHct.hue && sourceColorHct.hue <= 270;
  }

  static double _getExpressiveNeutralHue(
      Hct sourceColorHct, Platform platform) {
    if (platform == Platform.watch) {
      return DynamicScheme.getRotatedHue(
          sourceColorHct,
          const [0, 21, 51, 121, 151, 191, 271, 321, 360],
          const [0, 0, 0, 0, 0, 0, 10, 0, 0]);
    }
    return DynamicScheme.getRotatedHue(sourceColorHct,
        const [0, 71, 124, 253, 278, 300, 360], const [10, 0, 10, 0, 10, 0]);
  }

  static double _getExpressiveNeutralChroma(
      Hct sourceColorHct, bool isDark, Platform platform) {
    final double neutralHue =
        _getExpressiveNeutralHue(sourceColorHct, platform);
    return platform == Platform.phone
        ? (isDark ? (Hct.isYellow(neutralHue) ? 6 : 14) : 18)
        : 12;
  }

  static double _getVibrantNeutralHue(Hct sourceColorHct, Platform platform) {
    if (platform == Platform.watch) {
      return DynamicScheme.getRotatedHue(
          sourceColorHct,
          const [0, 41, 61, 101, 131, 181, 251, 301, 360],
          const [-14, 0, 355, 357, 0, 3, 10, 331, 331]);
    }
    return DynamicScheme.getRotatedHue(sourceColorHct,
        const [0, 38, 105, 140, 333, 360], const [-14, 10, -14, 10, -14]);
  }

  static double _getVibrantNeutralChroma(
      Hct sourceColorHct, Platform platform) {
    return platform == Platform.phone
        ? 28
        : (_isWatchBlueHue(sourceColorHct) ? 28 : 20);
  }
}
