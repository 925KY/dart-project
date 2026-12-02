/// Strength levels and how many of the four meter bars each one fills.
enum StrengthLevel {
  none('', 0),
  veryWeak('Very weak', 1),
  weak('Weak', 1),
  fair('Fair', 2),
  strong('Strong', 3),
  veryStrong('Very strong', 4);

  const StrengthLevel(this.label, this.bars);

  /// Text shown next to the meter.
  final String label;

  /// Number of filled bars, from 0 to 4.
  final int bars;

  /// Maps an effective entropy (in bits) to a level.
  static StrengthLevel fromBits(double bits) {
    if (bits < 28) return StrengthLevel.veryWeak;
    if (bits < 36) return StrengthLevel.weak;
    if (bits < 60) return StrengthLevel.fair;
    if (bits < 80) return StrengthLevel.strong;
    return StrengthLevel.veryStrong;
  }
}
