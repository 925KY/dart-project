import 'entropy_calculator.dart';
import 'word_list.dart';

enum PatternType { word, year, sequence, repeat }

/// One predictable part of a password and what it costs to guess.
class PatternMatch {
  const PatternMatch({
    required this.type,
    required this.text,
    required this.length,
    required this.bits,
  });

  final PatternType type;
  final String text;
  final int length;
  final double bits;
}

/// Effective entropy plus the patterns that were found.
class PatternResult {
  const PatternResult({required this.bits, required this.matches});

  final double bits;
  final List<PatternMatch> matches;

  bool has(PatternType type) => matches.any((m) => m.type == type);
}

/// Finds words, years, runs and repeats, then charges each part what an
/// attacker would pay to guess it. The cheapest way to split the password
/// into parts is found with dynamic programming.
class PatternChecker {
  PatternChecker._();

  static const double wordBits = 13.3;
  static const double yearBits = 7.6;
  static const int minWordLength = 4;
  static const int maxWordLength = 14;

  static const Map<String, String> _leet = {
    '@': 'a',
    '4': 'a',
    '8': 'b',
    '3': 'e',
    '6': 'g',
    '!': 'i',
    '0': 'o',
    '\$': 's',
    '5': 's',
    '7': 't',
    '+': 't',
  };

  static const List<String> _sequences = [
    'abcdefghijklmnopqrstuvwxyz',
    '0123456789',
    'qwertyuiop',
    'asdfghjkl',
    'zxcvbnm',
  ];

  static final RegExp _yearPattern = RegExp(r'^(19|20)[0-9]{2}$');

  static PatternResult check(String password) {
    final chars = password.runes.toList();
    final n = chars.length;
    if (n == 0) return const PatternResult(bits: 0, matches: []);

    final charBits =
        EntropyCalculator.bitsPerChar(EntropyCalculator.poolSize(password));

    final cost = List<double>.filled(n + 1, double.infinity);
    final prev = List<int>.filled(n + 1, -1);
    final via = List<PatternMatch?>.filled(n + 1, null);
    cost[0] = 0;

    for (var i = 0; i < n; i++) {
      final base = cost[i];

      if (base + charBits < cost[i + 1]) {
        cost[i + 1] = base + charBits;
        prev[i + 1] = i;
        via[i + 1] = null;
      }

      for (final m in _matchesAt(chars, i, charBits)) {
        final end = i + m.length;
        if (base + m.bits < cost[end]) {
          cost[end] = base + m.bits;
          prev[end] = i;
          via[end] = m;
        }
      }
    }

    final found = <PatternMatch>[];
    var at = n;
    while (at > 0) {
      final m = via[at];
      if (m != null) found.add(m);
      at = prev[at];
    }

    return PatternResult(bits: cost[n], matches: found.reversed.toList());
  }

  static List<PatternMatch> _matchesAt(
      List<int> chars, int i, double charBits) {
    final out = <PatternMatch>[];
    final n = chars.length;

    // Year from 1900 to 2099.
    if (i + 4 <= n) {
      final s = String.fromCharCodes(chars.sublist(i, i + 4));
      if (_yearPattern.hasMatch(s)) {
        out.add(PatternMatch(
            type: PatternType.year, text: s, length: 4, bits: yearBits));
      }
    }

    // Dictionary word, also in l33t speak.
    for (var len = minWordLength; len <= maxWordLength && i + len <= n; len++) {
      final slice = chars.sublist(i, i + len);
      final original = String.fromCharCodes(slice);
      final hasCapital = original != original.toLowerCase();
      for (final oneAs in const ['i', 'l']) {
        var leet = false;
        final buffer = StringBuffer();
        for (final c in slice) {
          final ch = String.fromCharCode(c).toLowerCase();
          if (ch == '1') {
            buffer.write(oneAs);
            leet = true;
          } else if (_leet.containsKey(ch)) {
            buffer.write(_leet[ch]);
            leet = true;
          } else {
            buffer.write(ch);
          }
        }
        if (commonWords.contains(buffer.toString())) {
          out.add(PatternMatch(
            type: PatternType.word,
            text: original,
            length: len,
            bits: wordBits + (hasCapital ? 1 : 0) + (leet ? 1 : 0),
          ));
          break;
        }
      }
    }

    // Run on the alphabet, the digits or the keyboard, going up or down.
    for (var len = 3; i + len <= n; len++) {
      final text = String.fromCharCodes(chars.sublist(i, i + len));
      if (!_isSequence(text.toLowerCase())) break;
      out.add(PatternMatch(
        type: PatternType.sequence,
        text: text,
        length: len,
        bits: charBits + 1 + EntropyCalculator.log2(len.toDouble()),
      ));
    }

    // Repeated character.
    var run = 1;
    while (i + run < n && chars[i + run] == chars[i]) {
      run++;
    }
    for (var len = 3; len <= run; len++) {
      out.add(PatternMatch(
        type: PatternType.repeat,
        text: String.fromCharCodes(chars.sublist(i, i + len)),
        length: len,
        bits: charBits + EntropyCalculator.log2(len.toDouble()),
      ));
    }

    return out;
  }

  static bool _isSequence(String s) {
    for (final seq in _sequences) {
      if (seq.contains(s)) return true;
      if (seq.split('').reversed.join().contains(s)) return true;
    }
    return false;
  }
}
