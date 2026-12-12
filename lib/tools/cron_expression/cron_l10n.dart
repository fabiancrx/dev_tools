import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/cron_expression/cron_expression.dart';
import 'package:intl/intl.dart';

extension CronL10n on AppLocalizations {
  String cronDescription(CronSchedule schedule) => [
    ..._time(schedule.minute, schedule.hour),
    ..._days(schedule),
    if (!schedule.month.isEvery)
      _names(schedule.month, (m) => DateFormat.MMMM(localeName).format(DateTime(2024, m)), cronInMonths),
  ].join(', ');

  String cronError(CronParseException error) => switch (error) {
    CronFieldCountException(:final count) => cronErrorFieldCount(count),
    CronStepException(:final field) => cronErrorStep(field),
    CronRangeException(:final field, :final min, :final max) => cronErrorRange(min, max, field),
    CronInvalidException() => cronErrorInvalid,
  };

  List<String> _time(CronField minute, CronField hour) {
    if ((hour.single, minute.single) case (final h?, final m?)) {
      return [cronAtTime(h, '$h:${m.toString().padLeft(2, '0')}')];
    }
    final every = minute.isEvery || minute.step != null;
    final minutes = minute.isEvery
        ? cronEveryMinute
        : minute.step != null
        ? cronEveryNMinutes(minute.step!)
        : cronAtMinutes(minute.single != null ? 1 : 2, _numbers(minute));
    if (hour.isEvery) return [every ? minutes : cronOfEveryHour(minutes)];
    // "every 5 minutes, every 2 hours" would be ambiguous, so name the hours.
    if (hour.step case final step? when !every) return [minutes, cronEveryNHours(step)];
    return [minutes, cronDuringHours(hour.single != null ? 1 : 2, _numbers(hour))];
  }

  List<String> _days(CronSchedule schedule) {
    final (:day, :weekday, :eitherDay, minute: _, hour: _, month: _) = schedule;
    if (day.isEvery && weekday.isEvery) return [cronEveryDay];
    final days = day.step != null ? cronEveryNDays(day.step!) : cronOnDays(day.single != null ? 1 : 2, _numbers(day));
    // 2024-01-01 was a Monday.
    final weekdays = _names(weekday, (d) => DateFormat.EEEE(localeName).format(DateTime(2024, 1, d)), cronOnWeekdays);
    if (eitherDay) {
      // Written to match every day, as in `1-31`, it makes the other irrelevant.
      return [day.isEvery || weekday.isEvery ? cronEveryDay : cronEither(days, weekdays)];
    }
    return [if (!day.isEvery) days, if (!weekday.isEvery) weekdays];
  }

  String _numbers(CronField field) => field.ranges
      .map(
        (r) => switch (r) {
          (final a, final b) when a == b => '$a',
          (final a, final b) when b == a + 1 => '$a, $b',
          (final a, final b) => '$a–$b',
        },
      )
      .join(', ');

  String _names(CronField field, String Function(int) name, String Function(String) sentence) {
    if (field.ranges case [(final a, final b)] when b > a + 1) return cronFromTo(name(a), name(b));
    return sentence(
      field.ranges
          .map(
            (r) => switch (r) {
              (final a, final b) when a == b => name(a),
              (final a, final b) when b == a + 1 => '${name(a)}, ${name(b)}',
              (final a, final b) => cronRange(name(a), name(b)),
            },
          )
          .join(', '),
    );
  }
}
