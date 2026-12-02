import '../engine/password_analyzer.dart';
import '../models/analysis_result.dart';

/// Gateway between the screen and the engine. The engine is plain Dart,
/// so it runs on every platform and nothing leaves the device.
class EngineService {
  const EngineService();

  AnalysisResult estimate(String password) =>
      PasswordAnalyzer.analyze(password);
}
