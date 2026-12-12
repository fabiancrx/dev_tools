import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/cron_expression/cron_expression_controller.dart';
import 'package:dash_tools/tools/cron_expression/cron_l10n.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:dash_tools/tools/cron_expression/cron_expression.dart' as cron;
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('nextRuns', () {
    test('returns requested number of runs', () {
      final runs = cron.nextRuns('*/5 * * * *', count: 5);
      expect(runs.length, 5);
    });

    test('every-minute expression produces consecutive minutes', () {
      final runs = cron.nextRuns('* * * * *', count: 3);
      expect(runs[1].difference(runs[0]).inMinutes, 1);
      expect(runs[2].difference(runs[1]).inMinutes, 1);
    });

    test('all results are in the future', () {
      final now = DateTime.now();
      final runs = cron.nextRuns('*/10 * * * *', count: 3);
      for (final r in runs) {
        expect(r.isAfter(now), isTrue);
      }
    });

    // 2026-06-01 is a Monday.
    List<String> days(String expression, {int count = 5}) => cron
        .nextRuns(expression, count: count, from: DateTime(2026, 5, 31, 12))
        .map((d) => '${d.month}/${d.day}')
        .toList();

    // Requiring both, as this did, lists only the Mondays that fall on the 1st.
    test('runs when either the day or the weekday matches, if both are set', () {
      expect(days('0 0 10 * 1'), ['6/1', '6/8', '6/10', '6/15', '6/22']);
    });

    test('a day field starting with * still has to match', () {
      expect(days('0 0 * * 1', count: 3), ['6/1', '6/8', '6/15']);
      expect(days('0 0 10 * *', count: 3), ['6/10', '7/10', '8/10']);
      // Odd days that are also Mondays.
      expect(days('0 0 */2 * 1', count: 3), ['6/1', '6/15', '6/29']);
    });

    test('accepts names in any case, also in lists and ranges', () {
      expect(days('0 0 * * MON,wed', count: 3), days('0 0 * * 1,3', count: 3));
      expect(days('0 0 * * fri-sun', count: 4), ['6/5', '6/6', '6/7', '6/12']);
      expect(days('0 0 1 feb-apr *', count: 3), ['2/1', '3/1', '4/1']);
    });

    test('rejects unknown names and names in the wrong field', () {
      for (final bad in ['0 0 * foo *', '0 0 * mon *', '0 0 * * jan', '0 mon * * *', '@sometimes']) {
        expect(() => cron.nextRuns(bad), throwsA(anything), reason: bad);
      }
    });

    test('rejects a backwards range instead of never running', () {
      expect(() => cron.nextRuns('0 0 * * 5-1'), throwsA(isA<cron.CronInvalidException>()));
    });

    test('accepts every shortcut the reference panel lists', () {
      for (final (alias, expression) in [
        ('@yearly', '0 0 1 1 *'),
        ('@annually', '0 0 1 1 *'),
        ('@monthly', '0 0 1 * *'),
        ('@weekly', '0 0 * * 0'),
        ('@daily', '0 0 * * *'),
        ('@midnight', '0 0 * * *'),
        ('@hourly', '0 * * * *'),
      ]) {
        expect(days(alias, count: 2), days(expression, count: 2), reason: alias);
      }
    });

    test('@reboot is valid but has no set times', () {
      final controller = CronExpressionController()..setInput('@reboot');
      addTearDown(controller.dispose);
      expect(controller.isReboot, isTrue);
      expect(controller.error, isNull);
      expect(controller.nextRuns, isEmpty);
      controller.setInput('@daily');
      expect(controller.isReboot, isFalse);
      expect(controller.nextRuns, isNotEmpty);
    });

    test('throws CronParseException for wrong field count', () {
      expect(() => cron.nextRuns('* * * *'), throwsA(isA<cron.CronParseException>()));
      expect(() => cron.nextRuns('* * * * * *'), throwsA(isA<cron.CronParseException>()));
    });

    test('throws CronParseException for out-of-range value', () {
      expect(() => cron.nextRuns('99 * * * *'), throwsA(isA<cron.CronParseException>()));
    });
  });

  group('description', () {
    setUpAll(initializeDateFormatting);

    // The cases users actually write; `*/5` used to read "at minute */5".
    const cases = {
      '* * * * *': ('every minute, every day', 'cada minuto, todos los días'),
      '*/5 * * * *': ('every 5 minutes, every day', 'cada 5 minutos, todos los días'),
      '5 * * * *': ('at minute 5 of every hour, every day', 'en el minuto 5 de cada hora, todos los días'),
      '0,30 * * * *': (
        'at minutes 0, 30 of every hour, every day',
        'en los minutos 0, 30 de cada hora, todos los días',
      ),
      '30 9 * * *': ('at 9:30, every day', 'a las 9:30, todos los días'),
      '0 1 * * *': ('at 1:00, every day', 'a la 1:00, todos los días'),
      '0 */2 * * *': ('at minute 0, every 2 hours, every day', 'en el minuto 0, cada 2 horas, todos los días'),
      '*/10 */6 * * *': (
        'every 10 minutes, during hours 0, 6, 12, 18, every day',
        'cada 10 minutos, durante las horas 0, 6, 12, 18, todos los días',
      ),
      '*/15 9-17 * * 1-5': (
        'every 15 minutes, during hours 9–17, from Monday to Friday',
        'cada 15 minutos, durante las horas 9–17, de lunes a viernes',
      ),
      '0 0 * * 7': ('at 0:00, on Sunday', 'a las 0:00, cada domingo'),
      '0 0 * * 0,6': ('at 0:00, on Saturday, Sunday', 'a las 0:00, cada sábado, domingo'),
      '0 0 1,15 * *': ('at 0:00, on days 1, 15 of the month', 'a las 0:00, los días 1, 15 del mes'),
      '0 0 */2 1-3 *': ('at 0:00, every 2 days, from January to March', 'a las 0:00, cada 2 días, de enero a marzo'),
      '0 0 1 * 1': ('at 0:00, on day 1 of the month or on Monday', 'a las 0:00, el día 1 del mes o cada lunes'),
      '0 0 */2 * 1': ('at 0:00, every 2 days, on Monday', 'a las 0:00, cada 2 días, cada lunes'),
      '0 9 * jan,JUL mon-fri': (
        'at 9:00, from Monday to Friday, in January, July',
        'a las 9:00, de lunes a viernes, en enero, julio',
      ),
      '@weekly': ('at 0:00, on Sunday', 'a las 0:00, cada domingo'),
      '0 0 1 6 *': ('at 0:00, on day 1 of the month, in June', 'a las 0:00, el día 1 del mes, en junio'),
    };
    for (final MapEntry(key: expression, value: (en, es)) in cases.entries) {
      test(expression, () {
        final schedule = cron.parseSchedule(expression);
        expect(lookupAppLocalizations(const Locale('en')).cronDescription(schedule), en);
        expect(lookupAppLocalizations(const Locale('es')).cronDescription(schedule), es);
      });
    }
  });
}
