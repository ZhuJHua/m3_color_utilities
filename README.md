# m3_color_utilities

A modern, zero-dependency pure-Dart implementation of the **Material Color System**, supporting **Spec 2021**, **Spec 2025 (Material 3 Expressive & Wear OS Watch)**, and **Spec 2026 (CMF & multi-source themes)**.

Built against upstream `material-foundation/material-color-utilities` (`fac5217`), with an idiomatic Dart 3 null-safe API:

- **Full Material Color Specs**: `SpecVersion.spec2021`, `SpecVersion.spec2025`, `SpecVersion.spec2026`
- **All 10 Scheme Variants**: `SchemeTonalSpot`, `SchemeVibrant`, `SchemeExpressive`, `SchemeNeutral`, `SchemeMonochrome`, `SchemeFidelity`, `SchemeContent`, `SchemeRainbow`, `SchemeFruitSalad`, and `SchemeCmf`
- **Platform Support**: `Platform.phone` and `Platform.watch` (including Watch `SchemeContent` multi-source tertiary support)
- **Multi-Source Themes**: `sourceColorHctList` support on `DynamicScheme` and all 10 named schemes
- **Unified `ColorSpec` Architecture**: `ColorSpecs.get(specVersion)` with 55 roles on `spec2021` and 59 roles on `spec2025`/`spec2026` (`primaryDim`, `secondaryDim`, `tertiaryDim`, `errorDim` strictly return `null` on effective `spec2021` schemes)
- **Modern Dart 3 Ergonomics**:
  - Immutable `Hct` value objects (`withHue`, `withChroma`, `withTone`, `isBlue`, `isYellow`, `isCyan`)
  - Null-safe `Contrast.lighter` / `Contrast.darker` (`double?`)
  - Yellow T99 tonal palette averaging fix (`TonalPalette.tone(99)` and `getHct(99.0)`)
  - Fast synchronous `QuantizerCelebi` / `QuantizerWu` / `QuantizerWsmeans` / `QuantizerMap` and `Score.score` (VM, JS, and Wasm parity, without 32-bit Wu variance overflow)
  - Zero external runtime dependencies and zero Flutter dependency

## Quick Start

```dart
import 'package:m3_color_utilities/m3_color_utilities.dart';

void main() {
  final seed = Hct.fromInt(0xFF4285F4);

  // 1. Material 3 Expressive (2025 spec)
  final expressive = SchemeExpressive(
    sourceColorHct: seed,
    isDark: false,
    contrastLevel: 0.0,
    specVersion: SpecVersion.spec2025,
    platform: Platform.phone,
  );
  print('2025 primary: ${StringUtils.hexFromArgb(expressive.primary)}');
  print('2025 primaryDim: ${StringUtils.hexFromArgb(expressive.primaryDim!)}');

  // 2. Material 2026 CMF (multi-source theme)
  final cmf = SchemeCmf.fromSourceColors(
    sourceColorHctList: [seed, Hct.fromInt(0xFFFFB300)],
    isDark: true,
    contrastLevel: 0.0,
  );
  print('2026 CMF primary: ${StringUtils.hexFromArgb(cmf.primary)}');
  print('2026 CMF tertiary: ${StringUtils.hexFromArgb(cmf.tertiary)}');

  // 3. Classic 2021 spec (*Dim roles are null)
  final classic = SchemeTonalSpot(
    sourceColorHct: seed,
    isDark: false,
    specVersion: SpecVersion.spec2021,
  );
  assert(classic.primaryDim == null);

  // 4. Synchronous image pixel quantization & scoring
  final quant = QuantizerCelebi().quantize([0xFF4285F4, 0xFFFFB300], 128);
  final ranked = Score.score(quant.colorToCount);
  print('Top seed color: ${StringUtils.hexFromArgb(ranked.first)}');
}
```

> **Note when importing `dart:io`**: Both `dart:io` and `m3_color_utilities` export a `Platform` symbol. Hide one when importing both:
> ```dart
> import 'dart:io' hide Platform;
> import 'package:m3_color_utilities/m3_color_utilities.dart';
> ```

## Modules

- `utils`: `ColorUtils`, `MathUtils`, `StringUtils`
- `hct`: `Hct`, `Cam16`, `ViewingConditions`
- `contrast`: `Contrast`
- `blend`: `Blend`
- `dislike`: `DislikeAnalyzer`
- `temperature`: `TemperatureCache`
- `palettes`: `TonalPalette`, `CorePalettes`
- `quantize`: `Quantizer`, `QuantizerMap`, `QuantizerWu`, `QuantizerWsmeans`, `QuantizerCelebi`, `QuantizerResult`
- `score`: `Score`
- `dynamiccolor`: `SpecVersion`, `Platform`, `Variant`, `ContrastCurve`, `ToneDeltaPair`, `TonePolarity`, `DeltaConstraint`, `DynamicColor`, `ColorSpec`, `ColorSpec2021`, `ColorSpec2025`, `ColorSpec2026`, `ColorSpecs`, `MaterialDynamicColors`, `DynamicScheme`
- `scheme`: `SchemeTonalSpot`, `SchemeVibrant`, `SchemeExpressive`, `SchemeNeutral`, `SchemeMonochrome`, `SchemeFidelity`, `SchemeContent`, `SchemeRainbow`, `SchemeFruitSalad`, `SchemeCmf`

## License

Apache-2.0. See [LICENSE](https://github.com/ZhuJHua/m3_color_utilities/blob/main/LICENSE).
