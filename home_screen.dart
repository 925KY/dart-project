import 'package:flutter/material.dart';

import '../models/analysis_result.dart';
import '../services/engine_service.dart';
import '../theme/app_colors.dart';
import '../widgets/crack_time_table.dart';
import '../widgets/entropy_card.dart';
import '../widgets/strength_meter.dart';
import '../widgets/tips_list.dart';

/// The single page of the app.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.service = const EngineService()});

  final EngineService service;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  AnalysisResult _result = AnalysisResult.empty();
  bool _hidden = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() => _result = widget.service.estimate(value));
  }

  void _clear() {
    _controller.clear();
    _onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Text('CrackClock',
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary)),
                const SizedBox(height: 4),
                const Text(
                  'How long would it take to crack your password?',
                  style: TextStyle(fontSize: 15, color: AppColors.textMuted),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _controller,
                  obscureText: _hidden,
                  autocorrect: false,
                  enableSuggestions: false,
                  onChanged: _onChanged,
                  style: const TextStyle(
                      fontSize: 18, color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Type a password',
                    hintStyle: const TextStyle(color: AppColors.textMuted),
                    filled: true,
                    fillColor: AppColors.panel,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: AppColors.panelBorder),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide:
                          const BorderSide(color: AppColors.panelBorder),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(
                          color: AppColors.accent, width: 2),
                    ),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_controller.text.isNotEmpty)
                          IconButton(
                            tooltip: 'Clear',
                            icon: const Icon(Icons.close,
                                color: AppColors.textMuted),
                            onPressed: _clear,
                          ),
                        IconButton(
                          tooltip: _hidden ? 'Show password' : 'Hide password',
                          icon: Icon(
                              _hidden
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              color: AppColors.textMuted),
                          onPressed: () => setState(() => _hidden = !_hidden),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                StrengthMeter(level: _result.level),
                const SizedBox(height: 20),
                EntropyCard(result: _result),
                const SizedBox(height: 14),
                CrackTimeTable(result: _result),
                const SizedBox(height: 14),
                TipsList(tips: _result.tips),
                const SizedBox(height: 20),
                const Text(
                  'Everything runs on this device. Your password is never '
                  'stored or sent anywhere.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
