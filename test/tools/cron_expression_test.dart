import 'package:dash_tools/l10n/l10n.dart';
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
