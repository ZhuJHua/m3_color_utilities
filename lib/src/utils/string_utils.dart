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

abstract final class StringUtils {
  /// Formats uppercase RRGGBB with an optional leading hash, discarding alpha.
  static String hexFromArgb(int argb, {bool leadingHashSign = true}) {
    final rgb =
        (argb & 0xffffff).toRadixString(16).padLeft(6, '0').toUpperCase();
    return leadingHashSign ? '#$rgb' : rgb;
  }

  static final _hex =
      RegExp(r'^(?:[0-9a-fA-F]{3}|[0-9a-fA-F]{6}|[0-9a-fA-F]{8})$');

  /// Parses RGB, RRGGBB, or AARRGGBB with an optional leading hash.
  /// Like the TypeScript parser, returns opaque ARGB regardless of input alpha.
  /// Returns null for malformed input.
  static int? argbFromHex(String hex) {
    var digits = hex.startsWith('#') ? hex.substring(1) : hex;
    if (!_hex.hasMatch(digits)) return null;
    if (digits.length == 3) {
      digits = digits.split('').map((digit) => '$digit$digit').join();
    }
    return 0xff000000 | (int.parse(digits, radix: 16) & 0xffffff);
  }
}
