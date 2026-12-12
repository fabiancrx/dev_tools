// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get search => 'Search...';

  @override
  String get settings => 'Settings';

  @override
  String get input => 'Input';

  @override
  String get output => 'Output';

  @override
  String get sample => 'Sample';

  @override
  String get clear => 'Clear';

  @override
  String get format => 'Format';

  @override
  String get loadImage => 'Load Image';

  @override
  String get loadFile => 'Load File';

  @override
  String get save => 'Save';

  @override
  String get encoding => 'Encoding';

  @override
  String get copyToClipboard => 'Copy to clipboard';

  @override
  String get imageSaved => 'Image saved';

  @override
  String get selectOutputFile => 'Please select an output file:';

  @override
  String get pasteBase64FromClipboard => 'Paste base 64 encoded image from clipboard';

  @override
  String get copyBase64ToClipboard => 'Copy base 64 encoded image to clipboard';

  @override
  String get pasteImageFromClipboard => 'Paste image from clipboard';

  @override
  String get copyImageToClipboard => 'Copy image to clipboard';

  @override
  String get jwtTokenLabel => 'JWT Token';

  @override
  String get whatIsJwt => 'What is a Json Web token?';

  @override
  String issuedOn(String date) {
    return 'Issued on: $date';
  }

  @override
  String expiredOn(String date) {
    return 'Expired on: $date';
  }

  @override
  String expiresOn(String date, String remaining) {
    return 'Expires on: $date in $remaining';
  }

  @override
  String get jwtPayload => 'Payload';

  @override
  String get jwtHeader => 'Header';

  @override
  String get jwtClaimIss =>
      'Issuer Claim\nIdentifies the principal that issued the JWT. The processing of this claim is generally application specific.';

  @override
  String get jwtClaimSub =>
      'Subject Claim\nIdentifies the principal that is the subject of the JWT. The claims in a JWT are normally statements about the subject. The subject value MUST either be scoped to be locally unique in the context of the issuer or be globally unique. The processing of this claim is generally application specific.';

  @override
  String get jwtClaimExp =>
      'Expiration time claim\nIdentifies the expiration time on or after which the JWT MUST NOT be accepted for processing. The processing of the \'exp\' claim requires that the current date/time MUST be before the expiration date/time listed in the \'exp\' claim.';

  @override
  String get jwtClaimNbf =>
      'Not before claim\nIdentifies the time before which the JWT MUST NOT be accepted for processing. The processing of the \'nbf\' claim requires that the current date/time MUST be after or equal to the not-before date/time listed in the \'nbf\' claim.';

  @override
  String get jwtClaimIat =>
      'Issued at claim\nIdentifies the time at which the JWT was issued. This claim can be used to determine the age of the JWT.';

  @override
  String get jwtClaimJti =>
      'JWT ID claim\nProvides a unique identifier for the JWT. The identifier value MUST be assigned in a manner that ensures that there is a negligible probability that the same value will be accidentally assigned to a different data object; if the application uses multiple issuers, collisions MUST be prevented among values produced by different issuers as well.';

  @override
  String get jwtClaimAud =>
      'Audience claim\nIdentifies the recipients that the JWT is intended for. Each principal intended to process the JWT MUST identify itself with a value in the audience claim.';

  @override
  String get jwtDecode => 'Decode';

  @override
  String get jwtEncode => 'Encode';

  @override
  String get jwtValid => 'Valid JWT';

  @override
  String get jwtInvalid => 'Invalid token';

  @override
  String get jwtSignatureVerified => 'Signature verified';

  @override
  String get jwtSignatureInvalid => 'Invalid signature';

  @override
  String get jwtSecret => 'Secret';

  @override
  String get jwtSecretBase64 => 'Base64 encoded';

  @override
  String get jwtVerifySignature => 'Verify Signature';

  @override
  String get jwtAlgorithm => 'Algorithm';

  @override
  String get jwtGeneratedToken => 'Generated Token';

  @override
  String get jwtEncodePayload => 'Payload';

  @override
  String get jwtEncodeHeader => 'Header';

  @override
  String get jwtEditInEncoder => 'Edit in Encoder';

  @override
  String jwtNotValidBefore(String date) {
    return 'Not valid before: $date';
  }

  @override
  String get jwtNotYetValid => 'Token not yet valid';

  @override
  String get jwtInsecureAlgorithmWarning => 'This token uses no signature (alg: none) and cannot be trusted.';

  @override
  String get jwtClaimsBreakdown => 'Claims breakdown';

  @override
  String get jwtShowJson => 'Show JSON';

  @override
  String get hex => 'Hex';

  @override
  String get decimal => 'Decimal';

  @override
  String get octal => 'Octal';

  @override
  String get binary => 'Binary';

  @override
  String get base64ModeEncode => 'Encode';

  @override
  String get base64ModeDecode => 'Decode';

  @override
  String get jsonEscapeModeEscape => 'Escape';

  @override
  String get jsonEscapeModeUnescape => 'Unescape';

  @override
  String get hexTextModeHexToText => 'Hex to Text';

  @override
  String get hexTextModeTextToHex => 'Text to Hex';

  @override
  String get jsonModeMinify => 'Minify';

  @override
  String get jsonModeTwoSpaces => '2 Spaces';

  @override
  String get jsonModeFourSpaces => '4 Spaces';

  @override
  String get jsonModeTab => 'Tab';

  @override
  String get toolBase64Name => 'BASE 64 encoder/decoder';

  @override
  String get toolBase64Description => 'Encode or decode a String as base64';

  @override
  String get toolJsonFormatterName => 'JSON formatter';

  @override
  String get toolJsonFormatterDescription => 'Prettify, minify or just validate a String as JSON';

  @override
  String get toolBase64ImageName => 'BASE 64 Image encoder/decoder';

  @override
  String get toolBase64ImageDescription => 'Encode or decode an image as base64';

  @override
  String get toolNumberConverterName => 'Number Converter';

  @override
  String get toolNumberConverterDescription => 'Convert numbers from one base to another';

  @override
  String get toolHexToAsciiName => 'Hex to ASCII';

  @override
  String get toolHexToAsciiDescription => 'Hex to ASCII conversion';

  @override
  String get toolJsonEscapeName => 'JSON escape/unescape';

  @override
  String get toolJsonEscapeDescription => 'Escape or unescape a JSON string';

  @override
  String get toolJwtDebuggerName => 'JWT Debugger';

  @override
  String get toolJwtDebuggerDescription => 'JSON Web Token payload and header debugger';

  @override
  String get toolUrlEncoderName => 'URL Encoder/Decoder';

  @override
  String get toolUrlEncoderDescription => 'Encode or decode URL components';

  @override
  String get toolUnixTimestampName => 'Unix Timestamp';

  @override
  String get toolUnixTimestampDescription => 'Convert between Unix timestamps and ISO 8601 dates';

  @override
  String get worldClocks => 'World clocks';

  @override
  String get toolQueryStringName => 'Query String Parser';

  @override
  String get toolQueryStringDescription => 'Parse URL query strings into JSON';

  @override
  String get toolStringInspectorName => 'String Inspector';

  @override
  String get toolStringInspectorDescription => 'Analyze strings: characters, bytes, words, lines';

  @override
  String get toolUuidGeneratorName => 'UUID Generator';

  @override
  String get toolUuidGeneratorDescription => 'Generate UUIDs (v1, v4, v7)';

  @override
  String get toolHashGeneratorName => 'Hash Generator';

  @override
  String get toolHashGeneratorDescription => 'Generate MD5, SHA-1, SHA-256, SHA-512 and HMAC hashes';

  @override
  String get toolCaseConverterName => 'Case Converter';

  @override
  String get toolCaseConverterDescription => 'Convert text between camelCase, snake_case, kebab-case and more';

  @override
  String get toolHttpStatusName => 'HTTP Status Codes';

  @override
  String get toolHttpStatusDescription => 'Reference for HTTP status codes and their meanings';

  @override
  String get toolCronExpressionName => 'Cron Expression';

  @override
  String get toolCronExpressionDescription => 'Parse cron expressions and preview next run times';

  @override
  String get toolQrCodeName => 'QR Code Generator';

  @override
  String get toolQrCodeDescription => 'Generate QR codes from any text or URL';

  @override
  String get xmlQueryHint => 'XPath query  (e.g. //book[@category=\'cooking\'])';

  @override
  String get xmlQueryClear => 'Clear query';

  @override
  String get xmlQueryInvalid => 'Invalid expression';

  @override
  String get jsonQueryHint => 'JSONPath query  (e.g. \$.store.book[*].title)';

  @override
  String get jsonQueryClear => 'Clear query';

  @override
  String get jsonQueryInvalid => 'Invalid expression';

  @override
  String get jsonYamlModeJsonToYaml => 'JSON → YAML';

  @override
  String get jsonYamlModeYamlToJson => 'YAML → JSON';

  @override
  String get toolXmlFormatterName => 'XML Formatter';

  @override
  String get toolXmlFormatterDescription => 'Prettify, minify or validate XML';

  @override
  String get toolYamlFormatterName => 'YAML Formatter';

  @override
  String get toolYamlFormatterDescription => 'Format and validate YAML';

  @override
  String get toolJsonYamlConverterName => 'JSON ↔ YAML';

  @override
  String get toolJsonYamlConverterDescription => 'Convert between JSON and YAML';

  @override
  String get toolMimeLookupName => 'MIME Types';

  @override
  String get toolMimeLookupDescription => 'Look up MIME types by file extension';

  @override
  String get toolMacAddressName => 'MAC Address';

  @override
  String get toolMacAddressDescription => 'Look up OUI vendor or generate a random MAC address';

  @override
  String get toolHtmlEntityName => 'HTML Entity Encode/Decode';

  @override
  String get toolHtmlEntityDescription => 'Encode or decode HTML entities';

  @override
  String get toolRegexTesterName => 'Regex Tester';

  @override
  String get toolRegexTesterDescription => 'Test regular expressions with live match highlighting';

  @override
  String get toolWifiQrName => 'WiFi QR Code';

  @override
  String get toolWifiQrDescription => 'Generate a QR code to share WiFi credentials';

  @override
  String get toolDockerRunComposeName => 'Docker Run → Compose';

  @override
  String get toolDockerRunComposeDescription => 'Convert a docker run command to a Docker Compose file';

  @override
  String get back => 'Back';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsTools => 'Tools';

  @override
  String get settingsBehavior => 'Behavior';

  @override
  String get settingsKeyboard => 'Keyboard';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsCustomizeTools => 'Customize tools';

  @override
  String get settingsCustomizeToolsHint => 'Show, hide and reorder sidebar tools';

  @override
  String get settingsAutoRun => 'Process as you type';

  @override
  String get settingsAutoRunHint => 'Disable for expensive tools to use Run button instead';

  @override
  String get settingsWrapOutput => 'Wrap output';

  @override
  String get settingsWrapOutputHint => 'Wrap long lines in output fields';

  @override
  String get settingsSample => 'Show example input';

  @override
  String get settingsSampleHint => 'Fill tools with an example when they have no saved input';

  @override
  String get settingsClearInputs => 'Clear saved inputs';

  @override
  String get settingsClearInputsHint => 'Erase the text tools remember between sessions';

  @override
  String get settingsClearInputsConfirm =>
      'This deletes the text saved by every tool and can\'t be undone. Text in the tool that is open now stays until you leave it.';

  @override
  String get settingsLicenses => 'Licenses';

  @override
  String get settingsCompact => 'Compact mode';

  @override
  String get settingsCompactHint => 'Reduce spacing and density';

  @override
  String get settingsAccent => 'Accent color';

  @override
  String get settingsAccentSystem => 'System (follow OS)';

  @override
  String get settingsEditorTheme => 'Code editor theme';

  @override
  String get settingsEditorThemeHint => 'Syntax highlighting theme for code editors';

  @override
  String get settingsFollowSystem => 'Follow system';

  @override
  String get settingsShortcuts => 'Keyboard Shortcuts';

  @override
  String get shortcutPalette => 'Open palette';

  @override
  String get shortcutRun => 'Run tool';

  @override
  String get shortcutToggleWindow => 'Toggle window (global)';

  @override
  String get sidebarExpand => 'Expand sidebar';

  @override
  String get sidebarCollapse => 'Collapse sidebar';

  @override
  String get clipboardNoMatch => 'No clipboard match';

  @override
  String get paletteEmpty => 'No tools match';

  @override
  String get paletteHint => 'Search tools…';

  @override
  String get paletteHidden => 'Hidden — will be shown when opened';

  @override
  String get run => 'Run';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied!';

  @override
  String get saveOutput => 'Save output';

  @override
  String get saveToFile => 'Save to file…';

  @override
  String get wrapDisable => 'Disable line wrap';

  @override
  String get wrapEnable => 'Enable line wrap';

  @override
  String get dropFile => 'Drop file to load';

  @override
  String get pasteFromClipboard => 'Paste from clipboard';

  @override
  String get saveAsPng => 'Save as PNG';

  @override
  String get qrSaveTitle => 'Save QR Code';

  @override
  String get qrSaved => 'QR code saved';

  @override
  String get qrInput => 'Text or URL';

  @override
  String get qrEmpty => 'Enter text above to generate a QR code';

  @override
  String get qrStyle => 'Style: ';

  @override
  String get qrStyleSmooth => 'Smooth';

  @override
  String get qrStyleSquares => 'Squares';

  @override
  String get qrStyleDots => 'Dots';

  @override
  String get qrErrorCorrection => 'Error correction: ';

  @override
  String get qrErrorCorrectionHint => 'L = 7%  ·  M = 15%  ·  Q = 25%  ·  H = 30% data recovery';

  @override
  String get qrCorners => 'Corners';

  @override
  String get qrDensity => 'Density';

  @override
  String get qrFill => 'Fill: ';

  @override
  String get qrFillSolid => 'Solid';

  @override
  String get qrFillGradient => 'Gradient';

  @override
  String get wifiSsid => 'Network name (SSID)';

  @override
  String get wifiPassword => 'Password';

  @override
  String get wifiSecurity => 'Security';

  @override
  String get wifiHidden => 'Hidden network';

  @override
  String get wifiEmpty => 'Enter a network name to generate the QR code';

  @override
  String get macLookupTab => 'OUI Lookup';

  @override
  String get generate => 'Generate';

  @override
  String get macInput => 'MAC address or OUI prefix';

  @override
  String get macCopyVendor => 'Copy vendor';

  @override
  String get macFormat => 'Format';

  @override
  String get macLocalUnicast => 'Locally administered, unicast';

  @override
  String get uuidCount => 'Count';

  @override
  String get uuidCountHint => 'Number of UUIDs';

  @override
  String get timestampInput => 'Unix timestamp (seconds)';

  @override
  String get timestampDate => 'ISO 8601 date (UTC)';

  @override
  String get timestampNow => 'Now';

  @override
  String get timestampMilliseconds => 'Milliseconds';

  @override
  String get timestampRelative => 'Relative';

  @override
  String get inspectorInput => 'Text to inspect';

  @override
  String get statChars => 'Characters';

  @override
  String get statCharsNoSpaces => 'Characters (no spaces)';

  @override
  String get statWords => 'Words';

  @override
  String get statLines => 'Lines';

  @override
  String get statSentences => 'Sentences';

  @override
  String get statParagraphs => 'Paragraphs';

  @override
  String get statUniqueChars => 'Unique characters';

  @override
  String get cronInput => 'Cron expression';

  @override
  String get cronReferenceShow => 'Cron reference';

  @override
  String get cronReferenceHide => 'Hide reference';

  @override
  String get regexTestInput => 'Test input';

  @override
  String get regexPattern => 'Regular expression';

  @override
  String get regexCaseSensitive => 'Case sensitive';

  @override
  String get regexMultiline => 'Multiline';

  @override
  String get regexDotAll => 'Dot-all';

  @override
  String get regexCheatsheetShow => 'Regex cheatsheet';

  @override
  String get regexCheatsheetHide => 'Hide cheatsheet';

  @override
  String get regexEmpty => 'Enter a regular expression above';

  @override
  String get regexFixPattern => 'Fix the pattern to see matches';

  @override
  String get regexSlow => 'This pattern is taking a long time…';

  @override
  String get regexStop => 'Stop';

  @override
  String get regexStopped => 'Stopped. Edit the pattern or text to try again';

  @override
  String get regexNoMatches => 'No matches';

  @override
  String get queryStringInput => 'Query string or URL';

  @override
  String get caseInput => 'Input text';

  @override
  String get caseInputHint => 'some text to convert';

  @override
  String get mimeSearch => 'Search MIME types';

  @override
  String get mimeCopy => 'Copy MIME type';

  @override
  String get httpSearch => 'Search status codes';

  @override
  String get httpSearchHint => '404, Not Found, redirect…';

  @override
  String get htmlEncodeNonAscii => 'Encode non-ASCII';

  @override
  String get hashHmacKey => 'HMAC key (optional)';

  @override
  String get urlTypeComponent => 'Component';

  @override
  String get urlTypeFull => 'Full URL';

  @override
  String get jwtLoadSample => 'Load sample token';

  @override
  String get jwtSignature => 'Signature';

  @override
  String get jwtMalformedHint => 'Token structure is malformed or not a valid JWT';

  @override
  String get jwtVerifiedHint => 'Signature is valid — verified using the provided HMAC secret';

  @override
  String get jwtSignatureInvalidHint => 'Signature check failed — the secret or token is incorrect';

  @override
  String get jwtEnterSecretHint => 'Token structure is valid — enter a secret to verify the signature';

  @override
  String get jwtEncodeNeedsSecret => 'Enter a secret to generate a token';

  @override
  String get jwtEncodeInvalid => 'Invalid payload or header JSON';

  @override
  String get jsonValid => 'Valid JSON';

  @override
  String get jsonInvalid => 'Invalid JSON';

  @override
  String get categoryEncoders => 'Encoders';

  @override
  String get categoryFormatters => 'Formatters';

  @override
  String get categoryConverters => 'Converters';

  @override
  String get categoryGenerators => 'Generators';

  @override
  String get categoryInspectors => 'Inspectors';

  @override
  String get categoryNetwork => 'Network';

  @override
  String get categoryReference => 'Reference';

  @override
  String paletteGoTo(String tool) {
    return 'Go to $tool…';
  }

  @override
  String clipboardOpenIn(String tool) {
    return 'Open in $tool';
  }

  @override
  String savedTo(String path) {
    return 'Saved to $path';
  }

  @override
  String regexMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count matches', one: '1 match');
    return '$_temp0';
  }

  @override
  String regexMatchCountCapped(int count) {
    return '$count matches (showing first $count)';
  }

  @override
  String get cronEveryMinute => 'every minute';

  @override
  String cronEveryNMinutes(int n) {
    return 'every $n minutes';
  }

  @override
  String cronAtMinutes(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'at minutes $list', one: 'at minute $list');
    return '$_temp0';
  }

  @override
  String cronOfEveryHour(String minutes) {
    return '$minutes of every hour';
  }

  @override
  String cronEveryNHours(int n) {
    return 'every $n hours';
  }

  @override
  String cronDuringHours(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'during hours $list',
      one: 'during hour $list',
    );
    return '$_temp0';
  }

  @override
  String cronAtTime(int hour, String time) {
    return 'at $time';
  }

  @override
  String get cronEveryDay => 'every day';

  @override
  String cronEveryNDays(int n) {
    return 'every $n days';
  }

  @override
  String cronOnDays(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'on days $list of the month',
      one: 'on day $list of the month',
    );
    return '$_temp0';
  }

  @override
  String cronOnWeekdays(String list) {
    return 'on $list';
  }

  @override
  String cronInMonths(String list) {
    return 'in $list';
  }

  @override
  String cronFromTo(String from, String to) {
    return 'from $from to $to';
  }

  @override
  String cronRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String cronErrorFieldCount(int count) {
    return 'Expected 5 fields, got $count';
  }

  @override
  String cronErrorStep(String field) {
    return 'Invalid step in \"$field\"';
  }

  @override
  String cronErrorRange(int min, int max, String field) {
    return 'Value out of range [$min–$max] in \"$field\"';
  }

  @override
  String get cronErrorInvalid => 'Invalid expression';

  @override
  String get cronRunDatePattern => 'EEE, MMM d \'at\' HH:mm';

  @override
  String cronInWeeks(int n) {
    return 'in ${n}w';
  }

  @override
  String cronInDays(int n) {
    return 'in ${n}d';
  }

  @override
  String cronInHours(int n) {
    return 'in ${n}h';
  }

  @override
  String cronInMinutes(int n) {
    return 'in ${n}m';
  }

  @override
  String get cronSoon => 'soon';

  @override
  String get cronFieldLabels => 'min,hour,day,mon,wkd';

  @override
  String get cronRefFields => 'Fields';

  @override
  String get cronRefDiagram =>
      '┌─────────── minute (0 - 59)\n│ ┌───────── hour (0 - 23)\n│ │ ┌─────── day of month (1 - 31)\n│ │ │ ┌───── month (1 - 12)\n│ │ │ │ ┌─── day of week (0 - 6, Sun=0)\n│ │ │ │ │\n* * * * *';

  @override
  String get cronRefNames => 'Month and weekday also accept names: jan–dec, sun–sat.';

  @override
  String get cronRefOperators => 'Operators';

  @override
  String get cronRefAny => 'Any value';

  @override
  String get cronRefAnyExample => 'e.g. * * * * *  → every minute';

  @override
  String get cronRefRange => 'Range of values';

  @override
  String get cronRefRangeExample => 'e.g. 1-5 * * * *  → minutes 1 through 5';

  @override
  String get cronRefList => 'List of values';

  @override
  String get cronRefListExample => 'e.g. 1,30 * * * *  → at minutes 1 and 30';

  @override
  String get cronRefStep => 'Step values';

  @override
  String get cronRefStepExample => 'e.g. */10 * * * *  → every 10 minutes';

  @override
  String get cronRefAliases => 'Special strings';

  @override
  String get cronRefYearly => 'Once a year, Jan 1 at midnight';

  @override
  String cronRefSameAs(String alias) {
    return 'Same as $alias';
  }

  @override
  String get cronRefMonthly => 'Once a month, 1st at midnight';

  @override
  String get cronRefWeekly => 'Once a week, Sunday at midnight';

  @override
  String get cronRefDaily => 'Once a day at midnight';

  @override
  String get cronRefHourly => 'Once an hour, at the start';

  @override
  String get cronRefReboot => 'Run once at system startup';

  @override
  String get jwtFieldAlg => 'Algorithm';

  @override
  String get jwtFieldAlgHint =>
      'RFC 7515 §4.1.1 — Cryptographic algorithm used to secure the JWS. Must be present and understood by the recipient.';

  @override
  String get jwtFieldTyp => 'Token type';

  @override
  String get jwtFieldTypHint =>
      'RFC 7515 §4.1.9 — Media type of the complete JWS; used by applications to disambiguate among different kinds of objects.';

  @override
  String get jwtFieldKid => 'Key ID';

  @override
  String get jwtFieldKidHint =>
      'RFC 7515 §4.1.4 — Hints which key was used to secure the JWS; allows originators to signal key rotation to recipients.';

  @override
  String get jwtFieldCty => 'Content type';

  @override
  String get jwtFieldCtyHint =>
      'RFC 7515 §4.1.10 — Media type of the secured payload content; set to \"JWT\" when nesting signed or encrypted tokens.';

  @override
  String get jwtFieldX5t => 'X.509 SHA-1 thumbprint';

  @override
  String get jwtFieldX5tHint =>
      'RFC 7515 §4.1.7 — Base64url-encoded SHA-1 thumbprint of the DER encoding of the X.509 signing certificate.';

  @override
  String get jwtFieldX5tS256 => 'X.509 SHA-256 thumbprint';

  @override
  String get jwtFieldX5tS256Hint =>
      'RFC 7515 §4.1.8 — Base64url-encoded SHA-256 thumbprint of the DER encoding of the X.509 signing certificate.';

  @override
  String get jwtFieldScope => 'OAuth 2.0 scope';

  @override
  String get jwtFieldScopeHint =>
      'RFC 6749 §3.3 — Space-delimited, case-sensitive strings defining the range of access requested or granted.';

  @override
  String get jwtFieldAzp => 'Authorized party';

  @override
  String get jwtFieldAzpHint =>
      'OIDC Core §2 — Client ID of the party the ID Token was issued to. Required when the audience differs from the authorized party.';

  @override
  String get jwtFieldNonce => 'Nonce';

  @override
  String get jwtFieldNonceHint =>
      'OIDC Core §2 — Associates a client session with an ID Token to mitigate replay attacks; passed unmodified from the authentication request.';

  @override
  String get jwtFieldAtHash => 'Access token hash';

  @override
  String get jwtFieldAtHashHint =>
      'OIDC Core §3.1.3.6 — Base64url encoding of the left-most half of the access token hash. Hash algorithm matches the alg header parameter.';

  @override
  String get jwtFieldCHash => 'Code hash';

  @override
  String get jwtFieldCHashHint =>
      'OIDC Core §3.3.2.11 — Base64url encoding of the left-most half of the authorization code hash. Hash algorithm matches the alg header parameter.';

  @override
  String get jwtFieldFullName => 'Name';

  @override
  String get jwtFieldFullNameHint =>
      'Common OIDC/custom claim — the subject\'s full display name as provided by the issuer.';

  @override
  String get jwtFieldEmail => 'Email';

  @override
  String get jwtFieldEmailHint => 'Common OIDC/custom claim — the subject\'s email address as provided by the issuer.';

  @override
  String get jwtFieldRoles => 'Roles';

  @override
  String get jwtFieldRolesHint =>
      'Custom claim — application-defined role assignments. Not defined by any RFC; semantics are issuer-specific.';

  @override
  String get jwtClaimIssName => 'Issuer';

  @override
  String get jwtClaimSubName => 'Subject';

  @override
  String get jwtClaimAudName => 'Audience';

  @override
  String get jwtClaimExpName => 'Expiration';

  @override
  String get jwtClaimNbfName => 'Not before';

  @override
  String get jwtClaimIatName => 'Issued at';

  @override
  String get jwtClaimJtiName => 'JWT ID';

  @override
  String get jwtCustomClaim => 'Custom claim';

  @override
  String get jwtHeaderHint => 'Base64URL encoded header — algorithm & token type';

  @override
  String get jwtPayloadHint => 'Base64URL encoded payload — your claims';

  @override
  String get jwtSignatureHint => 'Cryptographic signature of header.payload';

  @override
  String jwtAlgHmac(String hash) {
    return 'HMAC with $hash — symmetric key';
  }

  @override
  String jwtAlgRsa(String hash) {
    return 'RSA PKCS#1 with $hash — asymmetric key';
  }

  @override
  String jwtAlgEcdsa(String curve, String hash) {
    return 'ECDSA with $curve and $hash — asymmetric key';
  }

  @override
  String jwtAlgPss(String hash) {
    return 'RSA-PSS with $hash — asymmetric key';
  }

  @override
  String get jwtAlgNone => '⚠ No digital signature — insecure, never use in production';

  @override
  String jwtAlgOther(String alg) {
    return 'Algorithm: $alg';
  }

  @override
  String get jwtSecretExample => 'your-256-bit-secret';

  @override
  String get regexRefCharacters => 'Characters';

  @override
  String get regexRefAnyCharacterExceptNewline => 'Any character except newline';

  @override
  String get regexRefCharacterRange => 'Character range (A to Z)';

  @override
  String get regexRefCharacterSet => 'Character set (a, b, or c)';

  @override
  String get regexRefNegatedSet => 'Negated set (not a, b, or c)';

  @override
  String get regexRefDigit => 'Digit  [0-9]';

  @override
  String get regexRefNonDigit => 'Non-digit';

  @override
  String get regexRefWordCharacter => 'Word character  [A-Za-z0-9_]';

  @override
  String get regexRefNonWordCharacter => 'Non-word character';

  @override
  String get regexRefWhitespace => 'Whitespace';

  @override
  String get regexRefNonWhitespace => 'Non-whitespace';

  @override
  String get regexRefQuantifiers => 'Quantifiers';

  @override
  String get regexRefZeroOrMoreGreedy => 'Zero or more (greedy)';

  @override
  String get regexRefOneOrMoreGreedy => 'One or more (greedy)';

  @override
  String get regexRefZeroOrOneGreedy => 'Zero or one (greedy)';

  @override
  String get regexRefExactly2 => 'Exactly 2';

  @override
  String get regexRefAtLeast2 => 'At least 2';

  @override
  String get regexRefBetween2And5 => 'Between 2 and 5';

  @override
  String get regexRefZeroOrMoreLazy => 'Zero or more (lazy)';

  @override
  String get regexRefOneOrMoreLazy => 'One or more (lazy)';

  @override
  String get regexRefZeroOrOneLazy => 'Zero or one (lazy)';

  @override
  String get regexRefAnchors => 'Anchors';

  @override
  String get regexRefStartOfString => 'Start of string (or line in multiline mode)';

  @override
  String get regexRefEndOfString => 'End of string (or line in multiline mode)';

  @override
  String get regexRefWordBoundary => 'Word boundary';

  @override
  String get regexRefNonWordBoundary => 'Non-word boundary';

  @override
  String get regexRefGroups => 'Groups';

  @override
  String get regexRefCapturingGroup => 'Capturing group';

  @override
  String get regexRefNonCapturingGroup => 'Non-capturing group';

  @override
  String get regexRefNamedCapturingGroup => 'Named capturing group';

  @override
  String get regexRefBackreferenceToGroup1 => 'Backreference to group 1';

  @override
  String get regexRefNamedBackreference => 'Named backreference';

  @override
  String get regexRefAlternation => 'Alternation (a or b)';

  @override
  String get regexRefLookaround => 'Lookaround';

  @override
  String get regexRefPositiveLookahead => 'Positive lookahead';

  @override
  String get regexRefNegativeLookahead => 'Negative lookahead';

  @override
  String get regexRefPositiveLookbehind => 'Positive lookbehind';

  @override
  String get regexRefNegativeLookbehind => 'Negative lookbehind';

  @override
  String get regexRefTab => 'Tab';

  @override
  String get regexRefNewline => 'Newline (LF)';

  @override
  String get regexRefCarriageReturn => 'Carriage return (CR)';

  @override
  String get regexRefFormFeed => 'Form feed';

  @override
  String get regexRefNullCharacter => 'Null character';

  @override
  String get regexRefEscaping => 'Escaping';

  @override
  String get regexRefLiteralDot => 'Literal dot';

  @override
  String get regexRefLiteralAsterisk => 'Literal asterisk';

  @override
  String get regexRefLiteralPlus => 'Literal plus';

  @override
  String get regexRefLiteralQuestionMark => 'Literal question mark';

  @override
  String get regexRefLiteralParenthesis => 'Literal parenthesis';

  @override
  String get regexRefLiteralBracket => 'Literal bracket';

  @override
  String get regexRefLiteralBrace => 'Literal brace';

  @override
  String get regexRefLiteralBackslash => 'Literal backslash';

  @override
  String get regexRefLiteralCaret => 'Literal caret';

  @override
  String get regexRefLiteralDollarSign => 'Literal dollar sign';

  @override
  String get regexRefLiteralPipe => 'Literal pipe';

  @override
  String regexGroup(int n) {
    return 'Group $n';
  }

  @override
  String regexHint(String example) {
    return 'e.g. $example';
  }

  @override
  String get timestampErrorInteger => 'Not a valid integer';

  @override
  String get timestampErrorIso => 'Not a valid ISO 8601 date';

  @override
  String timestampAgo(String span) {
    return '$span ago';
  }

  @override
  String timestampFromNow(String span) {
    return '$span from now';
  }

  @override
  String timestampSeconds(int n) {
    return '${n}s';
  }

  @override
  String timestampMinutes(int n) {
    return '${n}m';
  }

  @override
  String timestampHours(int n) {
    return '${n}h';
  }

  @override
  String timestampDays(int n) {
    return '${n}d';
  }

  @override
  String timestampMonths(int n) {
    return '${n}mo';
  }

  @override
  String timestampYears(int n) {
    return '${n}y';
  }

  @override
  String get cityLosAngeles => 'Los Angeles';

  @override
  String get cityNewYork => 'New York';

  @override
  String get cityLondon => 'London';

  @override
  String get cityParis => 'Paris';

  @override
  String get cityMoscow => 'Moscow';

  @override
  String get cityIndia => 'India';

  @override
  String get citySingapore => 'Singapore';

  @override
  String get cityTokyo => 'Tokyo';

  @override
  String get citySydney => 'Sydney';

  @override
  String get macErrorDatabase => 'OUI database failed to load';

  @override
  String get macErrorTooShort => 'Enter at least 6 hex digits (e.g. 00:1A:2B or 001A2B)';

  @override
  String macErrorNotFound(String prefix) {
    return 'OUI $prefix not found in MA-L registry';
  }

  @override
  String get macInputHint => '00:1A:2B:3C:4D:5E or 001A2B';

  @override
  String get wifiOpen => 'Open';

  @override
  String get uuidTime => 'time';

  @override
  String get uuidRandom => 'random';

  @override
  String get uuidTimeOrdered => 'time-ordered';

  @override
  String get findNone => 'none';

  @override
  String get findPrevious => 'Previous';

  @override
  String get findNext => 'Next';

  @override
  String get findClose => 'Close';

  @override
  String get findReplace => 'Replace';

  @override
  String get findReplaceAll => 'Replace All';

  @override
  String xmlParseErrorAt(int line, int col, String message) {
    return 'Parse error at line $line, column $col: $message';
  }

  @override
  String xmlParseError(String message) {
    return 'Parse error: $message';
  }

  @override
  String get dockerErrorNoImage => 'No image name found in the command';

  @override
  String get dockerErrorQuote => 'Unterminated quote in command';

  @override
  String get trayShow => 'Show Dash Tools';

  @override
  String get trayTransform => 'Transform clipboard with best-match tool';

  @override
  String get trayQuit => 'Quit';

  @override
  String get trayClipboardEmpty => 'Clipboard is empty';

  @override
  String get trayNoMatch => 'No tool matches the clipboard content';

  @override
  String trayNoTransform(String tool) {
    return '$tool has no one-shot transform — open it manually';
  }

  @override
  String trayCouldNotProcess(String tool) {
    return '$tool could not process the input';
  }

  @override
  String trayTransformed(String tool) {
    return 'Clipboard transformed via $tool';
  }

  @override
  String get trayFailed => 'Clipboard transform failed';

  @override
  String get dockerErrorOther => 'This command could not be converted';

  @override
  String get regexRefAnyWhitespace => 'Whitespace (space, tab, newline)';

  @override
  String cronEither(String a, String b) {
    return '$a or $b';
  }
}
