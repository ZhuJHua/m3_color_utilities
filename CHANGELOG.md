# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## 0.1.0

### Added

- Initial standalone pure-Dart release with zero runtime dependencies, aligned
  with upstream `material-foundation/material-color-utilities` (`fac5217`).
- Full Material color specification support:
  - `SpecVersion.spec2021` (55 color roles; `*Dim` roles strictly return `null`)
  - `SpecVersion.spec2025` (Material 3 Expressive & Wear OS Watch; 59 roles
    including `primaryDim`, `secondaryDim`, `tertiaryDim`, `errorDim`, and
    `errorPaletteKeyColor`)
  - `SpecVersion.spec2026` (CMF & multi-source color themes via `SchemeCmf` and
    `sourceColorHctList`)
- Unified `ColorSpec` / `ColorSpecs` architecture, `DynamicColor` (with
  `chromaMultiplier`, `opacity`, `fromArgb`, and `extendSpecVersion`),
  `MaterialDynamicColors`, `DynamicScheme`, and all 10 named `Scheme*` classes.
- Immutable `Hct` value objects (`withHue`, `withChroma`, `withTone`, `isBlue`,
  `isYellow`, `isCyan`), `Cam16`, and `ViewingConditions`.
- Null-safe `Contrast.lighter` / `Contrast.darker` (`double?`), `Blend`,
  `DislikeAnalyzer`, `TemperatureCache`, `TonalPalette` (with yellow T99
  averaging fix), and `CorePalettes`.
- Synchronous `QuantizerCelebi`, `QuantizerWu`, `QuantizerWsmeans`,
  `QuantizerMap`, and `Score.score` with VM / JS / Wasm deterministic parity.
