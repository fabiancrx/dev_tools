import 'package:dash_tools/common/app_logger.dart';
import 'package:dash_tools/common/app_settings.dart';
import 'package:flutter/foundation.dart';

import 'cron_expression.dart' as cron;

class CronExpressionController extends ChangeNotifier {
  static const sample = '*/5 * * * *';

  String _input = '';
  List<DateTime> _nextRuns = [];
  cron.CronSchedule? _schedule;
  cron.CronParseException? _error;
  bool _isReboot = false;

  String get input => _input;
  List<DateTime> get nextRuns => _nextRuns;
  cron.CronSchedule? get schedule => _schedule;

  /// Whether the input is `@reboot`, which has no [schedule] or [nextRuns].
  bool get isReboot => _isReboot;
  cron.CronParseException? get error => _error;

  CronExpressionController() {
    _compute();
  }

  void setInput(String value) {
    _input = value;
    if (AppSettings.instance.autoRun) _update();
  }

  void run() => _update();

  void _update() {
    _compute();
    notifyListeners();
  }

  void _compute() {
    _isReboot = cron.isReboot(_input);
    if (_input.trim().isEmpty || _isReboot) {
      _nextRuns = [];
      _schedule = null;
      _error = null;
      return;
    }
    try {
      _nextRuns = cron.nextRuns(_input, count: 10);
      _schedule = cron.parseSchedule(_input);
      _error = null;
    } on cron.CronParseException catch (e) {
      log.w('Invalid cron expression', error: e);
      _nextRuns = [];
      _schedule = null;
      _error = e;
    } catch (e, st) {
      log.e('Unexpected cron parse error', error: e, stackTrace: st);
      _nextRuns = [];
      _schedule = null;
      _error = const cron.CronInvalidException();
    }
  }
}
