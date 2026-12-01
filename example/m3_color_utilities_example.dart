import 'package:m3_color_utilities/m3_color_utilities.dart';

void main() {
  final primarySeed = Hct.fromInt(0xFF4285F4);
  final accentSeed = Hct.fromInt(0xFFFFB300);

  // Material 3 Expressive (2025 spec)
  final expressive = SchemeExpressive(
    sourceColorHct: primarySeed,
    isDark: false,
    specVersion: SpecVersion.spec2025,
    platform: Platform.phone,
  );
  print(
    'Expressive 2025 -> '
    'primary=${StringUtils.hexFromArgb(expressive.primary)}, '
    'primaryDim=${StringUtils.hexFromArgb(expressive.primaryDim!)}',
  );

  // Material 2026 CMF (multi-source)
  final cmf = SchemeCmf.fromSourceColors(
    sourceColorHctList: [primarySeed, accentSeed],
    isDark: true,
  );
  print(
    'CMF 2026 -> '
    'primary=${StringUtils.hexFromArgb(cmf.primary)}, '
    'tertiary=${StringUtils.hexFromArgb(cmf.tertiary)}, '
    'error=${StringUtils.hexFromArgb(cmf.error)}',
  );

  // Classic 2021 spec (*Dim roles are null)
  final classic = SchemeTonalSpot(
    sourceColorHct: primarySeed,
    isDark: false,
    specVersion: SpecVersion.spec2021,
  );
  print(
    'TonalSpot 2021 -> '
    'primary=${StringUtils.hexFromArgb(classic.primary)}, '
    'primaryDim=${classic.primaryDim}',
  );

  // Quantize & Score
  final pixels = [
    ...List.filled(60, 0xFF4285F4),
    ...List.filled(40, 0xFFFFB300),
  ];
  final quant = QuantizerCelebi().quantize(pixels, 16);
  final ranked = Score.score(quant.colorToCount);
  print(
    'Scored seeds -> ${ranked.map(StringUtils.hexFromArgb).join(', ')}',
  );
}
