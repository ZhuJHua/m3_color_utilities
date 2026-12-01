import '../dynamiccolor/color_spec.dart';
import '../dynamiccolor/dynamic_scheme.dart';
import '../dynamiccolor/variant.dart';
import '../hct/hct.dart';

class SchemeCmf extends DynamicScheme {
  SchemeCmf(
      {required Hct sourceColorHct,
      required bool isDark,
      double contrastLevel = 0.0,
      SpecVersion specVersion = SpecVersion.spec2026,
      Platform platform = Platform.phone})
      : this.fromSourceColors(
            sourceColorHctList: [sourceColorHct],
            isDark: isDark,
            contrastLevel: contrastLevel,
            platform: platform,
            specVersion: specVersion);
  SchemeCmf.fromSourceColors(
      {required List<Hct> super.sourceColorHctList,
      required super.isDark,
      super.contrastLevel,
      SpecVersion specVersion = SpecVersion.spec2026,
      super.platform})
      : super(variant: Variant.cmf, specVersion: _require2026(specVersion));
  static SpecVersion _require2026(SpecVersion version) {
    if (version != SpecVersion.spec2026) {
      throw ArgumentError.value(
          version, 'specVersion', 'SchemeCmf requires spec2026');
    }
    return version;
  }

  static double getErrorHue(double primaryHue, double tertiaryHue) {
    if (primaryHue <= 8) {
      return tertiaryHue <= 24 ? 28 : (tertiaryHue <= 32 ? 16 : 20);
    } else if (primaryHue <= 16) {
      return tertiaryHue <= 24 ? 32 : (tertiaryHue <= 32 ? 20 : 24);
    } else if (primaryHue <= 20) {
      return tertiaryHue <= 28 ? 32 : (tertiaryHue <= 32 ? 24 : 28);
    } else if (primaryHue <= 28) {
      return tertiaryHue <= 24 ? 32 : 16;
    } else if (primaryHue <= 32) {
      return tertiaryHue <= 20 ? 24 : (tertiaryHue <= 28 ? 16 : 20);
    } else if (primaryHue <= 40) {
      return (tertiaryHue > 20 && tertiaryHue <= 28) ? 16 : 24;
    } else if (primaryHue <= 152) {
      return (tertiaryHue > 24 && tertiaryHue <= 36) ? 20 : 32;
    } else if (primaryHue <= 272) {
      return (tertiaryHue > 20 && tertiaryHue <= 28) ? 16 : 24;
    } else {
      return (tertiaryHue > 12 && tertiaryHue <= 28) ? 32 : 16;
    }
  }
}
