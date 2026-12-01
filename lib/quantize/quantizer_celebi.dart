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

import 'quantizer.dart';
import 'quantizer_wsmeans.dart';
import 'quantizer_wu.dart';
import 'src/point_provider_lab.dart';

class QuantizerCelebi implements Quantizer {
  @override
  QuantizerResult quantize(
    List<int> pixels,
    int maxColors, {
    bool returnInputPixelToClusterPixel = false,
  }) {
    if (pixels.isEmpty || maxColors <= 0) return const QuantizerResult({});
    final wu = QuantizerWu();
    final wuResult = wu.quantize(pixels, maxColors);
    final wsmeansResult = QuantizerWsmeans.quantize(
      pixels,
      maxColors,
      startingClusters: wuResult.colorToCount.keys.toList(),
      pointProvider: const PointProviderLab(),
      returnInputPixelToClusterPixel: returnInputPixelToClusterPixel,
    );
    return wsmeansResult;
  }
}
