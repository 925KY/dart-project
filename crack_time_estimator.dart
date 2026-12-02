import 'dart:math' as math;

/// One way an attacker can guess passwords.
class AttackScenario {
  const AttackScenario(this.name, this.rateText, this.guessesPerSecond);

  final String name;
  final String rateText;
  final double guessesPerSecond;
}

/// The estimated time to crack for one attack.
class CrackTime {
  const CrackTime({
    required this.attack,
    required this.seconds,
    required this.text,
  });

  final AttackScenario attack;
  final double seconds;
  final String text;
}

/// Crack time: T = 2^E / (2 x R). On average the attacker finds the
/// password halfway through all the guesses.
class CrackTimeEstimator {
  CrackTimeEstimator._();

  static const List<AttackScenario> attacks = [
    AttackScenario('Online, throttled', '100 per hour', 100 / 3600),
    AttackScenario('Online, 10/sec', '10 per second', 10),
    AttackScenario('Offline, slow hash', '10,000 per second', 10000),
    AttackScenario('Offline, GPU', '10 billion per second', 10e9),
  ];

  static const double _minute = 60;
  static const double _hour = 3600;
  static const double _day = 86400;
  static const double _year = 31557600;
  static const double _universeAgeYears = 1.38e10;

  static List<CrackTime> estimateAll(double bits) {
    return attacks.map((a) {
      final s = seconds(bits, a.guessesPerSecond);
      return CrackTime(attack: a, seconds: s, text: format(s));
    }).toList();
  }

  static double seconds(double bits, double rate) {
    return math.pow(2, bits) / (2 * rate);
  }

  static String format(double s) {
    if (s.isNaN || s.isInfinite) return 'Longer than the universe has existed';
    if (s < 1) return 'Less than a second';
    if (s < _minute) return _unit(s, 'second');
    if (s < _hour) return _unit(s / _minute, 'minute');
    if (s < _day) return _unit(s / _hour, 'hour');
    if (s < _year) return _unit(s / _day, 'day');

    final years = s / _year;
    if (years >= _universeAgeYears) {
      return 'Longer than the universe has existed';
    }
    if (years < 1000) return _unit(years, 'year');
    if (years < 1e6) return '${_num(years / 1e3)} thousand years';
    if (years < 1e9) return '${_num(years / 1e6)} million years';
    return '${_num(years / 1e9)} billion years';
  }

  static String _unit(double v, String singular) {
    final shown = _num(v);
    return shown == '1' ? '1 $singular' : '$shown ${singular}s';
  }

  static String _num(double v) {
    if (v >= 10) return v.round().toString();
    final text = v.toStringAsFixed(1);
    return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
  }
}
