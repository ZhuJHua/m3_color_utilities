import 'package:m3_color_utilities/m3_color_utilities.dart';
import 'package:test/test.dart';

void main() {
  final seed = Hct.fromInt(0xff6750a4);
  DynamicScheme scheme(SpecVersion version,
          {bool dark = false, double contrast = 0}) =>
      DynamicScheme(
          sourceColorHct: seed,
          variant:
              version == SpecVersion.spec2026 ? Variant.cmf : Variant.tonalSpot,
          specVersion: version,
          isDark: dark,
          contrastLevel: contrast);
  TonalPalette primary(DynamicScheme scheme) => scheme.primaryPalette;

  test('facade and raw 2021 roles use compatible solvers on a 2025 scheme', () {
    final expressive = SchemeExpressive(
        sourceColorHct: seed, isDark: true, specVersion: SpecVersion.spec2025);
    const facade = MaterialDynamicColors(SpecVersion.spec2021);
    expect(facade.primary.getArgb(expressive), expressive.primary);

    final rawSpec = ColorSpecs.get(SpecVersion.spec2021);
    final raw = rawSpec.primary;
    expect(raw.getTone(expressive), rawSpec.getTone(expressive, raw));
    expect(raw.getArgb(expressive), rawSpec.getHct(expressive, raw).toInt());
  });

  test('dim roles reject effective 2021 schemes', () {
    final fidelity = SchemeFidelity(
        sourceColorHct: seed, isDark: false, specVersion: SpecVersion.spec2025);
    expect(fidelity.specVersion, SpecVersion.spec2021);
    const colors = MaterialDynamicColors();
    for (final current in [scheme(SpecVersion.spec2021), fidelity]) {
      for (final role in [
        colors.primaryDim!,
        colors.secondaryDim!,
        colors.tertiaryDim!,
        colors.errorDim!,
      ]) {
        expect(() => role.getArgb(current), throwsUnsupportedError);
        expect(() => role.getTone(current), throwsUnsupportedError);
      }
    }
  });

  test('contrast curve interpolates between all four levels and saturates', () {
    const curve = ContrastCurve(1, 3, 7, 11);
    expect([-2.0, -1.0, -0.5, 0.0, 0.25, 0.5, 0.75, 1.0, 2.0].map(curve.get),
        [1, 1, 2, 3, 5, 7, 9, 11, 11]);
  });

  test('on-primary meets its contrast curve in every spec and mode', () {
    for (final version in SpecVersion.values) {
      final colors = MaterialDynamicColors(version);
      for (final dark in [false, true]) {
        for (final contrast in [-1.0, 0.0, 0.5, 1.0]) {
          final current = scheme(version, dark: dark, contrast: contrast);
          final token = colors.onPrimary;
          final ratio = token.contrastCurve!(current)!.get(contrast);
          final background = token.background!(current)!.getTone(current);
          final achievable = Contrast.ratioOfTones(
              background, DynamicColor.foregroundTone(background, ratio));
          expect(
              Contrast.ratioOfTones(token.getTone(current), background),
              greaterThanOrEqualTo(
                  (achievable < ratio ? achievable : ratio) - 0.05),
              reason: '$version $dark $contrast');
        }
      }
    }
  });

  test('dual backgrounds handle unreachable light and dark tones', () {
    for (final version in SpecVersion.values) {
      final current = scheme(version);
      for (final (firstTone, secondTone, expected) in [
        (5.0, 95.0, 100.0),
        (10.0, 20.0, Contrast.lighter(20, 7)!),
        (80.0, 90.0, Contrast.darker(80, 7)!),
      ]) {
        final first = DynamicColor(
            name: 'first', palette: primary, tone: (_) => firstTone);
        final second = DynamicColor(
            name: 'second', palette: primary, tone: (_) => secondTone);
        final token = DynamicColor(
            name: 'foreground',
            palette: primary,
            tone: (_) => 50,
            background: (_) => first,
            secondBackground: (_) => second,
            contrastCurve: (_) => const ContrastCurve(7, 7, 7, 7));
        expect(token.getTone(current), closeTo(expected, 1e-8));
      }
    }
  });

  test('fromArgb retains RGB and opacity replaces just the alpha byte', () {
    final current = scheme(SpecVersion.spec2021);
    for (final argb in [0x004285f4, 0x804285f4, 0xff4285f4]) {
      expect(DynamicColor.fromArgb('constant', argb).getArgb(current), argb);
    }
    final constant = DynamicColor.fromArgb('constant', 0xff4285f4);
    expect(constant.opacity, isNull);
    for (final entry in <double?, int>{
      null: 255,
      -0.2: 0,
      0: 0,
      0.5: 128,
      0.25: 64,
      1: 255,
      1.2: 255
    }.entries) {
      final token = DynamicColor(
          name: 'tint',
          palette: constant.palette,
          tone: constant.tone,
          opacity: (_) => entry.key);
      expect(token.getArgb(current), (entry.value << 24) | 0x4285f4);
    }
  });

  test('background defaults and constructor invariants', () {
    final current = scheme(SpecVersion.spec2025);
    final bg = DynamicColor(name: 'bg', palette: primary, tone: (_) => 23);
    DynamicColor make(
            {DynamicColor? Function(DynamicScheme)? background,
            DynamicColor? Function(DynamicScheme)? second,
            ContrastCurve? Function(DynamicScheme)? curve}) =>
        DynamicColor(
            name: 'role',
            palette: primary,
            background: background,
            secondBackground: second,
            contrastCurve: curve);
    expect(make().tone(current), 50);
    expect(make(background: (_) => bg, curve: (_) => null).tone(current), 23);
    expect(make(background: (_) => null, curve: (_) => null).tone(current), 50);
    expect(() => make(second: (_) => bg), throwsArgumentError);
    expect(() => make(curve: (_) => null), throwsArgumentError);
    expect(() => make(background: (_) => bg), throwsArgumentError);
  });

  test('extension chooses every callback by version and validates identity',
      () {
    final low = DynamicColor.fromArgb('low', 0xff332255);
    final high = DynamicColor.fromArgb('high', 0xff00aabb);
    final pair = ToneDeltaPair(low, high, 5, TonePolarity.lighter);
    const curve = ContrastCurve(1, 3, 4.5, 7);
    final base = DynamicColor(
        name: 'role',
        palette: low.palette,
        tone: (_) => 24,
        opacity: (_) => 0.2);
    final extension = DynamicColor(
        name: 'role',
        palette: high.palette,
        tone: (_) => 88,
        chromaMultiplier: (_) => 1.5,
        background: (_) => low,
        secondBackground: (_) => high,
        contrastCurve: (_) => curve,
        toneDeltaPair: (_) => pair);
    final token = base.extendSpecVersion(SpecVersion.spec2025, extension);
    for (final version in SpecVersion.values) {
      final current = scheme(version);
      final newer = version >= SpecVersion.spec2025;
      expect(
          token.palette(current), same((newer ? high : low).palette(current)));
      expect(token.tone(current), newer ? 88 : 24);
      expect(token.chromaMultiplier!(current), newer ? 1.5 : 1);
      expect(token.background!(current), newer ? low : null);
      expect(token.secondBackground!(current), newer ? high : null);
      expect(token.contrastCurve!(current), newer ? curve : null);
      expect(token.toneDeltaPair!(current), newer ? pair : null);
      expect(token.opacity!(current), newer ? null : 0.2);
    }
    expect(() => base.extendSpecVersion(SpecVersion.spec2025, low),
        throwsArgumentError);
    expect(
        () => base.extendSpecVersion(SpecVersion.spec2025,
            DynamicColor(name: 'role', palette: primary, isBackground: true)),
        throwsArgumentError);
  });

  test('2021 darker polarity orders tied tones correctly in both modes', () {
    late final DynamicColor first, second;
    ToneDeltaPair pair(DynamicScheme _) =>
        ToneDeltaPair(first, second, 10, TonePolarity.darker);
    first = DynamicColor(
        name: 'first', palette: primary, tone: (_) => 75, toneDeltaPair: pair);
    second = DynamicColor(
        name: 'second', palette: primary, tone: (_) => 75, toneDeltaPair: pair);
    for (final dark in [true, false]) {
      final current = scheme(SpecVersion.spec2021, dark: dark);
      expect([first.getTone(current), second.getTone(current)],
          dark ? [75, 85] : [65, 75]);
    }
  });

  test('farther constraints tolerate reversed bounds in both directions', () {
    for (final version in [SpecVersion.spec2025, SpecVersion.spec2026]) {
      final current = scheme(version);
      final reference =
          DynamicColor(name: 'reference', palette: primary, tone: (_) => 90);
      for (final polarity in [TonePolarity.lighter, TonePolarity.darker]) {
        late final DynamicColor accent;
        accent = DynamicColor(
            name: 'accent',
            palette: primary,
            tone: (_) => 50,
            toneDeltaPair: (_) => ToneDeltaPair(
                accent, reference, 120, polarity,
                constraint: DeltaConstraint.farther));
        expect(accent.getTone(current),
            polarity == TonePolarity.lighter ? 210 : -30);
        expect(accent.getArgb(current),
            polarity == TonePolarity.lighter ? 0xffffffff : 0xff000000);
      }
    }
  });

  test('five scheme identities share cached HCT until a sixth insertion', () {
    final current = scheme(SpecVersion.spec2021);
    var calls = 0;
    final role = DynamicColor(
        name: 'cached',
        palette: primary,
        tone: (_) {
          calls++;
          return 30;
        });
    final original = role.getHct(current);
    for (var index = 0; index < 4; index++) {
      role.getHct(DynamicScheme.from(current));
    }
    expect(role.getHct(current), same(original));
    expect(calls, 5);
    final sixth = DynamicScheme.from(current);
    expect(role.getHct(sixth), same(role.getHct(sixth)));
    expect(calls, 6);
    expect(role.getHct(current), isNot(same(original)));
    expect(calls, 7);
  });

  test('yellow tone 99 uses the scaled palette interpolation', () {
    final palette = TonalPalette.fromHueAndChroma(110, 20);
    final role = DynamicColor(
        name: 'yellow',
        palette: (_) => palette,
        tone: (_) => 99,
        chromaMultiplier: (_) => 2);
    final expected = TonalPalette.fromHueAndChroma(110, 40).tone(99);
    expect(role.getArgb(scheme(SpecVersion.spec2025)), expected);
  });

  test('extending a 2021 role at 2026 preserves the 2021 solver on 2025', () {
    final base2021 = ColorSpecs.get(SpecVersion.spec2021).primary;
    final extended = base2021.extendSpecVersion(
      SpecVersion.spec2026,
      DynamicColor(
        name: base2021.name,
        palette: primary,
        tone: (_) => 35,
        isBackground: true,
      ),
    );
    final expressive2025 = SchemeExpressive(
      sourceColorHct: seed,
      isDark: false,
      specVersion: SpecVersion.spec2025,
    );
    expect(
      extended.getTone(expressive2025),
      equals(base2021.getTone(expressive2025)),
    );
    final cmf2026 = SchemeCmf(sourceColorHct: seed, isDark: false);
    expect(extended.getTone(cmf2026), equals(35));
  });
}
