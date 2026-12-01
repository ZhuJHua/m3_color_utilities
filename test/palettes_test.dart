// Copyright 2021 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import 'package:m3_color_utilities/hct/hct.dart';
import 'package:m3_color_utilities/palettes/core_palettes.dart';
import 'package:m3_color_utilities/palettes/tonal_palette.dart';
import 'package:test/test.dart';

void main() {
  test('yellow tone 99 averages channels with nearest-integer rounding', () {
    for (final warm in [false, true]) {
      for (final hctFirst in [false, true]) {
        final palette = TonalPalette.fromHueAndChroma(110, 80);
        final base = Hct.from(110, 80, 98).toInt();
        int midpoint(int shift) => ((((base >>> shift) & 255) + 256) ~/ 2);
        final expected = 0xff000000 |
            (midpoint(16) << 16) |
            (midpoint(8) << 8) |
            midpoint(0);
        expect(expected, isNot(Hct.from(110, 80, 99).toInt()));
        if (warm) {
          expect(palette.tone(98), base);
          expect(palette.tone(100), 0xffffffff);
        }
        expect(palette.getHct(98.999), Hct.from(110, 80, 98.999));
        if (hctFirst) expect(palette.getHct(99.0).toInt(), expected);
        expect(palette.tone(99), expected);
        expect(palette.getHct(99.0).toInt(), expected);
        expect(palette.getHct(99.001), Hct.from(110, 80, 99.001));
        expect(palette.tone(99), expected);
      }
    }
  });

  test('palette value equality survives tone cache population', () {
    final first = TonalPalette.fromInt(0xff123456);
    final second = TonalPalette.fromHct(Hct.fromInt(0xff123456));
    expect(first.keyColor.toInt(), 0xff123456);
    final core = CorePalettes(first, second, first, second, first);
    final equivalent = CorePalettes(second, first, second, first, second);
    final cache = {core: 'seed'};
    first.tone(99);
    expect(cache[equivalent], 'seed');
    expect(
        core,
        isNot(CorePalettes(
            first, second, first, second, TonalPalette.fromInt(0))));
  });
  test('tones of blue', () async {
    final hct = Hct.fromInt(0xff0000ff);
    final tones = TonalPalette.fromHueAndChroma(hct.hue, hct.chroma);

    expect(tones.tone(0), 0xff000000);
    expect(tones.tone(10), 0xff00006e);
    expect(tones.tone(20), 0xff0001ac);
    expect(tones.tone(30), 0xff0000ef);
    expect(tones.tone(40), 0xff343dff);
    expect(tones.tone(50), 0xff5a64ff);
    expect(tones.tone(60), 0xff7c84ff);
    expect(tones.tone(70), 0xff9da3ff);
    expect(tones.tone(80), 0xffbec2ff);
    expect(tones.tone(90), 0xffe0e0ff);
    expect(tones.tone(95), 0xfff1efff);
    expect(tones.tone(99), 0xfffffbff);
    expect(tones.tone(100), 0xffffffff);

    expect(tones.tone(3), 0xff00003c);
  });

  group('KeyColor', () {
    test('exact chroma is available', () {
      // Requested chroma is exactly achievable at a certain tone.
      final palette = TonalPalette.fromHueAndChroma(50.0, 60.0);
      final result = palette.keyColor;

      expect(result.hue, closeTo(50.0, 10.0));
      expect(result.chroma, closeTo(60.0, 0.5));
      // Tone might vary, but should be within the range from 0 to 100.
      expect(result.tone, greaterThan(0));
      expect(result.tone, lessThan(100));
    });

    test('requesting unusually high chroma', () {
      // Requested chroma is above what is achievable. For Hue 149, chroma peak is 89.6 at Tone 87.9.
      // The result key color's chroma should be close to the chroma peak.
      final palette = TonalPalette.fromHueAndChroma(149.0, 200.0);
      final result = palette.keyColor;

      expect(result.hue, closeTo(149.0, 10.0));
      expect(result.chroma, greaterThan(89.0));
      // Tone might vary, but should be within the range from 0 to 100.
      expect(result.tone, greaterThan(0));
      expect(result.tone, lessThan(100));
    });

    test('requesting unusually low chroma', () {
      // By definition, the key color should be the first tone, starting from Tone 50, matching the
      // given hue and chroma. When requesting a very low chroma, the result should be close to Tone
      // 50, since most tones can produce a low chroma.
      final palette = TonalPalette.fromHueAndChroma(50.0, 3.0);
      final result = palette.keyColor;

      // Higher error tolerance for hue when the requested chroma is unusually low.
      expect(result.hue, closeTo(50.0, 10.0));
      expect(result.chroma, closeTo(3.0, 0.5));
      expect(result.tone, closeTo(50.0, 0.5));
    });
  });
}
