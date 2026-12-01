import 'color_spec.dart';
import 'color_spec_2021.dart';
import 'color_spec_2025.dart';
import 'color_spec_2026.dart';

abstract final class ColorSpecs {
  static final ColorSpec spec2021 = ColorSpec2021();
  static final ColorSpec spec2025 = ColorSpec2025();
  static final ColorSpec spec2026 = ColorSpec2026();
  static ColorSpec get(SpecVersion specVersion) => switch (specVersion) {
        SpecVersion.spec2021 => spec2021,
        SpecVersion.spec2025 => spec2025,
        SpecVersion.spec2026 => spec2026,
      };
}
