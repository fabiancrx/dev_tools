import 'dart:async';
import 'dart:isolate';

const _kMaxMatches = 500;

class RegexMatchResult {
  final String full;
  final int start;
  final int end;
  final List<String?> groups;

  const RegexMatchResult({required this.full, required this.start, required this.end, required this.groups});
}

class RegexResult {
  final List<RegexMatchResult> matches;
  final String? error;
  final bool capped;
  final bool timedOut;

  const RegexResult({required this.matches, this.error, this.capped = false, this.timedOut = false});

  static const empty = RegexResult(matches: []);
}

RegexResult runRegex(
  String pattern,
  String input, {
  bool caseSensitive = true,
  bool multiLine = false,
  bool dotAll = false,
  bool unicode = false,
}) {
  if (pattern.isEmpty) return RegexResult.empty;
  try {
    final re = RegExp(pattern, caseSensitive: caseSensitive, multiLine: multiLine, dotAll: dotAll, unicode: unicode);
    final all = re.allMatches(input);
    final taken = all.take(_kMaxMatches + 1).toList();
    final capped = taken.length > _kMaxMatches;
    final matches = taken.take(_kMaxMatches).map((m) {
      return RegexMatchResult(
        full: m.group(0) ?? '',
        start: m.start,
        end: m.end,
        groups: [for (int i = 1; i <= m.groupCount; i++) m.group(i)],
      );
    }).toList();
    return RegexResult(matches: matches, capped: capped);
  } catch (e) {
    return RegexResult(matches: [], error: e is FormatException ? e.message : e.toString());
  }
}

/// Runs [runRegex] without blocking the caller, and gives up after [timeout].
///
/// Some patterns, like `(a+)+$`, take practically forever on some inputs, and
/// a running match can only be stopped by killing its isolate.
///
/// Returns a function that stops the run; [onResult] isn't called after that.
void Function() runRegexInBackground(
  String pattern,
  String input, {
  bool caseSensitive = true,
  bool multiLine = false,
  bool dotAll = false,
  bool unicode = false,
  Duration timeout = const Duration(seconds: 2),
  required void Function(RegexResult result) onResult,
}) {
  final port = ReceivePort();
  final isolate = Isolate.spawn(_runInIsolate, (
    port.sendPort,
    pattern,
    input,
    caseSensitive: caseSensitive,
    multiLine: multiLine,
    dotAll: dotAll,
    unicode: unicode,
  ));
  late final Timer timer;
  void stop() {
    timer.cancel();
    port.close();
    isolate.then((i) => i.kill(priority: Isolate.immediate));
  }

  timer = Timer(timeout, () {
    stop();
    onResult(const RegexResult(matches: [], timedOut: true));
  });
  port.listen((result) {
    stop();
    onResult(result as RegexResult);
  });
  return stop;
}

void _runInIsolate((SendPort, String, String, {bool caseSensitive, bool multiLine, bool dotAll, bool unicode}) args) {
  final (port, pattern, input, :caseSensitive, :multiLine, :dotAll, :unicode) = args;
  Isolate.exit(
    port,
    runRegex(pattern, input, caseSensitive: caseSensitive, multiLine: multiLine, dotAll: dotAll, unicode: unicode),
  );
}
