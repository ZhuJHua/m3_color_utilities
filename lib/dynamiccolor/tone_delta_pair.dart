import 'dynamic_color.dart';

enum TonePolarity {
  darker,
  lighter,
  relativeDarker,
  relativeLighter,
  @Deprecated('Use DeltaConstraint.nearer instead.')
  nearer,
  @Deprecated('Use DeltaConstraint.farther instead.')
  farther
}

enum DeltaConstraint { exact, nearer, farther }

final class ToneDeltaPair {
  final DynamicColor roleA, roleB;
  final double delta;
  final TonePolarity polarity;
  final bool stayTogether;
  final DeltaConstraint constraint;
  const ToneDeltaPair(this.roleA, this.roleB, this.delta, this.polarity,
      {this.stayTogether = true, this.constraint = DeltaConstraint.exact});
}
