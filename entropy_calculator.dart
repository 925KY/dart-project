import 'dart:math' as math;

/// Character pool and raw entropy: E = L x log2(N).
class EntropyCalculator {
  EntropyCalculator._();

  static const int lowerPool = 26;
  static const int upperPool = 26;
  static const int digitPool = 10;
  static const int symbolPool = 32;

  static double log2(double x) => math.log(x) / math.ln2;

  /// Size of the character pool the password draws from.
  static int poolSize(String password) {
    var lower = false;
    var upper = false;
    var digit = false;
    var symbol = false;
    for (final c in password.runes) {
      if (c >= 97 && c <= 122) {
        lower = true;
      } else if (c >= 65 && c <= 90) {
        upper = true;
      } else if (c >= 48 && c <= 57) {
        digit = true;
      } else {
        symbol = true;
      }
    }
    return (lower ? lowerPool : 0) +
        (upper ? upperPool : 0) +
        (digit ? digitPool : 0) +
        (symbol ? symbolPool : 0);
  }

  /// Number of characters (code points) in the password.
  static int length(String password) => password.runes.length;

  /// Bits needed to pick one character from the pool.
  static double bitsPerChar(int pool) => pool <= 1 ? 0 : log2(pool.toDouble());

  /// Raw entropy in bits, ignoring any patterns.
  static double rawEntropy(String password) {
    return length(password) * bitsPerChar(poolSize(password));
  }
}
