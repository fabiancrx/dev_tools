sealed class CronParseException implements Exception {
  const CronParseException();
}

class CronFieldCountException extends CronParseException {
  const CronFieldCountException(this.count);
  final int count;
}

class CronStepException extends CronParseException {
  const CronStepException(this.field);
  final String field;
}

class CronRangeException extends CronParseException {
  const CronRangeException(this.field, this.min, this.max);
  final String field;
  final int min;
  final int max;
}

/// Anything else that isn't a cron expression.
class CronInvalidException extends CronParseException {
  const CronInvalidException();
}

Set<int> _parseField(String field, int min, int max) {
  if (field == '*') return {for (var i = min; i <= max; i++) i};
  final result = <int>{};
  for (final part in field.split(',')) {
    if (part.contains('/')) {
      final stepParts = part.split('/');
      final step = int.tryParse(stepParts[1]);
      if (step == null || step < 1) throw CronStepException(part);
      final range = stepParts[0];
      int start, end;
      if (range == '*') {
        start = min;
        end = max;
      } else if (range.contains('-')) {
        final r = range.split('-');
        start = int.parse(r[0]);
        end = int.parse(r[1]);
      } else {
        start = int.parse(range);
        end = max;
      }
      for (var i = start; i <= end; i += step) {
        result.add(i);
      }
    } else if (part.contains('-')) {
      final r = part.split('-');
      final start = int.parse(r[0]);
      final end = int.parse(r[1]);
      for (var i = start; i <= end; i++) {
        result.add(i);
      }
    } else {
      result.add(int.parse(part));
    }
  }
  if (result.any((v) => v < min || v > max)) {
    throw CronRangeException(field, min, max);
  }
  return result;
}

List<DateTime> nextRuns(String expression, {int count = 10}) {
  final parts = expression.trim().split(RegExp(r'\s+'));
  if (parts.length != 5) {
    throw CronFieldCountException(parts.length);
  }
  final minutes = _parseField(parts[0], 0, 59);
  final hours = _parseField(parts[1], 0, 23);
  final days = _parseField(parts[2], 1, 31);
  final months = _parseField(parts[3], 1, 12);
  // Cron: 0=Sun,1=Mon..6=Sat,7=Sun. Dart: 1=Mon..7=Sun.
  final rawWeekdays = _parseField(parts[4], 0, 7);
  // Normalise 7 (alt Sunday) to 0
  final weekdays = rawWeekdays.map((d) => d == 7 ? 0 : d).toSet();

  final results = <DateTime>[];
  // Start 1 minute in the future, truncated to whole minutes
  var cursor = DateTime.now().add(const Duration(minutes: 1));
  cursor = DateTime(cursor.year, cursor.month, cursor.day, cursor.hour, cursor.minute);

  final limit = cursor.add(const Duration(days: 366 * 4));
  while (results.length < count && cursor.isBefore(limit)) {
    // Dart weekday: Mon=1..Sun=7 → cron: Mon=1..Sat=6,Sun=0
    final cronDow = cursor.weekday % 7;
    if (months.contains(cursor.month) &&
        days.contains(cursor.day) &&
        hours.contains(cursor.hour) &&
        minutes.contains(cursor.minute) &&
        weekdays.contains(cronDow)) {
      results.add(cursor);
    }
    cursor = cursor.add(const Duration(minutes: 1));
  }
  return results;
}

/// What one field of an expression matches, in a form that can be put in words.
class CronField {
  const CronField({required this.ranges, this.isEvery = false, this.step});

  factory CronField._parse(String field, int min, int max) {
    final values = _parseField(field, min, max).toList()..sort();
    final ranges = <(int, int)>[];
    for (final v in values) {
      if (ranges.isNotEmpty && ranges.last.$2 == v - 1) {
        ranges.last = (ranges.last.$1, v);
      } else {
        ranges.add((v, v));
      }
    }
    final step = values.length > 1 && field.startsWith('*/') ? int.tryParse(field.substring(2)) : null;
    return CronField(ranges: ranges, isEvery: values.length == max - min + 1, step: step);
  }

  /// The matched values in order, with consecutive ones joined.
  final List<(int, int)> ranges;

  final bool isEvery;

  /// n if the field is written as `*/n`.
  final int? step;

  /// The value if there is only one.
  int? get single => switch (ranges) {
    [(final a, final b)] when a == b => a,
    _ => null,
  };
}

typedef CronSchedule = ({CronField minute, CronField hour, CronField day, CronField month, CronField weekday});

/// Splits [expression] into what each field matches. Weekdays are 1 (Monday)
/// to 7 (Sunday). Throws [CronParseException] if it isn't valid.
CronSchedule parseSchedule(String expression) {
  final parts = expression.trim().split(RegExp(r'\s+'));
  if (parts.length != 5) throw CronFieldCountException(parts.length);
  // Cron writes Sunday as 0 or 7. Use 7 only, so that a weekend is a range.
  final weekdays = _parseField(parts[4], 0, 7).map((d) => d == 0 ? 7 : d).toSet();
  return (
    minute: CronField._parse(parts[0], 0, 59),
    hour: CronField._parse(parts[1], 0, 23),
    day: CronField._parse(parts[2], 1, 31),
    month: CronField._parse(parts[3], 1, 12),
    weekday: CronField._parse(weekdays.join(','), 1, 7),
  );
}
