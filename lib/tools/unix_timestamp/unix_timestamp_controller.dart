import 'package:flutter/foundation.dart';

import 'unix_timestamp.dart';

enum TimestampError { notInteger, notIso8601 }

class UnixTimestampController extends ChangeNotifier {
  String _timestampText = '';
  String _datetimeText = '';
  TimestampConversion? _conversion;
  TimestampError? _error;

  String get timestampText => _timestampText;
  String get datetimeText => _datetimeText;
  TimestampConversion? get conversion => _conversion;
  TimestampError? get error => _error;

  UnixTimestampController() {
    useNow();
  }

  void useNow() {
    _apply(now());
  }

  void setTimestamp(String value) {
    _timestampText = value;
    final seconds = int.tryParse(value.trim());
    if (seconds == null) {
      _error = value.isEmpty ? null : TimestampError.notInteger;
      _conversion = null;
      notifyListeners();
      return;
    }
    _error = null;
    final conversion = fromSeconds(seconds);
    _conversion = conversion;
    _datetimeText = conversion.iso8601Utc;
    notifyListeners();
  }

  void setDatetime(String value) {
    _datetimeText = value;
    final c = fromIso8601(value.trim());
    if (c == null) {
      _error = value.isEmpty ? null : TimestampError.notIso8601;
      _conversion = null;
      notifyListeners();
      return;
    }
    _error = null;
    _conversion = c;
    _timestampText = c.seconds.toString();
    notifyListeners();
  }

  void _apply(TimestampConversion c) {
    _conversion = c;
    _error = null;
    _timestampText = c.seconds.toString();
    _datetimeText = c.iso8601Utc;
    notifyListeners();
  }
}
