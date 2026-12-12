import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/unix_timestamp/unix_timestamp.dart';
import 'package:dash_tools/tools/unix_timestamp/unix_timestamp_controller.dart';

extension UnixTimestampL10n on AppLocalizations {
  String timestampError(TimestampError error) => switch (error) {
    TimestampError.notInteger => timestampErrorInteger,
    TimestampError.notIso8601 => timestampErrorIso,
  };

  String relativeTime(RelativeTime time) {
    final span = switch (time.unit) {
      RelativeUnit.seconds => timestampSeconds(time.amount),
      RelativeUnit.minutes => timestampMinutes(time.amount),
      RelativeUnit.hours => timestampHours(time.amount),
      RelativeUnit.days => timestampDays(time.amount),
      RelativeUnit.months => timestampMonths(time.amount),
      RelativeUnit.years => timestampYears(time.amount),
    };
    return time.isFuture ? timestampFromNow(span) : timestampAgo(span);
  }

  /// Translates a [TimezoneRow.label].
  String zoneName(String label) => switch (label) {
    'Los Angeles' => cityLosAngeles,
    'New York' => cityNewYork,
    'London' => cityLondon,
    'Paris' => cityParis,
    'Moscow' => cityMoscow,
    'India' => cityIndia,
    'Singapore' => citySingapore,
    'Tokyo' => cityTokyo,
    'Sydney' => citySydney,
    _ => label,
  };
}
