import 'dart:math' as math;

import '../models/analysis_result.dart';
import 'crack_time_estimator.dart';
import 'entropy_calculator.dart';
import 'pattern_checker.dart';
import 'strength_level.dart';
import 'tip_generator.dart';

/// Combines every part of the engine into one result.
class PasswordAnalyzer {
  PasswordAnalyzer._();

  static AnalysisResult analyze(String password) {
    if (password.isEmpty) return AnalysisResult.empty();

    final rawBits = EntropyCalculator.rawEntropy(password);
    final patterns = PatternChecker.check(password);
    final bits = math.min(patterns.bits, rawBits);

    return AnalysisResult(
      length: EntropyCalculator.length(password),
      poolSize: EntropyCalculator.poolSize(password),
      rawBits: rawBits,
      bits: bits,
      level: StrengthLevel.fromBits(bits),
      times: CrackTimeEstimator.estimateAll(bits),
      tips: TipGenerator.generate(
        password: password,
        patterns: patterns,
        bits: bits,
      ),
    );
  }
}
