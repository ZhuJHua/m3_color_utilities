// Copyright 2022 Google LLC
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
import 'package:m3_color_utilities/m3_color_utilities.dart';
import 'package:test/test.dart';

void main() {
  test('reachable tones meet the requested contrast in either direction', () {
    expect(Contrast.ratioOfYs(0, 100), 21);
    expect(Contrast.ratioOfYs(100, 0), 21);
    for (final ratio in [
      Contrast.ratio30,
      Contrast.ratio45,
      Contrast.ratio70
    ]) {
      expect(Contrast.ratioOfTones(15, Contrast.lighter(15, ratio)!),
          greaterThanOrEqualTo(ratio));
      expect(Contrast.ratioOfTones(90, Contrast.darker(90, ratio)!),
          greaterThanOrEqualTo(ratio));
    }
  });
  test('ratioOfTones_outOfBoundsInput', () {
    expect(21.0, closeTo(Contrast.ratioOfTones(-10.0, 110.0), 0.001));
  });

  test('lighter_impossibleRatioErrors', () {
    expect(Contrast.lighter(90.0, 10.0), isNull);
  });

  test('lighter_outOfBoundsInputAboveErrors', () {
    expect(Contrast.lighter(110.0, 2.0), isNull);
  });

  test('lighter_outOfBoundsInputBelowErrors', () {
    expect(Contrast.lighter(-10.0, 2.0), isNull);
  });

  test('lighterUnsafe_returnsMaxTone', () {
    expect(100, closeTo(Contrast.lighterUnsafe(100.0, 2.0), 0.001));
  });

  test('darker_impossibleRatioErrors', () {
    expect(Contrast.darker(10.0, 20.0), isNull);
  });

  test('darker_outOfBoundsInputAboveErrors', () {
    expect(Contrast.darker(110.0, 2.0), isNull);
  });

  test('darker_outOfBoundsInputBelowErrors', () {
    expect(Contrast.darker(-10.0, 2.0), isNull);
  });

  test('darkerUnsafe_returnsMinTone', () {
    expect(0.0, closeTo(Contrast.darkerUnsafe(0.0, 2.0), 0.001));
  });
}
