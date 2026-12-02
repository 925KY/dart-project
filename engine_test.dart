import 'package:crackclock/engine/crack_time_estimator.dart';
import 'package:crackclock/engine/entropy_calculator.dart';
import 'package:crackclock/engine/password_analyzer.dart';
import 'package:crackclock/engine/pattern_checker.dart';
import 'package:crackclock/engine/strength_level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EntropyCalculator', () {
    test('pool size adds up the character classes', () {
      expect(EntropyCalculator.poolSize('abc'), 26);
      expect(EntropyCalculator.poolSize('abc1'), 36);
      expect(EntropyCalculator.poolSize('aB1!'), 94);
    });

    test('raw entropy of summer2024 is about 51.7 bits', () {
      expect(EntropyCalculator.rawEntropy('summer2024'), closeTo(51.7, 0.1));
    });
  });

  group('PatternChecker', () {
    test('summer2024 costs a word plus a year', () {
      final r = PatternChecker.check('summer2024');
      expect(r.bits, closeTo(20.9, 0.01));
      expect(r.has(PatternType.word), isTrue);
      expect(r.has(PatternType.year), isTrue);
    });

    test('l33t words are still found', () {
      final r = PatternChecker.check('P@ssw0rd');
      expect(r.has(PatternType.word), isTrue);
      expect(r.bits, closeTo(15.3, 0.01));
    });

    test('runs and repeats are found', () {
      expect(PatternChecker.check('qwerty').has(PatternType.sequence), isTrue);
      expect(PatternChecker.check('aaaa').has(PatternType.repeat), isTrue);
    });
  });

  group('PasswordAnalyzer', () {
    test('empty password gives the empty result', () {
      final r = PasswordAnalyzer.analyze('');
      expect(r.isEmpty, isTrue);
      expect(r.level, StrengthLevel.none);
    });

    test('score never exceeds raw entropy', () {
      final r = PasswordAnalyzer.analyze('aaaa');
      expect(r.bits, lessThanOrEqualTo(r.rawBits));
    });

    test('a long random password is very strong', () {
      final r = PasswordAnalyzer.analyze('k9#Vq2!zLm8@Xr4\$Tw');
      expect(r.level, StrengthLevel.veryStrong);
      expect(r.times.length, 4);
    });
  });

  group('CrackTimeEstimator', () {
    test('formats short and long times', () {
      expect(CrackTimeEstimator.format(0.5), 'Less than a second');
      expect(CrackTimeEstimator.format(1), '1 second');
      expect(CrackTimeEstimator.format(90), '1.5 minutes');
      expect(CrackTimeEstimator.format(double.infinity),
          'Longer than the universe has existed');
    });

    test('T = 2^E / (2R)', () {
      expect(CrackTimeEstimator.seconds(10, 1), 512);
    });
  });

  group('StrengthLevel', () {
    test('thresholds', () {
      expect(StrengthLevel.fromBits(10), StrengthLevel.veryWeak);
      expect(StrengthLevel.fromBits(30), StrengthLevel.weak);
      expect(StrengthLevel.fromBits(50), StrengthLevel.fair);
      expect(StrengthLevel.fromBits(70), StrengthLevel.strong);
      expect(StrengthLevel.fromBits(90), StrengthLevel.veryStrong);
    });
  });
}
