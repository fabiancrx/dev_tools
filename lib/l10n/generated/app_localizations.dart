import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('es')];

  /// Search field hint text
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search;

  /// Settings navigation item label
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Input text field label
  ///
  /// In en, this message translates to:
  /// **'Input'**
  String get input;

  /// Output text field label
  ///
  /// In en, this message translates to:
  /// **'Output'**
  String get output;

  /// Sample button label
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get sample;

  /// Clear action label
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Format button label in JSON formatter
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get format;

  /// Load image button label
  ///
  /// In en, this message translates to:
  /// **'Load Image'**
  String get loadImage;

  /// Load file tooltip
  ///
  /// In en, this message translates to:
  /// **'Load File'**
  String get loadFile;

  /// Save button tooltip
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// Encoding selector tooltip in Base64 converter
  ///
  /// In en, this message translates to:
  /// **'Encoding'**
  String get encoding;

  /// Copy to clipboard context menu item
  ///
  /// In en, this message translates to:
  /// **'Copy to clipboard'**
  String get copyToClipboard;

  /// Snackbar message when image is saved successfully
  ///
  /// In en, this message translates to:
  /// **'Image saved'**
  String get imageSaved;

  /// File save dialog title
  ///
  /// In en, this message translates to:
  /// **'Please select an output file:'**
  String get selectOutputFile;

  /// Tooltip for paste base64 button in image converter
  ///
  /// In en, this message translates to:
  /// **'Paste base 64 encoded image from clipboard'**
  String get pasteBase64FromClipboard;

  /// Tooltip for copy base64 button in image converter
  ///
  /// In en, this message translates to:
  /// **'Copy base 64 encoded image to clipboard'**
  String get copyBase64ToClipboard;

  /// Tooltip for paste image button in image converter
  ///
  /// In en, this message translates to:
  /// **'Paste image from clipboard'**
  String get pasteImageFromClipboard;

  /// Tooltip for copy image button in image converter
  ///
  /// In en, this message translates to:
  /// **'Copy image to clipboard'**
  String get copyImageToClipboard;

  /// JWT token input field label
  ///
  /// In en, this message translates to:
  /// **'JWT Token'**
  String get jwtTokenLabel;

  /// Tooltip for JWT info button
  ///
  /// In en, this message translates to:
  /// **'What is a Json Web token?'**
  String get whatIsJwt;

  /// JWT issued date label
  ///
  /// In en, this message translates to:
  /// **'Issued on: {date}'**
  String issuedOn(String date);

  /// JWT expiration label when token is already expired
  ///
  /// In en, this message translates to:
  /// **'Expired on: {date}'**
  String expiredOn(String date);

  /// JWT expiration label when token is still valid
  ///
  /// In en, this message translates to:
  /// **'Expires on: {date} in {remaining}'**
  String expiresOn(String date, String remaining);

  /// JWT payload section title
  ///
  /// In en, this message translates to:
  /// **'Payload'**
  String get jwtPayload;

  /// JWT header section title
  ///
  /// In en, this message translates to:
  /// **'Header'**
  String get jwtHeader;

  /// JWT iss claim tooltip description
  ///
  /// In en, this message translates to:
  /// **'Issuer Claim\nIdentifies the principal that issued the JWT. The processing of this claim is generally application specific.'**
  String get jwtClaimIss;

  /// JWT sub claim tooltip description
  ///
  /// In en, this message translates to:
  /// **'Subject Claim\nIdentifies the principal that is the subject of the JWT. The claims in a JWT are normally statements about the subject. The subject value MUST either be scoped to be locally unique in the context of the issuer or be globally unique. The processing of this claim is generally application specific.'**
  String get jwtClaimSub;

  /// JWT exp claim tooltip description
  ///
  /// In en, this message translates to:
  /// **'Expiration time claim\nIdentifies the expiration time on or after which the JWT MUST NOT be accepted for processing. The processing of the \'exp\' claim requires that the current date/time MUST be before the expiration date/time listed in the \'exp\' claim.'**
  String get jwtClaimExp;

  /// JWT nbf claim tooltip description
  ///
  /// In en, this message translates to:
  /// **'Not before claim\nIdentifies the time before which the JWT MUST NOT be accepted for processing. The processing of the \'nbf\' claim requires that the current date/time MUST be after or equal to the not-before date/time listed in the \'nbf\' claim.'**
  String get jwtClaimNbf;

  /// JWT iat claim tooltip description
  ///
  /// In en, this message translates to:
  /// **'Issued at claim\nIdentifies the time at which the JWT was issued. This claim can be used to determine the age of the JWT.'**
  String get jwtClaimIat;

  /// JWT jti claim tooltip description
  ///
  /// In en, this message translates to:
  /// **'JWT ID claim\nProvides a unique identifier for the JWT. The identifier value MUST be assigned in a manner that ensures that there is a negligible probability that the same value will be accidentally assigned to a different data object; if the application uses multiple issuers, collisions MUST be prevented among values produced by different issuers as well.'**
  String get jwtClaimJti;

  /// JWT aud claim tooltip description
  ///
  /// In en, this message translates to:
  /// **'Audience claim\nIdentifies the recipients that the JWT is intended for. Each principal intended to process the JWT MUST identify itself with a value in the audience claim.'**
  String get jwtClaimAud;

  /// JWT decode tab label
  ///
  /// In en, this message translates to:
  /// **'Decode'**
  String get jwtDecode;

  /// JWT encode tab label
  ///
  /// In en, this message translates to:
  /// **'Encode'**
  String get jwtEncode;

  /// Status badge when token is structurally valid
  ///
  /// In en, this message translates to:
  /// **'Valid JWT'**
  String get jwtValid;

  /// Status badge when token is malformed
  ///
  /// In en, this message translates to:
  /// **'Invalid token'**
  String get jwtInvalid;

  /// Status badge when signature check passes
  ///
  /// In en, this message translates to:
  /// **'Signature verified'**
  String get jwtSignatureVerified;

  /// Status badge when signature check fails
  ///
  /// In en, this message translates to:
  /// **'Invalid signature'**
  String get jwtSignatureInvalid;

  /// Secret key input field label
  ///
  /// In en, this message translates to:
  /// **'Secret'**
  String get jwtSecret;

  /// Checkbox label for base64-encoded secret
  ///
  /// In en, this message translates to:
  /// **'Base64 encoded'**
  String get jwtSecretBase64;

  /// Signature verification section title
  ///
  /// In en, this message translates to:
  /// **'Verify Signature'**
  String get jwtVerifySignature;

  /// Algorithm dropdown label in encode tab
  ///
  /// In en, this message translates to:
  /// **'Algorithm'**
  String get jwtAlgorithm;

  /// Generated token section title in encode tab
  ///
  /// In en, this message translates to:
  /// **'Generated Token'**
  String get jwtGeneratedToken;

  /// Payload editor label in encode tab
  ///
  /// In en, this message translates to:
  /// **'Payload'**
  String get jwtEncodePayload;

  /// Header editor label in encode tab
  ///
  /// In en, this message translates to:
  /// **'Header'**
  String get jwtEncodeHeader;

  /// Button that copies the decoded token into the encoder tab
  ///
  /// In en, this message translates to:
  /// **'Edit in Encoder'**
  String get jwtEditInEncoder;

  /// JWT nbf claim label
  ///
  /// In en, this message translates to:
  /// **'Not valid before: {date}'**
  String jwtNotValidBefore(String date);

  /// Warning text when nbf is in the future
  ///
  /// In en, this message translates to:
  /// **'Token not yet valid'**
  String get jwtNotYetValid;

  /// Warning banner for alg:none tokens
  ///
  /// In en, this message translates to:
  /// **'This token uses no signature (alg: none) and cannot be trusted.'**
  String get jwtInsecureAlgorithmWarning;

  /// Tooltip for the claims breakdown toggle button
  ///
  /// In en, this message translates to:
  /// **'Claims breakdown'**
  String get jwtClaimsBreakdown;

  /// Tooltip for the show raw JSON toggle button
  ///
  /// In en, this message translates to:
  /// **'Show JSON'**
  String get jwtShowJson;

  /// Hexadecimal number system label
  ///
  /// In en, this message translates to:
  /// **'Hex'**
  String get hex;

  /// Decimal number system label
  ///
  /// In en, this message translates to:
  /// **'Decimal'**
  String get decimal;

  /// Octal number system label
  ///
  /// In en, this message translates to:
  /// **'Octal'**
  String get octal;

  /// Binary number system label
  ///
  /// In en, this message translates to:
  /// **'Binary'**
  String get binary;

  /// Base64 encode mode label
  ///
  /// In en, this message translates to:
  /// **'Encode'**
  String get base64ModeEncode;

  /// Base64 decode mode label
  ///
  /// In en, this message translates to:
  /// **'Decode'**
  String get base64ModeDecode;

  /// JSON escape mode label
  ///
  /// In en, this message translates to:
  /// **'Escape'**
  String get jsonEscapeModeEscape;

  /// JSON unescape mode label
  ///
  /// In en, this message translates to:
  /// **'Unescape'**
  String get jsonEscapeModeUnescape;

  /// Hex to text conversion mode label
  ///
  /// In en, this message translates to:
  /// **'Hex to Text'**
  String get hexTextModeHexToText;

  /// Text to hex conversion mode label
  ///
  /// In en, this message translates to:
  /// **'Text to Hex'**
  String get hexTextModeTextToHex;

  /// JSON minify mode label
  ///
  /// In en, this message translates to:
  /// **'Minify'**
  String get jsonModeMinify;

  /// JSON format with 2-space indent label
  ///
  /// In en, this message translates to:
  /// **'2 Spaces'**
  String get jsonModeTwoSpaces;

  /// JSON format with 4-space indent label
  ///
  /// In en, this message translates to:
  /// **'4 Spaces'**
  String get jsonModeFourSpaces;

  /// JSON format with tab indent label
  ///
  /// In en, this message translates to:
  /// **'Tab'**
  String get jsonModeTab;

  /// Base64 tool name
  ///
  /// In en, this message translates to:
  /// **'BASE 64 encoder/decoder'**
  String get toolBase64Name;

  /// Base64 tool description
  ///
  /// In en, this message translates to:
  /// **'Encode or decode a String as base64'**
  String get toolBase64Description;

  /// JSON formatter tool name
  ///
  /// In en, this message translates to:
  /// **'JSON formatter'**
  String get toolJsonFormatterName;

  /// JSON formatter tool description
  ///
  /// In en, this message translates to:
  /// **'Prettify, minify or just validate a String as JSON'**
  String get toolJsonFormatterDescription;

  /// Base64 image tool name
  ///
  /// In en, this message translates to:
  /// **'BASE 64 Image encoder/decoder'**
  String get toolBase64ImageName;

  /// Base64 image tool description
  ///
  /// In en, this message translates to:
  /// **'Encode or decode an image as base64'**
  String get toolBase64ImageDescription;

  /// Number converter tool name
  ///
  /// In en, this message translates to:
  /// **'Number Converter'**
  String get toolNumberConverterName;

  /// Number converter tool description
  ///
  /// In en, this message translates to:
  /// **'Convert numbers from one base to another'**
  String get toolNumberConverterDescription;

  /// Hex to ASCII tool name
  ///
  /// In en, this message translates to:
  /// **'Hex to ASCII'**
  String get toolHexToAsciiName;

  /// Hex to ASCII tool description
  ///
  /// In en, this message translates to:
  /// **'Hex to ASCII conversion'**
  String get toolHexToAsciiDescription;

  /// JSON escape tool name
  ///
  /// In en, this message translates to:
  /// **'JSON escape/unescape'**
  String get toolJsonEscapeName;

  /// JSON escape tool description
  ///
  /// In en, this message translates to:
  /// **'Escape or unescape a JSON string'**
  String get toolJsonEscapeDescription;

  /// JWT debugger tool name
  ///
  /// In en, this message translates to:
  /// **'JWT Debugger'**
  String get toolJwtDebuggerName;

  /// JWT debugger tool description
  ///
  /// In en, this message translates to:
  /// **'JSON Web Token payload and header debugger'**
  String get toolJwtDebuggerDescription;

  /// URL encoder tool name
  ///
  /// In en, this message translates to:
  /// **'URL Encoder/Decoder'**
  String get toolUrlEncoderName;

  /// URL encoder tool description
  ///
  /// In en, this message translates to:
  /// **'Encode or decode URL components'**
  String get toolUrlEncoderDescription;

  /// Unix timestamp tool name
  ///
  /// In en, this message translates to:
  /// **'Unix Timestamp'**
  String get toolUnixTimestampName;

  /// Unix timestamp tool description
  ///
  /// In en, this message translates to:
  /// **'Convert between Unix timestamps and ISO 8601 dates'**
  String get toolUnixTimestampDescription;

  /// Section header showing the timestamp in multiple timezones
  ///
  /// In en, this message translates to:
  /// **'World clocks'**
  String get worldClocks;

  /// Query string parser tool name
  ///
  /// In en, this message translates to:
  /// **'Query String Parser'**
  String get toolQueryStringName;

  /// Query string parser tool description
  ///
  /// In en, this message translates to:
  /// **'Parse URL query strings into JSON'**
  String get toolQueryStringDescription;

  /// String inspector tool name
  ///
  /// In en, this message translates to:
  /// **'String Inspector'**
  String get toolStringInspectorName;

  /// String inspector tool description
  ///
  /// In en, this message translates to:
  /// **'Analyze strings: characters, bytes, words, lines'**
  String get toolStringInspectorDescription;

  /// UUID generator tool name
  ///
  /// In en, this message translates to:
  /// **'UUID Generator'**
  String get toolUuidGeneratorName;

  /// UUID generator tool description
  ///
  /// In en, this message translates to:
  /// **'Generate UUIDs (v1, v4, v7)'**
  String get toolUuidGeneratorDescription;

  /// Hash generator tool name
  ///
  /// In en, this message translates to:
  /// **'Hash Generator'**
  String get toolHashGeneratorName;

  /// Hash generator tool description
  ///
  /// In en, this message translates to:
  /// **'Generate MD5, SHA-1, SHA-256, SHA-512 and HMAC hashes'**
  String get toolHashGeneratorDescription;

  /// Case converter tool name
  ///
  /// In en, this message translates to:
  /// **'Case Converter'**
  String get toolCaseConverterName;

  /// Case converter tool description
  ///
  /// In en, this message translates to:
  /// **'Convert text between camelCase, snake_case, kebab-case and more'**
  String get toolCaseConverterDescription;

  /// HTTP status codes tool name
  ///
  /// In en, this message translates to:
  /// **'HTTP Status Codes'**
  String get toolHttpStatusName;

  /// HTTP status codes tool description
  ///
  /// In en, this message translates to:
  /// **'Reference for HTTP status codes and their meanings'**
  String get toolHttpStatusDescription;

  /// Cron expression tool name
  ///
  /// In en, this message translates to:
  /// **'Cron Expression'**
  String get toolCronExpressionName;

  /// Cron expression tool description
  ///
  /// In en, this message translates to:
  /// **'Parse cron expressions and preview next run times'**
  String get toolCronExpressionDescription;

  /// QR code generator tool name
  ///
  /// In en, this message translates to:
  /// **'QR Code Generator'**
  String get toolQrCodeName;

  /// QR code generator tool description
  ///
  /// In en, this message translates to:
  /// **'Generate QR codes from any text or URL'**
  String get toolQrCodeDescription;

  /// Placeholder text for the XPath query field in the XML formatter
  ///
  /// In en, this message translates to:
  /// **'XPath query  (e.g. //book[@category=\'cooking\'])'**
  String get xmlQueryHint;

  /// Tooltip for the button that clears the XPath query and restores the full XML
  ///
  /// In en, this message translates to:
  /// **'Clear query'**
  String get xmlQueryClear;

  /// Error text shown when the XPath expression is syntactically invalid
  ///
  /// In en, this message translates to:
  /// **'Invalid expression'**
  String get xmlQueryInvalid;

  /// Placeholder text for the JSONPath query field in the JSON formatter
  ///
  /// In en, this message translates to:
  /// **'JSONPath query  (e.g. \$.store.book[*].title)'**
  String get jsonQueryHint;

  /// Tooltip for the button that clears the JSONPath query and restores the full JSON
  ///
  /// In en, this message translates to:
  /// **'Clear query'**
  String get jsonQueryClear;

  /// Error text shown when the JSONPath expression is syntactically invalid
  ///
  /// In en, this message translates to:
  /// **'Invalid expression'**
  String get jsonQueryInvalid;

  /// JSON to YAML conversion mode label
  ///
  /// In en, this message translates to:
  /// **'JSON → YAML'**
  String get jsonYamlModeJsonToYaml;

  /// YAML to JSON conversion mode label
  ///
  /// In en, this message translates to:
  /// **'YAML → JSON'**
  String get jsonYamlModeYamlToJson;

  /// XML formatter tool name
  ///
  /// In en, this message translates to:
  /// **'XML Formatter'**
  String get toolXmlFormatterName;

  /// XML formatter tool description
  ///
  /// In en, this message translates to:
  /// **'Prettify, minify or validate XML'**
  String get toolXmlFormatterDescription;

  /// YAML formatter tool name
  ///
  /// In en, this message translates to:
  /// **'YAML Formatter'**
  String get toolYamlFormatterName;

  /// YAML formatter tool description
  ///
  /// In en, this message translates to:
  /// **'Format and validate YAML'**
  String get toolYamlFormatterDescription;

  /// JSON/YAML converter tool name
  ///
  /// In en, this message translates to:
  /// **'JSON ↔ YAML'**
  String get toolJsonYamlConverterName;

  /// JSON/YAML converter tool description
  ///
  /// In en, this message translates to:
  /// **'Convert between JSON and YAML'**
  String get toolJsonYamlConverterDescription;

  /// MIME type lookup tool name
  ///
  /// In en, this message translates to:
  /// **'MIME Types'**
  String get toolMimeLookupName;

  /// MIME type lookup tool description
  ///
  /// In en, this message translates to:
  /// **'Look up MIME types by file extension'**
  String get toolMimeLookupDescription;

  /// MAC address tool name
  ///
  /// In en, this message translates to:
  /// **'MAC Address'**
  String get toolMacAddressName;

  /// MAC address tool description
  ///
  /// In en, this message translates to:
  /// **'Look up OUI vendor or generate a random MAC address'**
  String get toolMacAddressDescription;

  /// HTML entity encoder/decoder tool name
  ///
  /// In en, this message translates to:
  /// **'HTML Entity Encode/Decode'**
  String get toolHtmlEntityName;

  /// HTML entity encoder/decoder tool description
  ///
  /// In en, this message translates to:
  /// **'Encode or decode HTML entities'**
  String get toolHtmlEntityDescription;

  /// Regex tester tool name
  ///
  /// In en, this message translates to:
  /// **'Regex Tester'**
  String get toolRegexTesterName;

  /// Regex tester tool description
  ///
  /// In en, this message translates to:
  /// **'Test regular expressions with live match highlighting'**
  String get toolRegexTesterDescription;

  /// WiFi QR code generator tool name
  ///
  /// In en, this message translates to:
  /// **'WiFi QR Code'**
  String get toolWifiQrName;

  /// WiFi QR code generator tool description
  ///
  /// In en, this message translates to:
  /// **'Generate a QR code to share WiFi credentials'**
  String get toolWifiQrDescription;

  /// Docker run to Compose converter tool name
  ///
  /// In en, this message translates to:
  /// **'Docker Run → Compose'**
  String get toolDockerRunComposeName;

  /// Docker run to Compose converter tool description
  ///
  /// In en, this message translates to:
  /// **'Convert a docker run command to a Docker Compose file'**
  String get toolDockerRunComposeDescription;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get settingsTools;

  /// No description provided for @settingsBehavior.
  ///
  /// In en, this message translates to:
  /// **'Behavior'**
  String get settingsBehavior;

  /// No description provided for @settingsKeyboard.
  ///
  /// In en, this message translates to:
  /// **'Keyboard'**
  String get settingsKeyboard;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsCustomizeTools.
  ///
  /// In en, this message translates to:
  /// **'Customize tools'**
  String get settingsCustomizeTools;

  /// No description provided for @settingsCustomizeToolsHint.
  ///
  /// In en, this message translates to:
  /// **'Show, hide and reorder sidebar tools'**
  String get settingsCustomizeToolsHint;

  /// No description provided for @settingsAutoRun.
  ///
  /// In en, this message translates to:
  /// **'Process as you type'**
  String get settingsAutoRun;

  /// No description provided for @settingsAutoRunHint.
  ///
  /// In en, this message translates to:
  /// **'Disable for expensive tools to use Run button instead'**
  String get settingsAutoRunHint;

  /// No description provided for @settingsWrapOutput.
  ///
  /// In en, this message translates to:
  /// **'Wrap output'**
  String get settingsWrapOutput;

  /// No description provided for @settingsWrapOutputHint.
  ///
  /// In en, this message translates to:
  /// **'Wrap long lines in output fields'**
  String get settingsWrapOutputHint;

  /// No description provided for @settingsSample.
  ///
  /// In en, this message translates to:
  /// **'Show example input'**
  String get settingsSample;

  /// No description provided for @settingsSampleHint.
  ///
  /// In en, this message translates to:
  /// **'Fill tools with an example when they have no saved input'**
  String get settingsSampleHint;

  /// No description provided for @settingsClearInputs.
  ///
  /// In en, this message translates to:
  /// **'Clear saved inputs'**
  String get settingsClearInputs;

  /// No description provided for @settingsClearInputsHint.
  ///
  /// In en, this message translates to:
  /// **'Erase the text tools remember between sessions'**
  String get settingsClearInputsHint;

  /// No description provided for @settingsClearInputsConfirm.
  ///
  /// In en, this message translates to:
  /// **'This deletes the text saved by every tool and can\'t be undone. Text in the tool that is open now stays until you leave it.'**
  String get settingsClearInputsConfirm;

  /// No description provided for @settingsLicenses.
  ///
  /// In en, this message translates to:
  /// **'Licenses'**
  String get settingsLicenses;

  /// No description provided for @settingsCompact.
  ///
  /// In en, this message translates to:
  /// **'Compact mode'**
  String get settingsCompact;

  /// No description provided for @settingsCompactHint.
  ///
  /// In en, this message translates to:
  /// **'Reduce spacing and density'**
  String get settingsCompactHint;

  /// No description provided for @settingsAccent.
  ///
  /// In en, this message translates to:
  /// **'Accent color'**
  String get settingsAccent;

  /// No description provided for @settingsAccentSystem.
  ///
  /// In en, this message translates to:
  /// **'System (follow OS)'**
  String get settingsAccentSystem;

  /// No description provided for @settingsEditorTheme.
  ///
  /// In en, this message translates to:
  /// **'Code editor theme'**
  String get settingsEditorTheme;

  /// No description provided for @settingsEditorThemeHint.
  ///
  /// In en, this message translates to:
  /// **'Syntax highlighting theme for code editors'**
  String get settingsEditorThemeHint;

  /// No description provided for @settingsFollowSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get settingsFollowSystem;

  /// No description provided for @settingsShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Keyboard Shortcuts'**
  String get settingsShortcuts;

  /// No description provided for @shortcutPalette.
  ///
  /// In en, this message translates to:
  /// **'Open palette'**
  String get shortcutPalette;

  /// No description provided for @shortcutRun.
  ///
  /// In en, this message translates to:
  /// **'Run tool'**
  String get shortcutRun;

  /// No description provided for @shortcutToggleWindow.
  ///
  /// In en, this message translates to:
  /// **'Toggle window (global)'**
  String get shortcutToggleWindow;

  /// No description provided for @sidebarExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand sidebar'**
  String get sidebarExpand;

  /// No description provided for @sidebarCollapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse sidebar'**
  String get sidebarCollapse;

  /// No description provided for @clipboardNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No clipboard match'**
  String get clipboardNoMatch;

  /// No description provided for @paletteEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tools match'**
  String get paletteEmpty;

  /// No description provided for @paletteHint.
  ///
  /// In en, this message translates to:
  /// **'Search tools…'**
  String get paletteHint;

  /// No description provided for @paletteHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden — will be shown when opened'**
  String get paletteHidden;

  /// No description provided for @run.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get run;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In en, this message translates to:
  /// **'Copied!'**
  String get copied;

  /// No description provided for @saveOutput.
  ///
  /// In en, this message translates to:
  /// **'Save output'**
  String get saveOutput;

  /// No description provided for @saveToFile.
  ///
  /// In en, this message translates to:
  /// **'Save to file…'**
  String get saveToFile;

  /// No description provided for @wrapDisable.
  ///
  /// In en, this message translates to:
  /// **'Disable line wrap'**
  String get wrapDisable;

  /// No description provided for @wrapEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable line wrap'**
  String get wrapEnable;

  /// No description provided for @dropFile.
  ///
  /// In en, this message translates to:
  /// **'Drop file to load'**
  String get dropFile;

  /// No description provided for @pasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get pasteFromClipboard;

  /// No description provided for @saveAsPng.
  ///
  /// In en, this message translates to:
  /// **'Save as PNG'**
  String get saveAsPng;

  /// No description provided for @qrSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save QR Code'**
  String get qrSaveTitle;

  /// No description provided for @qrSaved.
  ///
  /// In en, this message translates to:
  /// **'QR code saved'**
  String get qrSaved;

  /// No description provided for @qrInput.
  ///
  /// In en, this message translates to:
  /// **'Text or URL'**
  String get qrInput;

  /// No description provided for @qrEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter text above to generate a QR code'**
  String get qrEmpty;

  /// No description provided for @qrStyle.
  ///
  /// In en, this message translates to:
  /// **'Style: '**
  String get qrStyle;

  /// No description provided for @qrStyleSmooth.
  ///
  /// In en, this message translates to:
  /// **'Smooth'**
  String get qrStyleSmooth;

  /// No description provided for @qrStyleSquares.
  ///
  /// In en, this message translates to:
  /// **'Squares'**
  String get qrStyleSquares;

  /// No description provided for @qrStyleDots.
  ///
  /// In en, this message translates to:
  /// **'Dots'**
  String get qrStyleDots;

  /// No description provided for @qrErrorCorrection.
  ///
  /// In en, this message translates to:
  /// **'Error correction: '**
  String get qrErrorCorrection;

  /// No description provided for @qrErrorCorrectionHint.
  ///
  /// In en, this message translates to:
  /// **'L = 7%  ·  M = 15%  ·  Q = 25%  ·  H = 30% data recovery'**
  String get qrErrorCorrectionHint;

  /// No description provided for @qrCorners.
  ///
  /// In en, this message translates to:
  /// **'Corners'**
  String get qrCorners;

  /// No description provided for @qrDensity.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get qrDensity;

  /// No description provided for @qrFill.
  ///
  /// In en, this message translates to:
  /// **'Fill: '**
  String get qrFill;

  /// No description provided for @qrFillSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get qrFillSolid;

  /// No description provided for @qrFillGradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get qrFillGradient;

  /// No description provided for @wifiSsid.
  ///
  /// In en, this message translates to:
  /// **'Network name (SSID)'**
  String get wifiSsid;

  /// No description provided for @wifiPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get wifiPassword;

  /// No description provided for @wifiSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get wifiSecurity;

  /// No description provided for @wifiHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden network'**
  String get wifiHidden;

  /// No description provided for @wifiEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a network name to generate the QR code'**
  String get wifiEmpty;

  /// No description provided for @macLookupTab.
  ///
  /// In en, this message translates to:
  /// **'OUI Lookup'**
  String get macLookupTab;

  /// No description provided for @generate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get generate;

  /// No description provided for @macInput.
  ///
  /// In en, this message translates to:
  /// **'MAC address or OUI prefix'**
  String get macInput;

  /// No description provided for @macCopyVendor.
  ///
  /// In en, this message translates to:
  /// **'Copy vendor'**
  String get macCopyVendor;

  /// No description provided for @macFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get macFormat;

  /// No description provided for @macLocalUnicast.
  ///
  /// In en, this message translates to:
  /// **'Locally administered, unicast'**
  String get macLocalUnicast;

  /// No description provided for @uuidCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get uuidCount;

  /// No description provided for @uuidCountHint.
  ///
  /// In en, this message translates to:
  /// **'Number of UUIDs'**
  String get uuidCountHint;

  /// No description provided for @timestampInput.
  ///
  /// In en, this message translates to:
  /// **'Unix timestamp (seconds)'**
  String get timestampInput;

  /// No description provided for @timestampDate.
  ///
  /// In en, this message translates to:
  /// **'ISO 8601 date (UTC)'**
  String get timestampDate;

  /// No description provided for @timestampNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get timestampNow;

  /// No description provided for @timestampMilliseconds.
  ///
  /// In en, this message translates to:
  /// **'Milliseconds'**
  String get timestampMilliseconds;

  /// No description provided for @timestampRelative.
  ///
  /// In en, this message translates to:
  /// **'Relative'**
  String get timestampRelative;

  /// No description provided for @inspectorInput.
  ///
  /// In en, this message translates to:
  /// **'Text to inspect'**
  String get inspectorInput;

  /// No description provided for @statChars.
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get statChars;

  /// No description provided for @statCharsNoSpaces.
  ///
  /// In en, this message translates to:
  /// **'Characters (no spaces)'**
  String get statCharsNoSpaces;

  /// No description provided for @statWords.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get statWords;

  /// No description provided for @statLines.
  ///
  /// In en, this message translates to:
  /// **'Lines'**
  String get statLines;

  /// No description provided for @statSentences.
  ///
  /// In en, this message translates to:
  /// **'Sentences'**
  String get statSentences;

  /// No description provided for @statParagraphs.
  ///
  /// In en, this message translates to:
  /// **'Paragraphs'**
  String get statParagraphs;

  /// No description provided for @statUniqueChars.
  ///
  /// In en, this message translates to:
  /// **'Unique characters'**
  String get statUniqueChars;

  /// No description provided for @cronInput.
  ///
  /// In en, this message translates to:
  /// **'Cron expression'**
  String get cronInput;

  /// No description provided for @cronReferenceShow.
  ///
  /// In en, this message translates to:
  /// **'Cron reference'**
  String get cronReferenceShow;

  /// No description provided for @cronReferenceHide.
  ///
  /// In en, this message translates to:
  /// **'Hide reference'**
  String get cronReferenceHide;

  /// No description provided for @regexTestInput.
  ///
  /// In en, this message translates to:
  /// **'Test input'**
  String get regexTestInput;

  /// No description provided for @regexPattern.
  ///
  /// In en, this message translates to:
  /// **'Regular expression'**
  String get regexPattern;

  /// No description provided for @regexCaseSensitive.
  ///
  /// In en, this message translates to:
  /// **'Case sensitive'**
  String get regexCaseSensitive;

  /// No description provided for @regexMultiline.
  ///
  /// In en, this message translates to:
  /// **'Multiline'**
  String get regexMultiline;

  /// No description provided for @regexDotAll.
  ///
  /// In en, this message translates to:
  /// **'Dot-all'**
  String get regexDotAll;

  /// No description provided for @regexCheatsheetShow.
  ///
  /// In en, this message translates to:
  /// **'Regex cheatsheet'**
  String get regexCheatsheetShow;

  /// No description provided for @regexCheatsheetHide.
  ///
  /// In en, this message translates to:
  /// **'Hide cheatsheet'**
  String get regexCheatsheetHide;

  /// No description provided for @regexEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter a regular expression above'**
  String get regexEmpty;

  /// No description provided for @regexFixPattern.
  ///
  /// In en, this message translates to:
  /// **'Fix the pattern to see matches'**
  String get regexFixPattern;

  /// No description provided for @regexSlow.
  ///
  /// In en, this message translates to:
  /// **'This pattern is taking a long time…'**
  String get regexSlow;

  /// No description provided for @regexStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get regexStop;

  /// No description provided for @regexStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped. Edit the pattern or text to try again'**
  String get regexStopped;

  /// No description provided for @regexNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get regexNoMatches;

  /// No description provided for @queryStringInput.
  ///
  /// In en, this message translates to:
  /// **'Query string or URL'**
  String get queryStringInput;

  /// No description provided for @caseInput.
  ///
  /// In en, this message translates to:
  /// **'Input text'**
  String get caseInput;

  /// No description provided for @caseInputHint.
  ///
  /// In en, this message translates to:
  /// **'some text to convert'**
  String get caseInputHint;

  /// No description provided for @mimeSearch.
  ///
  /// In en, this message translates to:
  /// **'Search MIME types'**
  String get mimeSearch;

  /// No description provided for @mimeCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy MIME type'**
  String get mimeCopy;

  /// No description provided for @httpSearch.
  ///
  /// In en, this message translates to:
  /// **'Search status codes'**
  String get httpSearch;

  /// No description provided for @httpSearchHint.
  ///
  /// In en, this message translates to:
  /// **'404, Not Found, redirect…'**
  String get httpSearchHint;

  /// No description provided for @htmlEncodeNonAscii.
  ///
  /// In en, this message translates to:
  /// **'Encode non-ASCII'**
  String get htmlEncodeNonAscii;

  /// No description provided for @hashHmacKey.
  ///
  /// In en, this message translates to:
  /// **'HMAC key (optional)'**
  String get hashHmacKey;

  /// No description provided for @urlTypeComponent.
  ///
  /// In en, this message translates to:
  /// **'Component'**
  String get urlTypeComponent;

  /// No description provided for @urlTypeFull.
  ///
  /// In en, this message translates to:
  /// **'Full URL'**
  String get urlTypeFull;

  /// No description provided for @jwtLoadSample.
  ///
  /// In en, this message translates to:
  /// **'Load sample token'**
  String get jwtLoadSample;

  /// No description provided for @jwtSignature.
  ///
  /// In en, this message translates to:
  /// **'Signature'**
  String get jwtSignature;

  /// No description provided for @jwtMalformedHint.
  ///
  /// In en, this message translates to:
  /// **'Token structure is malformed or not a valid JWT'**
  String get jwtMalformedHint;

  /// No description provided for @jwtVerifiedHint.
  ///
  /// In en, this message translates to:
  /// **'Signature is valid — verified using the provided HMAC secret'**
  String get jwtVerifiedHint;

  /// No description provided for @jwtSignatureInvalidHint.
  ///
  /// In en, this message translates to:
  /// **'Signature check failed — the secret or token is incorrect'**
  String get jwtSignatureInvalidHint;

  /// No description provided for @jwtEnterSecretHint.
  ///
  /// In en, this message translates to:
  /// **'Token structure is valid — enter a secret to verify the signature'**
  String get jwtEnterSecretHint;

  /// No description provided for @jwtEncodeNeedsSecret.
  ///
  /// In en, this message translates to:
  /// **'Enter a secret to generate a token'**
  String get jwtEncodeNeedsSecret;

  /// No description provided for @jwtEncodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid payload or header JSON'**
  String get jwtEncodeInvalid;

  /// No description provided for @jsonValid.
  ///
  /// In en, this message translates to:
  /// **'Valid JSON'**
  String get jsonValid;

  /// No description provided for @jsonInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid JSON'**
  String get jsonInvalid;

  /// No description provided for @categoryEncoders.
  ///
  /// In en, this message translates to:
  /// **'Encoders'**
  String get categoryEncoders;

  /// No description provided for @categoryFormatters.
  ///
  /// In en, this message translates to:
  /// **'Formatters'**
  String get categoryFormatters;

  /// No description provided for @categoryConverters.
  ///
  /// In en, this message translates to:
  /// **'Converters'**
  String get categoryConverters;

  /// No description provided for @categoryGenerators.
  ///
  /// In en, this message translates to:
  /// **'Generators'**
  String get categoryGenerators;

  /// No description provided for @categoryInspectors.
  ///
  /// In en, this message translates to:
  /// **'Inspectors'**
  String get categoryInspectors;

  /// No description provided for @categoryNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get categoryNetwork;

  /// No description provided for @categoryReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get categoryReference;

  /// No description provided for @paletteGoTo.
  ///
  /// In en, this message translates to:
  /// **'Go to {tool}…'**
  String paletteGoTo(String tool);

  /// No description provided for @clipboardOpenIn.
  ///
  /// In en, this message translates to:
  /// **'Open in {tool}'**
  String clipboardOpenIn(String tool);

  /// No description provided for @savedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String savedTo(String path);

  /// No description provided for @regexMatchCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 match} other{{count} matches}}'**
  String regexMatchCount(int count);

  /// No description provided for @regexMatchCountCapped.
  ///
  /// In en, this message translates to:
  /// **'{count} matches (showing first {count})'**
  String regexMatchCountCapped(int count);

  /// No description provided for @cronEveryMinute.
  ///
  /// In en, this message translates to:
  /// **'every minute'**
  String get cronEveryMinute;

  /// No description provided for @cronEveryNMinutes.
  ///
  /// In en, this message translates to:
  /// **'every {n} minutes'**
  String cronEveryNMinutes(int n);

  /// No description provided for @cronAtMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{at minute {list}} other{at minutes {list}}}'**
  String cronAtMinutes(int count, String list);

  /// No description provided for @cronOfEveryHour.
  ///
  /// In en, this message translates to:
  /// **'{minutes} of every hour'**
  String cronOfEveryHour(String minutes);

  /// No description provided for @cronEveryNHours.
  ///
  /// In en, this message translates to:
  /// **'every {n} hours'**
  String cronEveryNHours(int n);

  /// No description provided for @cronDuringHours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{during hour {list}} other{during hours {list}}}'**
  String cronDuringHours(int count, String list);

  /// No description provided for @cronAtTime.
  ///
  /// In en, this message translates to:
  /// **'at {time}'**
  String cronAtTime(int hour, String time);

  /// No description provided for @cronEveryDay.
  ///
  /// In en, this message translates to:
  /// **'every day'**
  String get cronEveryDay;

  /// No description provided for @cronEveryNDays.
  ///
  /// In en, this message translates to:
  /// **'every {n} days'**
  String cronEveryNDays(int n);

  /// No description provided for @cronOnDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{on day {list} of the month} other{on days {list} of the month}}'**
  String cronOnDays(int count, String list);

  /// No description provided for @cronOnWeekdays.
  ///
  /// In en, this message translates to:
  /// **'on {list}'**
  String cronOnWeekdays(String list);

  /// No description provided for @cronInMonths.
  ///
  /// In en, this message translates to:
  /// **'in {list}'**
  String cronInMonths(String list);

  /// No description provided for @cronFromTo.
  ///
  /// In en, this message translates to:
  /// **'from {from} to {to}'**
  String cronFromTo(String from, String to);

  /// No description provided for @cronRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String cronRange(String from, String to);

  /// No description provided for @cronErrorFieldCount.
  ///
  /// In en, this message translates to:
  /// **'Expected 5 fields, got {count}'**
  String cronErrorFieldCount(int count);

  /// No description provided for @cronErrorStep.
  ///
  /// In en, this message translates to:
  /// **'Invalid step in \"{field}\"'**
  String cronErrorStep(String field);

  /// No description provided for @cronErrorRange.
  ///
  /// In en, this message translates to:
  /// **'Value out of range [{min}–{max}] in \"{field}\"'**
  String cronErrorRange(int min, int max, String field);

  /// No description provided for @cronErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid expression'**
  String get cronErrorInvalid;

  /// No description provided for @cronRunDatePattern.
  ///
  /// In en, this message translates to:
  /// **'EEE, MMM d \'at\' HH:mm'**
  String get cronRunDatePattern;

  /// No description provided for @cronInWeeks.
  ///
  /// In en, this message translates to:
  /// **'in {n}w'**
  String cronInWeeks(int n);

  /// No description provided for @cronInDays.
  ///
  /// In en, this message translates to:
  /// **'in {n}d'**
  String cronInDays(int n);

  /// No description provided for @cronInHours.
  ///
  /// In en, this message translates to:
  /// **'in {n}h'**
  String cronInHours(int n);

  /// No description provided for @cronInMinutes.
  ///
  /// In en, this message translates to:
  /// **'in {n}m'**
  String cronInMinutes(int n);

  /// No description provided for @cronSoon.
  ///
  /// In en, this message translates to:
  /// **'soon'**
  String get cronSoon;

  /// No description provided for @cronFieldLabels.
  ///
  /// In en, this message translates to:
  /// **'min,hour,day,mon,wkd'**
  String get cronFieldLabels;

  /// No description provided for @cronRefFields.
  ///
  /// In en, this message translates to:
  /// **'Fields'**
  String get cronRefFields;

  /// No description provided for @cronRefDiagram.
  ///
  /// In en, this message translates to:
  /// **'┌─────────── minute (0 - 59)\n│ ┌───────── hour (0 - 23)\n│ │ ┌─────── day of month (1 - 31)\n│ │ │ ┌───── month (1 - 12)\n│ │ │ │ ┌─── day of week (0 - 6, Sun=0)\n│ │ │ │ │\n* * * * *'**
  String get cronRefDiagram;

  /// No description provided for @cronRefNames.
  ///
  /// In en, this message translates to:
  /// **'Month and weekday also accept names: jan–dec, sun–sat.'**
  String get cronRefNames;

  /// No description provided for @cronRefOperators.
  ///
  /// In en, this message translates to:
  /// **'Operators'**
  String get cronRefOperators;

  /// No description provided for @cronRefAny.
  ///
  /// In en, this message translates to:
  /// **'Any value'**
  String get cronRefAny;

  /// No description provided for @cronRefAnyExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. * * * * *  → every minute'**
  String get cronRefAnyExample;

  /// No description provided for @cronRefRange.
  ///
  /// In en, this message translates to:
  /// **'Range of values'**
  String get cronRefRange;

  /// No description provided for @cronRefRangeExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1-5 * * * *  → minutes 1 through 5'**
  String get cronRefRangeExample;

  /// No description provided for @cronRefList.
  ///
  /// In en, this message translates to:
  /// **'List of values'**
  String get cronRefList;

  /// No description provided for @cronRefListExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. 1,30 * * * *  → at minutes 1 and 30'**
  String get cronRefListExample;

  /// No description provided for @cronRefStep.
  ///
  /// In en, this message translates to:
  /// **'Step values'**
  String get cronRefStep;

  /// No description provided for @cronRefStepExample.
  ///
  /// In en, this message translates to:
  /// **'e.g. */10 * * * *  → every 10 minutes'**
  String get cronRefStepExample;

  /// No description provided for @cronRefAliases.
  ///
  /// In en, this message translates to:
  /// **'Special strings'**
  String get cronRefAliases;

  /// No description provided for @cronRefYearly.
  ///
  /// In en, this message translates to:
  /// **'Once a year, Jan 1 at midnight'**
  String get cronRefYearly;

  /// No description provided for @cronRefSameAs.
  ///
  /// In en, this message translates to:
  /// **'Same as {alias}'**
  String cronRefSameAs(String alias);

  /// No description provided for @cronRefMonthly.
  ///
  /// In en, this message translates to:
  /// **'Once a month, 1st at midnight'**
  String get cronRefMonthly;

  /// No description provided for @cronRefWeekly.
  ///
  /// In en, this message translates to:
  /// **'Once a week, Sunday at midnight'**
  String get cronRefWeekly;

  /// No description provided for @cronRefDaily.
  ///
  /// In en, this message translates to:
  /// **'Once a day at midnight'**
  String get cronRefDaily;

  /// No description provided for @cronRefHourly.
  ///
  /// In en, this message translates to:
  /// **'Once an hour, at the start'**
  String get cronRefHourly;

  /// No description provided for @cronRefReboot.
  ///
  /// In en, this message translates to:
  /// **'Run once at system startup'**
  String get cronRefReboot;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
