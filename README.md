# CrackClock

A one-page app that shows how strong a password is, how long it would take to crack, and how to improve it.

CSCI410 Mobile Application, Project 1, by Karim Nabha and Ali Janbein.

[Screenshot: the app with a strong password]   [Screenshot: the app with a weak password]

## What it does

As you type, CrackClock shows:

- **Strength meter**: four bars plus the level in words (Very weak, Weak, Fair, Strong, Very strong).
- **Entropy** in bits, with the length and character pool.
- **Time to crack** at four attack speeds.
- **Tips** that change with the password.

Everything runs on the device. The password is never stored or sent anywhere, and the app uses no database and no internet.

## How it works

The whole app is written in **Flutter and Dart**. The interface and the calculation engine live in the same project, and the engine is plain Dart, so the app runs on Android, iOS, web and desktop.

```
HomeScreen  --estimate(password)-->  EngineService  -->  PasswordAnalyzer
            <------ AnalysisResult (bits, level, times, tips) ------
```

### Entropy

`E = L × log2(N)`, where L is the length and N is the character pool: 26 lowercase, 26 uppercase, 10 digits and 32 symbols.

### Pattern penalties

Attackers try common patterns first, so the engine charges each part of the password what it costs to guess:

| Pattern | Example | Cost |
| --- | --- | --- |
| Dictionary word (also in l33t, like P@ssw0rd) | summer | about 13.3 bits (+1 for capitals, +1 for l33t) |
| Year from 1900 to 2099 | 2024 | about 7.6 bits |
| Run on the alphabet, digits or keyboard | abc, 987, qwerty | one character + 1 bit + log2(length) |
| Repeated character | aaaa | one character + log2(length) |
| Any other character | | log2(N) |

The password is split into parts in the cheapest possible way. The score is the smaller of this total and the raw entropy. For example, summer2024 has 51.7 raw bits but scores 20.9.

### Crack time

`T = 2^E / (2 × R)`. On average, an attacker finds the password halfway through all guesses.

| Attack | Guessing rate R |
| --- | --- |
| Online, throttled | 100 per hour |
| Online, 10/sec | 10 per second |
| Offline, slow hash | 10,000 per second |
| Offline, GPU | 10 billion per second |

### Strength levels

| Effective entropy | Level | Bars |
| --- | --- | --- |
| under 28 bits | Very weak | 1 |
| 28 to 35 bits | Weak | 1 |
| 36 to 59 bits | Fair | 2 |
| 60 to 79 bits | Strong | 3 |
| 80 bits or more | Very strong | 4 |

## Running it in Visual Studio Code

You need the Flutter SDK and VS Code with the **Flutter** extension (it installs the Dart extension too). Run `flutter doctor` once to check your setup.

1. Put this repository in a folder named `crackclock` and open that folder in VS Code.
2. Rename `_gitignore` to `.gitignore`.
3. Open a terminal in VS Code and generate the platform folders around the existing code:
   ```
   flutter create --org com.crackclock .
   ```
   This adds `android/`, `ios/`, `web/` and so on, and does not overwrite the files already here.
4. Get the packages:
   ```
   flutter pub get
   ```
5. Pick a device at the bottom right of VS Code (an Android emulator, a phone with USB debugging, Chrome or Windows) and press **F5**, or run:
   ```
   flutter run
   ```
6. Run the tests:
   ```
   flutter test
   ```

## Project structure

| File | What it does | Written by |
| --- | --- | --- |
| `lib/engine/entropy_calculator.dart` | Character pool and raw entropy | Karim |
| `lib/engine/pattern_checker.dart` | Words, years, runs, repeats and effective entropy | Karim |
| `lib/engine/word_list.dart` | Common words that attackers try first | Karim |
| `lib/engine/crack_time_estimator.dart` | Crack time per attack speed | Karim |
| `lib/engine/strength_level.dart` | Levels and meter bars | Karim |
| `lib/engine/tip_generator.dart` | Tips for the current password | Karim |
| `lib/engine/password_analyzer.dart` | Combines everything into one result | Karim |
| `lib/main.dart` | App entry and dark theme | Ali |
| `lib/screens/home_screen.dart` | The single page | Ali |
| `lib/services/engine_service.dart` | Gateway from the screen to the engine | Ali |
| `lib/models/analysis_result.dart` | Holds the engine's result | Ali |
| `lib/widgets/*.dart` | Meter, entropy, crack-time table, tips | Ali |
| `lib/theme/app_colors.dart` | Colours | Ali |
| `test/engine_test.dart` | Tests for the engine | Karim |
| `test/widget_test.dart` | Test for the screen | Ali |

## Team workflow

- `main` holds only working builds; `dev` is where both halves meet; each feature has its own `feature/*` branch.
- Each pull request into `dev` is reviewed by the other member.
- The final version is tagged `v1.0`, with the APK attached as a release.
