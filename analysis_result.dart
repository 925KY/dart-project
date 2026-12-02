import '../engine/crack_time_estimator.dart';
import '../engine/strength_level.dart';

/// Everything the screen needs to show for one password.
class AnalysisResult {
  const AnalysisResult({
    required this.length,
    required this.poolSize,
    required this.rawBits,
    required this.bits,
    required this.level,
    required this.times,
    required this.tips,
  });

  /// Result shown before anything is typed.
  factory AnalysisResult.empty() => AnalysisResult(
        length: 0,
        poolSize: 0,
        rawBits: 0,
        bits: 0,
        level: StrengthLevel.none,
        times: CrackTimeEstimator.estimateAll(0),
        tips: const ['Type a password to see how strong it is.'],
      );

  final int length;
  final int poolSize;

  /// Entropy from length and pool only.
  final double rawBits;

  /// Effective entropy after pattern penalties.
  final double bits;

  final StrengthLevel level;
  final List<CrackTime> times;
  final List<String> tips;

  bool get isEmpty => length == 0;
}
