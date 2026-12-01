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

import 'package:m3_color_utilities/quantize/quantizer_wsmeans.dart';
import 'package:m3_color_utilities/quantize/src/point_provider.dart';
import 'package:m3_color_utilities/quantize/src/point_provider_lab.dart';
import 'package:test/test.dart';

const red = 0xffff0000;
const green = 0xff00ff00;
const blue = 0xff0000ff;
const maxColors = 256;

class _LabProvider implements PointProvider {
  static const _lab = PointProviderLab();

  @override
  List<double> fromInt(int argb) => _lab.fromInt(argb);

  @override
  int toInt(List<double> point) => _lab.toInt(point);

  @override
  double distance(List<double> first, List<double> second) =>
      _lab.distance(first, second);
}

void main() {
  test('merges cluster populations when centroids share an ARGB value', () {
    const pixels = [red, 0x80ff0000];
    for (final provider in [const PointProviderLab(), _LabProvider()]) {
      final result = QuantizerWsmeans.quantize(pixels, 2,
          startingClusters: pixels,
          pointProvider: provider,
          returnInputPixelToClusterPixel: true);
      expect(result.inputPixelToClusterPixel, {red: red, 0x80ff0000: red});
      expect(result.colorToCount, {
        red: result.inputPixelToClusterPixel.values
            .where((argb) => argb == red)
            .length
      });
    }
  });

  test('maps non-opaque inputs with and without starting clusters', () {
    for (final seeds in [
      <int>[],
      [red, green]
    ]) {
      final result = QuantizerWsmeans.quantize([0x00ff0000, green, red], 2,
          startingClusters: seeds, returnInputPixelToClusterPixel: true);
      expect(result.colorToCount, {red: 2, green: 1});
      expect(result.inputPixelToClusterPixel,
          {0x00ff0000: red, green: green, red: red});
    }
  });
  test('1Rando', () {
    final result = QuantizerWsmeans.quantize(<int>[0xff141216], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(0xff141216));
  });

  test('1R', () {
    final result = QuantizerWsmeans.quantize(<int>[red], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
  });
  test('1R', () {
    final result = QuantizerWsmeans.quantize(<int>[red], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(red));
  });
  test('1G', () {
    final result = QuantizerWsmeans.quantize(<int>[green], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(green));
  });
  test('1B', () {
    final result = QuantizerWsmeans.quantize(<int>[blue], maxColors);
    final colors = result.colorToCount.keys.toList();
    expect(colors, hasLength(1));
    expect(colors[0], equals(blue));
  });

  test('5B', () {
    final result = QuantizerWsmeans.quantize(<int>[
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
}
