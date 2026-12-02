import 'pattern_checker.dart';

/// Tips that change with the password.
class TipGenerator {
  TipGenerator._();

  static List<String> generate({
    required String password,
    required PatternResult patterns,
    required double bits,
  }) {
    final tips = <String>[];
    final length = password.runes.length;

    if (length < 12) {
      tips.add('Use at least 12 characters. Every extra character multiplies '
          'the number of guesses.');
    }

    if (length < 16 && bits < 80) {
      final missing = <String>[];
      if (!RegExp(r'[a-z]').hasMatch(password)) missing.add('lowercase letters');
      if (!RegExp(r'[A-Z]').hasMatch(password)) missing.add('capital letters');
      if (!RegExp(r'[0-9]').hasMatch(password)) missing.add('digits');
      if (!RegExp(r'[^a-zA-Z0-9]').hasMatch(password)) missing.add('symbols');
      if (missing.isNotEmpty) {
        tips.add('Add ${missing.join(', ')} to widen the character pool.');
      }
    }

    if (patterns.has(PatternType.word)) {
      tips.add('Avoid dictionary words, even with swaps like @ for a. '
          'Attackers try them first.');
    }
    if (patterns.has(PatternType.year)) {
      tips.add('Leave out years and dates. They are among the first things '
          'guessed.');
    }
    if (patterns.has(PatternType.sequence)) {
      tips.add('Avoid runs such as abc, 987 or qwerty.');
    }
    if (patterns.has(PatternType.repeat)) {
      tips.add('Avoid repeated characters such as aaaa.');
    }

    if (tips.isEmpty) {
      tips.add('Looks solid. Use a different password for every account and '
          'keep them in a password manager.');
    }

    return tips.take(5).toList();
  }
}
