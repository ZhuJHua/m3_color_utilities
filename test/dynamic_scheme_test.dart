import 'package:m3_color_utilities/m3_color_utilities.dart';
import 'package:test/test.dart';

void main() {
  final seed = Hct.fromInt(0xff6750a4);

  test('piecewise and rotated hue use half-open intervals and handle gaps', () {
    final hue = seed.hue;
    expect(DynamicScheme.getPiecewiseHue(seed, [0, hue, 360], [45, -20]), 340);
    expect(DynamicScheme.getRotatedHue(seed, [0, hue, 360], [45, -20]),
        MathUtils.sanitizeDegreesDouble(hue - 20));
    expect(DynamicScheme.getPiecewiseHue(seed, [0, hue], [5]), hue);
    expect(DynamicScheme.getPiecewiseHue(seed, [0, 1, 360], [5]), hue);
    expect(DynamicScheme.getRotatedHue(seed, [0, 1], [5]),
        MathUtils.sanitizeDegreesDouble(hue + hue));
    expect(DynamicScheme.getRotatedHue(seed, [0], []), hue);
    expect(DynamicScheme.getPiecewiseHue(seed, [], []), hue);
  });

  test('fallback matrix determines the spec before palette construction', () {
    const modern = {
      Variant.neutral,
      Variant.tonalSpot,
      Variant.expressive,
      Variant.vibrant
    };
    for (final variant in Variant.values) {
      for (final platform in Platform.values) {
        for (final requested in SpecVersion.values) {
          final supports2025 = modern.contains(variant) ||
              (variant == Variant.content && platform == Platform.watch);
          final expected = variant == Variant.cmf
              ? requested
              : (supports2025 && requested != SpecVersion.spec2021
                  ? SpecVersion.spec2025
                  : SpecVersion.spec2021);
          expect(
              DynamicScheme.maybeFallbackSpecVersion(
                  requested, variant, platform),
              expected);
          final scheme = DynamicScheme(
              sourceColorHct: seed,
              variant: variant,
              isDark: false,
              platform: platform,
              specVersion: requested);
          expect(scheme.specVersion, expected);
          final dims = [
            scheme.primaryDim,
            scheme.secondaryDim,
            scheme.tertiaryDim,
            scheme.errorDim
          ];
          expect(
              dims,
              everyElement(
                  expected == SpecVersion.spec2021 ? isNull : isA<int>()));
          if (variant != Variant.cmf) {
            final expectedPalette = ColorSpecs.get(expected)
                .getPrimaryPalette(variant, seed, false, platform, 0);
            expect(scheme.primaryPalette, expectedPalette);
          }
        }
      }
    }
  });

  test('spec versions are ordered and own singleton token instances', () {
    for (final version in SpecVersion.values) {
      for (final other in SpecVersion.values) {
        expect(version.compareTo(other), version.index.compareTo(other.index));
        expect(version < other, version.index < other.index);
        expect(version > other, version.index > other.index);
        expect(version <= other, version.index <= other.index);
        expect(version >= other, version.index >= other.index);
      }
      final colors = MaterialDynamicColors(version);
      final roles = colors.allDynamicColors;
      expect(roles.length, version == SpecVersion.spec2021 ? 55 : 59);
      expect(roles.map((role) => role.name).toSet().length, roles.length);
      expect(
          [
            colors.primaryDim,
            colors.secondaryDim,
            colors.tertiaryDim,
            colors.errorDim
          ],
          everyElement(
              version == SpecVersion.spec2021 ? isNull : isA<DynamicColor>()));
      final again = MaterialDynamicColors(version).allDynamicColors;
      for (var index = 0; index < roles.length; index++) {
        expect(again[index], same(roles[index]));
      }
    }
    final phone = SchemeTonalSpot(sourceColorHct: seed, isDark: false);
    expect(const MaterialDynamicColors().highestSurface(phone),
        same(ColorSpecs.spec2021.surfaceDim));
  });

  test('constructor rejects missing or empty seeds and snapshots a list', () {
    DynamicScheme create({Hct? single, List<Hct>? list}) => DynamicScheme(
        sourceColorHct: single,
        sourceColorHctList: list,
        variant: Variant.tonalSpot,
        isDark: false);
    expect(create, throwsArgumentError);
    expect(() => create(list: []), throwsArgumentError);
    expect(() => create(single: seed, list: []), throwsArgumentError);
    final seeds = [seed];
    final scheme = create(list: seeds);
    seeds.clear();
    expect(scheme.sourceColorHctList, [seed]);
    expect(scheme.sourceColorHct, same(seed));
    expect(scheme.sourceColorArgb, seed.toInt());
    expect(scheme.sourceColorHctList.clear, throwsUnsupportedError);
  });

  test('explicit palettes override defaults and are preserved by from', () {
    final colors = List.generate(6,
        (index) => TonalPalette.fromHueAndChroma(20.0 * index, 20.0 + index));
    final seeds = [seed, Hct.fromInt(0xffe83044)];
    for (final variant in [Variant.expressive, Variant.cmf]) {
      final original = DynamicScheme(
          sourceColorHctList: seeds,
          variant: variant,
          platform: Platform.watch,
          isDark: true,
          contrastLevel: 0.5,
          specVersion: SpecVersion.spec2026,
          primaryPalette: colors[0],
          secondaryPalette: colors[1],
          tertiaryPalette: colors[2],
          neutralPalette: colors[3],
          neutralVariantPalette: colors[4],
          errorPalette: colors[5]);
      final copy =
          DynamicScheme.from(original, isDark: false, contrastLevel: -1);
      expect(copy.sourceColorHctList, seeds);
      expect(copy.variant, variant);
      expect(copy.platform, Platform.watch);
      expect(copy.specVersion, original.specVersion);
      expect(copy.isDark, isFalse);
      expect(copy.contrastLevel, -1);
      expect(DynamicScheme.from(original).contrastLevel, 0.5);
      for (final scheme in [original, copy]) {
        final result = [
          scheme.primaryPalette,
          scheme.secondaryPalette,
          scheme.tertiaryPalette,
          scheme.neutralPalette,
          scheme.neutralVariantPalette,
          scheme.errorPalette
        ];
        for (var index = 0; index < colors.length; index++) {
          expect(result[index], same(colors[index]));
        }
      }
    }
  });
}
