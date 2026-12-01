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

import 'package:m3_color_utilities/quantize/quantizer_wu.dart';
import 'package:test/test.dart';

const red = 0xffff0000;
const green = 0xff00ff00;
const blue = 0xff0000ff;
const maxColors = 256;

void main() {
  test('splits populations with channel sums whose squares exceed int32', () {
    final pixels = [...List.filled(200, red), ...List.filled(200, green)];
    expect(QuantizerWu().quantize(pixels, 2).colorToCount.keys,
        unorderedEquals([green, red]));
  });
  test('1R', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[red], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
  });
  test('1Rando', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[0xff141216], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(0xff141216));
  });
  test('1R', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[red], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(red));
  });
  test('1G', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[green], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(green));
  });
  test('1B', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[blue], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(blue));
  });

  test('5B', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[
      blue,
      blue,
      blue,
      blue,
      blue,
    ], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(blue));
  });

  test('2R 3G', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[
      red,
      red,
      green,
      green,
      green,
    ], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(Set.of(colors), hasLength(2));
    expect(colors[0], green);
    expect(colors[1], red);
  });

  test('1R 1G 1B', () {
    final wu = QuantizerWu();
    final result = wu.quantize(<int>[red, green, blue], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(Set.of(colors), hasLength(3));
    expect(colors[0], blue);
    expect(colors[1], red);
    expect(colors[2], green);
  });

  test('clears prior state when reused on empty or nonpositive input', () {
    final wu = QuantizerWu();
    expect(wu.quantize(<int>[red], 1).colorToCount, equals({red: 1}));
    expect(wu.quantize(<int>[], 1).colorToCount, isEmpty);
    expect(wu.createResult(1), isEmpty);

    expect(wu.quantize(<int>[green], 1).colorToCount, equals({green: 1}));
    expect(wu.quantize(<int>[green], 0).colorToCount, isEmpty);
    expect(wu.createResult(1), isEmpty);
  });
}
