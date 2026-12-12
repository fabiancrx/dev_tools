import 'package:timezone/timezone.dart' as tz;

// Requires tz.initializeTimeZones() to be called before any conversion.
class TimezoneRow {
  final String label;
  final String formatted;
  const TimezoneRow({required this.label, required this.formatted});
}

enum RelativeUnit { seconds, minutes, hours, days, months, years }

typedef RelativeTime = ({int amount, RelativeUnit unit, bool isFuture});

class TimestampConversion {
  final int seconds;
  final int milliseconds;
  final String iso8601Utc;
  final String iso8601Local;
  final String iso9075;
  final String rfc3339;
  final String rfc7231;
  final RelativeTime relative;
  final List<TimezoneRow> zones;

  const TimestampConversion({
    required this.seconds,
    required this.milliseconds,
    required this.iso8601Utc,
    required this.iso8601Local,
    required this.iso9075,
    required this.rfc3339,
    required this.rfc7231,
    required this.relative,
    required this.zones,
  });
}

/// Converts a millisecond timestamp to seconds; anything else is unchanged.
/// Values past the year 2100 in seconds are taken to be milliseconds.
String normalizeToSeconds(String timestamp) {
  final n = int.tryParse(timestamp);
  return n != null && n > 4102444800 ? '${n ~/ 1000}' : timestamp;
}

TimestampConversion fromSeconds(int seconds) {
  final dt = DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true);
  return _build(dt, seconds * 1000);
}

TimestampConversion fromMilliseconds(int ms) {
  final dt = DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);
  return _build(dt, ms);
}

TimestampConversion? fromIso8601(String iso) {
  try {
    final dt = DateTime.parse(iso).toUtc();
    return _build(dt, dt.millisecondsSinceEpoch);
  } catch (_) {
    return null;
  }
}

const _displayZones = [
  ('Los Angeles', 'America/Los_Angeles'),
  ('New York', 'America/New_York'),
  ('London', 'Europe/London'),
  ('Paris', 'Europe/Paris'),
  ('Moscow', 'Europe/Moscow'),
  ('India', 'Asia/Kolkata'),
  ('Singapore', 'Asia/Singapore'),
  ('Tokyo', 'Asia/Tokyo'),
  ('Sydney', 'Australia/Sydney'),
];

TimestampConversion _build(DateTime dt, int ms) => TimestampConversion(
  seconds: ms ~/ 1000,
  milliseconds: ms,
  iso8601Utc: dt.toIso8601String(),
  iso8601Local: dt.toLocal().toIso8601String(),
  iso9075: _formatIso9075(dt),
  rfc3339: _formatRfc3339(dt),
  rfc7231: _formatRfc7231(dt),
  relative: _relativeTime(dt),
  zones: _displayZones.map(((String, String) z) {
    final tzdt = tz.TZDateTime.from(dt, tz.getLocation(z.$2));
    return TimezoneRow(label: z.$1, formatted: _formatZoneDateTime(tzdt));
  }).toList(),
);

String _formatZoneDateTime(tz.TZDateTime dt) {
  final offset = dt.timeZoneOffset;
  final sign = offset.isNegative ? '-' : '+';
  final h = offset.inHours.abs().toString().padLeft(2, '0');
  final m = (offset.inMinutes.abs() % 60).toString().padLeft(2, '0');
  final date =
      '${dt.year.toString().padLeft(4, '0')}-'
      '${dt.month.toString().padLeft(2, '0')}-'
      '${dt.day.toString().padLeft(2, '0')}';
  final time =
      '${dt.hour.toString().padLeft(2, '0')}:'
      '${dt.minute.toString().padLeft(2, '0')}:'
      '${dt.second.toString().padLeft(2, '0')}';
  return '$date $time (UTC$sign$h:$m)';
}

TimestampConversion now() => fromMilliseconds(DateTime.now().millisecondsSinceEpoch);

// ISO 9075 — SQL datetime: "YYYY-MM-DD HH:MM:SS"
String _formatIso9075(DateTime dt) {
  final d = dt.toUtc();
  final date =
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
  final time =
      '${d.hour.toString().padLeft(2, '0')}:'
      '${d.minute.toString().padLeft(2, '0')}:'
      '${d.second.toString().padLeft(2, '0')}';
  return '$date $time';
}

// RFC 3339 — like ISO 8601 but explicit +00:00 offset, no milliseconds
String _formatRfc3339(DateTime dt) {
  final iso = dt.toUtc().toIso8601String(); // …T…Z or …T….000Z
  final noMs = iso.contains('.') ? iso.substring(0, iso.indexOf('.')) : iso.replaceAll('Z', '');
  return '$noMs+00:00';
}

// RFC 7231 — HTTP date: "Mon, 15 Jan 2024 13:45:00 GMT"
const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

String _formatRfc7231(DateTime dt) {
  final d = dt.toUtc();
  return '${_weekdays[d.weekday - 1]}, '
      '${d.day.toString().padLeft(2, '0')} '
      '${_months[d.month - 1]} '
      '${d.year} '
      '${d.hour.toString().padLeft(2, '0')}:'
      '${d.minute.toString().padLeft(2, '0')}:'
      '${d.second.toString().padLeft(2, '0')} GMT';
}

RelativeTime _relativeTime(DateTime dt) {
  final diff = DateTime.now().toUtc().difference(dt);
  final abs = diff.abs();
  final (amount, unit) = switch (abs) {
    _ when abs.inSeconds < 60 => (abs.inSeconds, RelativeUnit.seconds),
    _ when abs.inMinutes < 60 => (abs.inMinutes, RelativeUnit.minutes),
    _ when abs.inHours < 24 => (abs.inHours, RelativeUnit.hours),
    _ when abs.inDays < 30 => (abs.inDays, RelativeUnit.days),
    _ when abs.inDays < 365 => (abs.inDays ~/ 30, RelativeUnit.months),
    _ => (abs.inDays ~/ 365, RelativeUnit.years),
  };
  return (amount: amount, unit: unit, isFuture: diff.isNegative);
}
