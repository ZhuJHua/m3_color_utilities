import '../utils/math_utils.dart';

final class ContrastCurve {
  final double low, normal, medium, high;
  const ContrastCurve(this.low, this.normal, this.medium, this.high);
  double get(double contrastLevel) {
    if (contrastLevel <= -1) return low;
    if (contrastLevel < 0) {
      return MathUtils.lerp(low, normal, contrastLevel + 1);
    }
    if (contrastLevel < 0.5) {
      return MathUtils.lerp(normal, medium, contrastLevel * 2);
    }
    if (contrastLevel < 1) {
      return MathUtils.lerp(medium, high, (contrastLevel - 0.5) * 2);
    }
    return high;
  }
}
