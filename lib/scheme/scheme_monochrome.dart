import '../dynamiccolor/color_spec.dart';
import '../dynamiccolor/dynamic_scheme.dart';
import '../dynamiccolor/variant.dart';
import '../hct/hct.dart';

class SchemeMonochrome extends DynamicScheme {
  SchemeMonochrome(
      {required Hct sourceColorHct,
      required bool isDark,
      double contrastLevel = 0.0,
      SpecVersion specVersion = SpecVersion.spec2021,
      Platform platform = Platform.phone})
      : this.fromSourceColors(
            sourceColorHctList: [sourceColorHct],
            isDark: isDark,
            contrastLevel: contrastLevel,
            platform: platform,
            specVersion: specVersion);
  SchemeMonochrome.fromSourceColors(
      {required List<Hct> super.sourceColorHctList,
      required super.isDark,
      super.contrastLevel,
      super.specVersion,
      super.platform})
      : super(variant: Variant.monochrome);
}
