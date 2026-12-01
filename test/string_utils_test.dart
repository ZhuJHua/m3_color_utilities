import 'package:m3_color_utilities/m3_color_utilities.dart';
import 'package:test/test.dart';

void main() {
  test('formats six uppercase RGB digits independently of alpha', () {
    expect(StringUtils.hexFromArgb(0x1201ab00), '#01AB00');
    expect(StringUtils.hexFromArgb(-1, leadingHashSign: false), 'FFFFFF');
  });

  test('parses short RGB, full RGB and alpha-prefixed RGB as opaque', () {
    for (final hex in ['#0aF', '00aaff', '#0000AAFF', 'ff00aAfF']) {
      expect(StringUtils.argbFromHex(hex), 0xff00aaff);
    }
  });

  test('rejects malformed digits, lengths, signs and misplaced hashes', () {
    for (final hex in [
      '',
      '#',
      '12',
      '1234',
      '1234567',
      'GG00FF',
      '#a#b',
      '##123',
      '-12',
      ' 123',
      '123\n',
      '0x123456'
    ]) {
      expect(StringUtils.argbFromHex(hex), isNull, reason: hex);
    }
  });
}
