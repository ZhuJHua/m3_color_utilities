import 'package:m3_color_utilities/m3_color_utilities.dart';
import 'package:test/test.dart';

typedef _SchemeFactory = DynamicScheme Function(
    {required List<Hct> sourceColorHctList,
    required bool isDark,
    double contrastLevel,
    SpecVersion specVersion,
    Platform platform});

void main() {
  test('ColorSpec2026 dispatches all six single-seed CMF palettes', () {
    final spec = ColorSpecs.get(SpecVersion.spec2026);
    for (final seed in [Hct.fromInt(0xff6750a4), Hct.fromInt(0xffff0000)]) {
      for (final platform in Platform.values) {
        final scheme =
            SchemeCmf(sourceColorHct: seed, isDark: true, platform: platform);
        expect(
            [
              spec.getPrimaryPalette,
              spec.getSecondaryPalette,
              spec.getTertiaryPalette,
              spec.getNeutralPalette,
              spec.getNeutralVariantPalette,
              spec.getErrorPalette,
            ].map((getPalette) =>
                getPalette(Variant.cmf, seed, true, platform, 0)),
            [
              scheme.primaryPalette,
              scheme.secondaryPalette,
              scheme.tertiaryPalette,
              scheme.neutralPalette,
              scheme.neutralVariantPalette,
              scheme.errorPalette,
            ]);
        expect(scheme.primaryPalette.chroma, seed.chroma);
        expect(scheme.secondaryPalette.chroma, seed.chroma * 0.5);
        expect(scheme.tertiaryPalette.chroma, seed.chroma * 0.75);
        expect(scheme.neutralPalette.chroma, seed.chroma * 0.2);
        expect(scheme.neutralVariantPalette, scheme.neutralPalette);
        expect(scheme.errorPalette.chroma, seed.chroma < 50 ? 50 : seed.chroma);
        expect(
            scheme.errorPalette.hue, SchemeCmf.getErrorHue(seed.hue, seed.hue));
      }
    }
  });
  final first = Hct.fromInt(0xff6750a4);
  final second = Hct.fromInt(0xffe83044);
  final factories = <Variant, _SchemeFactory>{
    Variant.monochrome: SchemeMonochrome.fromSourceColors,
    Variant.neutral: SchemeNeutral.fromSourceColors,
    Variant.tonalSpot: SchemeTonalSpot.fromSourceColors,
    Variant.vibrant: SchemeVibrant.fromSourceColors,
    Variant.expressive: SchemeExpressive.fromSourceColors,
    Variant.fidelity: SchemeFidelity.fromSourceColors,
    Variant.content: SchemeContent.fromSourceColors,
    Variant.rainbow: SchemeRainbow.fromSourceColors,
    Variant.fruitSalad: SchemeFruitSalad.fromSourceColors,
    Variant.cmf: SchemeCmf.fromSourceColors,
  };
  final singleFactories = <DynamicScheme Function(
      {required Hct sourceColorHct, required bool isDark})>[
    SchemeMonochrome.new,
    SchemeNeutral.new,
    SchemeTonalSpot.new,
    SchemeVibrant.new,
    SchemeExpressive.new,
    SchemeFidelity.new,
    SchemeContent.new,
    SchemeRainbow.new,
    SchemeFruitSalad.new,
    SchemeCmf.new,
  ];

  test('single-seed named constructors match their list constructors', () {
    for (final variant in Variant.values) {
      final single =
          singleFactories[variant.index](sourceColorHct: first, isDark: false);
      final list =
          factories[variant]!(sourceColorHctList: [first], isDark: false);
      expect(single.variant, variant);
      expect(single.specVersion,
          variant == Variant.cmf ? SpecVersion.spec2026 : SpecVersion.spec2021);
      expect(single.platform, Platform.phone);
      expect(single.contrastLevel, 0);
      final roles = MaterialDynamicColors(list.specVersion).allDynamicColors;
      expect(roles.map(single.getArgb), roles.map(list.getArgb));
      expect(() => factories[variant]!(sourceColorHctList: [], isDark: false),
          throwsArgumentError);
    }
  });

  const referenceChecksums = <Variant, List<int>>{
    Variant.monochrome: [0xf4eb8158, 0xf4eb8158, 0xf4eb8158],
    Variant.neutral: [0xd0088282, 0xae156ff5, 0xae156ff5],
    Variant.tonalSpot: [0x413c86a8, 0xc698a60f, 0xc698a60f],
    Variant.vibrant: [0xa8a08662, 0xf0d058c6, 0xf0d058c6],
    Variant.expressive: [0xbc3af2d2, 0x83f824fb, 0x83f824fb],
    Variant.fidelity: [0x99e40c12, 0x99e40c12, 0x99e40c12],
    Variant.content: [0xe14222f9, 0x525f2532, 0x525f2532],
    Variant.rainbow: [0x6870456c, 0x6870456c, 0x6870456c],
    Variant.fruitSalad: [0x401c737c, 0x401c737c, 0x401c737c],
    Variant.cmf: [0x6ac29653],
  };
  for (final variant in Variant.values) {
    final versions =
        variant == Variant.cmf ? [SpecVersion.spec2026] : SpecVersion.values;
    for (final version in versions) {
      test(
          '$variant $version matches all fac5217 Java role colors across modes, platforms and contrast levels',
          () {
        var checksum = 0;
        for (final dark in [false, true]) {
          for (final platform in Platform.values) {
            for (final contrast in [-1.0, 0.0, 0.5, 1.0]) {
              final scheme = factories[variant]!(
                  sourceColorHctList: [first, second],
                  isDark: dark,
                  platform: platform,
                  contrastLevel: contrast,
                  specVersion: version);
              for (final token in MaterialDynamicColors(scheme.specVersion)
                  .allDynamicColors) {
                checksum = (checksum * 31 + scheme.getArgb(token)) & 0xffffffff;
              }
            }
          }
        }
        expect(
            checksum, referenceChecksums[variant]![versions.indexOf(version)]);
      });
    }
  }

  test('CMF uses the first two list entries in order', () {
    for (final seeds in [
      [first],
      [first, first],
      [first, second],
      [second, first],
      [first, first, second]
    ]) {
      final scheme =
          SchemeCmf.fromSourceColors(sourceColorHctList: seeds, isDark: false);
      final primary = seeds.first;
      final accent = seeds.length > 1 ? seeds[1] : primary;
      expect(scheme.primaryPalette.hue, primary.hue);
      expect(scheme.primaryPalette.chroma, primary.chroma);
      expect(scheme.secondaryPalette.chroma, primary.chroma * 0.5);
      expect(scheme.tertiaryPalette.hue, accent.hue);
      expect(scheme.tertiaryPalette.chroma,
          accent == primary ? primary.chroma * 0.75 : accent.chroma);
      expect(scheme.errorPalette.hue,
          SchemeCmf.getErrorHue(primary.hue, accent.hue));
      final generic = DynamicScheme(
          sourceColorHctList: seeds,
          isDark: false,
          variant: Variant.cmf,
          specVersion: SpecVersion.spec2026);
      final roles = const MaterialDynamicColors().allDynamicColors;
      expect(roles.map(generic.getArgb), roles.map(scheme.getArgb));
      if (seeds.length > 1 && seeds[1] == first && primary == first) {
        final single = SchemeCmf(sourceColorHct: first, isDark: false);
        expect(roles.map(scheme.getArgb), roles.map(single.getArgb));
      }
    }
    for (final version in [SpecVersion.spec2021, SpecVersion.spec2025]) {
      expect(
          () => SchemeCmf(
              sourceColorHct: first, isDark: false, specVersion: version),
          throwsArgumentError);
      expect(
          () => SchemeCmf.fromSourceColors(
              sourceColorHctList: [first, second],
              isDark: true,
              specVersion: version),
          throwsArgumentError);
    }
  });

  test(
      'only Content Watch takes its tertiary palette from a distinct second seed',
      () {
    for (final platform in Platform.values) {
      SchemeContent content(List<Hct> seeds) => SchemeContent.fromSourceColors(
          sourceColorHctList: seeds,
          isDark: true,
          specVersion: SpecVersion.spec2025,
          platform: platform);
      final single = content([first]);
      expect(content([first, first, second]).tertiaryPalette,
          single.tertiaryPalette);
      final multi = content([first, second]);
      if (platform == Platform.watch) {
        expect(multi.tertiaryPalette,
            TonalPalette.fromHueAndChroma(second.hue, second.chroma));
        expect(multi.tertiaryPalette, isNot(single.tertiaryPalette));
      } else {
        expect(multi.tertiaryPalette, single.tertiaryPalette);
      }
    }
  });

  test('Expressive dark and CMF two-seed colors match fac5217', () {
    final expressive = SchemeExpressive(
        sourceColorHct: first, isDark: true, specVersion: SpecVersion.spec2025);
    expect(expressive.primaryContainer, 0xff4d3d75);
    final cmf = SchemeCmf.fromSourceColors(
        sourceColorHctList: [first, second], isDark: false);
    expect(cmf.primaryContainer, 0xff6750a4);
    expect(cmf.tertiary, 0xffbf052c);
    expect(cmf.onPrimaryFixed, 0xffffffff);
  });
}
