// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get search => 'Buscar...';

  @override
  String get settings => 'Configuración';

  @override
  String get input => 'Entrada';

  @override
  String get output => 'Salida';

  @override
  String get sample => 'Ejemplo';

  @override
  String get clear => 'Limpiar';

  @override
  String get format => 'Formatear';

  @override
  String get loadImage => 'Cargar imagen';

  @override
  String get loadFile => 'Cargar archivo';

  @override
  String get save => 'Guardar';

  @override
  String get encoding => 'Codificación';

  @override
  String get copyToClipboard => 'Copiar al portapapeles';

  @override
  String get imageSaved => 'Imagen guardada';

  @override
  String get selectOutputFile => 'Por favor seleccione un archivo de salida:';

  @override
  String get pasteBase64FromClipboard => 'Pegar imagen base 64 codificada desde el portapapeles';

  @override
  String get copyBase64ToClipboard => 'Copiar imagen base 64 codificada al portapapeles';

  @override
  String get pasteImageFromClipboard => 'Pegar imagen desde el portapapeles';

  @override
  String get copyImageToClipboard => 'Copiar imagen al portapapeles';

  @override
  String get jwtTokenLabel => 'Token JWT';

  @override
  String get whatIsJwt => '¿Qué es un token web JSON?';

  @override
  String issuedOn(String date) {
    return 'Emitido el: $date';
  }

  @override
  String expiredOn(String date) {
    return 'Expirado el: $date';
  }

  @override
  String expiresOn(String date, String remaining) {
    return 'Expira el: $date en $remaining';
  }

  @override
  String get jwtPayload => 'Carga útil';

  @override
  String get jwtHeader => 'Encabezado';

  @override
  String get jwtClaimIss =>
      'Claim del emisor\nIdentifica el principal que emitió el JWT. El procesamiento de este claim generalmente es específico de la aplicación.';

  @override
  String get jwtClaimSub =>
      'Claim del sujeto\nIdentifica el principal que es el sujeto del JWT. Los claims en un JWT son normalmente declaraciones sobre el sujeto. El valor del sujeto DEBE estar restringido para ser localmente único en el contexto del emisor o ser globalmente único. El procesamiento de este claim generalmente es específico de la aplicación.';

  @override
  String get jwtClaimExp =>
      'Claim de tiempo de expiración\nIdentifica el tiempo de expiración tras el cual el JWT NO DEBE ser aceptado para procesamiento. El procesamiento del claim \'exp\' requiere que la fecha/hora actual DEBE ser antes de la fecha/hora de expiración indicada en el claim \'exp\'.';

  @override
  String get jwtClaimNbf =>
      'Claim de no antes de\nIdentifica el tiempo antes del cual el JWT NO DEBE ser aceptado para procesamiento. El procesamiento del claim \'nbf\' requiere que la fecha/hora actual DEBE ser después o igual a la fecha/hora indicada en el claim \'nbf\'.';

  @override
  String get jwtClaimIat =>
      'Claim de emitido en\nIdentifica el tiempo en el que se emitió el JWT. Este claim puede usarse para determinar la antigüedad del JWT.';

  @override
  String get jwtClaimJti =>
      'Claim de ID del JWT\nProporciona un identificador único para el JWT. El valor del identificador DEBE asignarse de manera que garantice una probabilidad insignificante de que el mismo valor sea asignado accidentalmente a otro objeto de datos.';

  @override
  String get jwtClaimAud =>
      'Claim de audiencia\nIdentifica los destinatarios para los que está destinado el JWT. Cada principal que pretenda procesar el JWT DEBE identificarse con un valor en el claim de audiencia.';

  @override
  String get jwtDecode => 'Decodificar';

  @override
  String get jwtEncode => 'Codificar';

  @override
  String get jwtValid => 'JWT válido';

  @override
  String get jwtInvalid => 'Token no válido';

  @override
  String get jwtSignatureVerified => 'Firma verificada';

  @override
  String get jwtSignatureInvalid => 'Firma no válida';

  @override
  String get jwtSecret => 'Secreto';

  @override
  String get jwtSecretBase64 => 'Codificado en Base64';

  @override
  String get jwtVerifySignature => 'Verificar firma';

  @override
  String get jwtAlgorithm => 'Algoritmo';

  @override
  String get jwtGeneratedToken => 'Token generado';

  @override
  String get jwtEncodePayload => 'Carga útil';

  @override
  String get jwtEncodeHeader => 'Encabezado';

  @override
  String get jwtEditInEncoder => 'Editar en el codificador';

  @override
  String jwtNotValidBefore(String date) {
    return 'No válido antes de: $date';
  }

  @override
  String get jwtNotYetValid => 'El token aún no es válido';

  @override
  String get jwtInsecureAlgorithmWarning => 'Este token no tiene firma (alg: none) y no es de confianza.';

  @override
  String get jwtClaimsBreakdown => 'Desglose de claims';

  @override
  String get jwtShowJson => 'Mostrar JSON';

  @override
  String get hex => 'Hexadecimal';

  @override
  String get decimal => 'Decimal';

  @override
  String get octal => 'Octal';

  @override
  String get binary => 'Binario';

  @override
  String get base64ModeEncode => 'Codificar';

  @override
  String get base64ModeDecode => 'Decodificar';

  @override
  String get jsonEscapeModeEscape => 'Escapar';

  @override
  String get jsonEscapeModeUnescape => 'Desescapar';

  @override
  String get hexTextModeHexToText => 'Hex a Texto';

  @override
  String get hexTextModeTextToHex => 'Texto a Hex';

  @override
  String get jsonModeMinify => 'Minificar';

  @override
  String get jsonModeTwoSpaces => '2 Espacios';

  @override
  String get jsonModeFourSpaces => '4 Espacios';

  @override
  String get jsonModeTab => 'Tabulación';

  @override
  String get toolBase64Name => 'Codificador/decodificador BASE 64';

  @override
  String get toolBase64Description => 'Codifica o decodifica una cadena en base64';

  @override
  String get toolJsonFormatterName => 'Formateador JSON';

  @override
  String get toolJsonFormatterDescription => 'Embellece, minifica o valida una cadena JSON';

  @override
  String get toolBase64ImageName => 'Codificador/decodificador de imágenes BASE 64';

  @override
  String get toolBase64ImageDescription => 'Codifica o decodifica una imagen en base64';

  @override
  String get toolNumberConverterName => 'Convertidor de números';

  @override
  String get toolNumberConverterDescription => 'Convierte números de una base a otra';

  @override
  String get toolHexToAsciiName => 'Hex a ASCII';

  @override
  String get toolHexToAsciiDescription => 'Conversión de Hex a ASCII';

  @override
  String get toolJsonEscapeName => 'Escapado/desescapado JSON';

  @override
  String get toolJsonEscapeDescription => 'Escapa o desescapa una cadena JSON';

  @override
  String get toolJwtDebuggerName => 'Depurador JWT';

  @override
  String get toolJwtDebuggerDescription => 'Depurador de carga útil y encabezado de Token Web JSON';

  @override
  String get toolUrlEncoderName => 'Codificador/Decodificador URL';

  @override
  String get toolUrlEncoderDescription => 'Codifica o decodifica componentes de URL';

  @override
  String get toolUnixTimestampName => 'Marca de tiempo Unix';

  @override
  String get toolUnixTimestampDescription => 'Convierte entre marcas de tiempo Unix y fechas ISO 8601';

  @override
  String get worldClocks => 'Husos horarios';

  @override
  String get toolQueryStringName => 'Analizador de cadena de consulta';

  @override
  String get toolQueryStringDescription => 'Analiza cadenas de consulta URL en JSON';

  @override
  String get toolStringInspectorName => 'Inspector de cadenas';

  @override
  String get toolStringInspectorDescription => 'Analiza cadenas: caracteres, bytes, palabras, líneas';

  @override
  String get toolUuidGeneratorName => 'Generador de UUID';

  @override
  String get toolUuidGeneratorDescription => 'Genera UUIDs (v1, v4, v7)';

  @override
  String get toolHashGeneratorName => 'Generador de Hash';

  @override
  String get toolHashGeneratorDescription => 'Genera hashes MD5, SHA-1, SHA-256, SHA-512 y HMAC';

  @override
  String get toolCaseConverterName => 'Convertidor de Case';

  @override
  String get toolCaseConverterDescription => 'Convierte texto entre camelCase, snake_case, kebab-case y más';

  @override
  String get toolHttpStatusName => 'Códigos de estado HTTP';

  @override
  String get toolHttpStatusDescription => 'Referencia de códigos de estado HTTP y sus significados';

  @override
  String get toolCronExpressionName => 'Expresión Cron';

  @override
  String get toolCronExpressionDescription => 'Analiza expresiones cron y previsualiza las próximas ejecuciones';

  @override
  String get toolQrCodeName => 'Generador de código QR';

  @override
  String get toolQrCodeDescription => 'Genera códigos QR desde cualquier texto o URL';

  @override
  String get xmlQueryHint => 'Consulta XPath  (ej. //book[@category=\'cooking\'])';

  @override
  String get xmlQueryClear => 'Limpiar consulta';

  @override
  String get xmlQueryInvalid => 'Expresión inválida';

  @override
  String get jsonQueryHint => 'Consulta JSONPath  (ej. \$.store.book[*].title)';

  @override
  String get jsonQueryClear => 'Limpiar consulta';

  @override
  String get jsonQueryInvalid => 'Expresión inválida';

  @override
  String get jsonYamlModeJsonToYaml => 'JSON → YAML';

  @override
  String get jsonYamlModeYamlToJson => 'YAML → JSON';

  @override
  String get toolXmlFormatterName => 'Formateador XML';

  @override
  String get toolXmlFormatterDescription => 'Embellece, minifica o valida XML';

  @override
  String get toolYamlFormatterName => 'Formateador YAML';

  @override
  String get toolYamlFormatterDescription => 'Formatea y valida YAML';

  @override
  String get toolJsonYamlConverterName => 'JSON ↔ YAML';

  @override
  String get toolJsonYamlConverterDescription => 'Convierte entre JSON y YAML';

  @override
  String get toolMimeLookupName => 'Tipos MIME';

  @override
  String get toolMimeLookupDescription => 'Busca tipos MIME por extensión de archivo';

  @override
  String get toolMacAddressName => 'Dirección MAC';

  @override
  String get toolMacAddressDescription => 'Consulta el fabricante OUI o genera una dirección MAC aleatoria';

  @override
  String get toolHtmlEntityName => 'Codificador/decodificador de entidades HTML';

  @override
  String get toolHtmlEntityDescription => 'Codifica o decodifica entidades HTML';

  @override
  String get toolRegexTesterName => 'Probador de Expresiones Regulares';

  @override
  String get toolRegexTesterDescription => 'Prueba expresiones regulares con resaltado de coincidencias en tiempo real';

  @override
  String get toolWifiQrName => 'Código QR WiFi';

  @override
  String get toolWifiQrDescription => 'Genera un código QR para compartir credenciales WiFi';

  @override
  String get toolDockerRunComposeName => 'Docker Run → Compose';

  @override
  String get toolDockerRunComposeDescription => 'Convierte un comando docker run a un archivo Docker Compose';

  @override
  String get back => 'Atrás';

  @override
  String get settingsAppearance => 'Apariencia';

  @override
  String get settingsTools => 'Herramientas';

  @override
  String get settingsBehavior => 'Comportamiento';

  @override
  String get settingsKeyboard => 'Teclado';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsCustomizeTools => 'Personalizar herramientas';

  @override
  String get settingsCustomizeToolsHint => 'Muestra, oculta y reordena las herramientas de la barra lateral';

  @override
  String get settingsAutoRun => 'Procesar al escribir';

  @override
  String get settingsAutoRunHint => 'Desactívalo en herramientas pesadas para usar el botón Ejecutar';

  @override
  String get settingsWrapOutput => 'Ajustar líneas de salida';

  @override
  String get settingsWrapOutputHint => 'Ajusta las líneas largas en los campos de salida';

  @override
  String get settingsSample => 'Mostrar entrada de ejemplo';

  @override
  String get settingsSampleHint => 'Rellena las herramientas con un ejemplo cuando no tienen una entrada guardada';

  @override
  String get settingsClearInputs => 'Borrar entradas guardadas';

  @override
  String get settingsClearInputsHint => 'Elimina el texto que las herramientas recuerdan entre sesiones';

  @override
  String get settingsClearInputsConfirm =>
      'Se eliminará el texto guardado por todas las herramientas y no se puede deshacer. El texto de la herramienta abierta se mantiene hasta que salgas de ella.';

  @override
  String get settingsLicenses => 'Licencias';

  @override
  String get settingsCompact => 'Modo compacto';

  @override
  String get settingsCompactHint => 'Reduce el espaciado y la densidad';

  @override
  String get settingsAccent => 'Color de acento';

  @override
  String get settingsAccentSystem => 'Sistema (según el SO)';

  @override
  String get settingsEditorTheme => 'Tema del editor de código';

  @override
  String get settingsEditorThemeHint => 'Tema de resaltado de sintaxis para los editores de código';

  @override
  String get settingsFollowSystem => 'Según el sistema';

  @override
  String get settingsShortcuts => 'Atajos de teclado';

  @override
  String get shortcutPalette => 'Abrir paleta';

  @override
  String get shortcutRun => 'Ejecutar herramienta';

  @override
  String get shortcutToggleWindow => 'Mostrar u ocultar ventana (global)';

  @override
  String get sidebarExpand => 'Expandir barra lateral';

  @override
  String get sidebarCollapse => 'Contraer barra lateral';

  @override
  String get clipboardNoMatch => 'Ninguna herramienta coincide con el portapapeles';

  @override
  String get paletteEmpty => 'Ninguna herramienta coincide';

  @override
  String get paletteHint => 'Buscar herramientas…';

  @override
  String get paletteHidden => 'Oculta: se mostrará al abrirla';

  @override
  String get run => 'Ejecutar';

  @override
  String get copy => 'Copiar';

  @override
  String get copied => '¡Copiado!';

  @override
  String get saveOutput => 'Guardar salida';

  @override
  String get saveToFile => 'Guardar en archivo…';

  @override
  String get wrapDisable => 'Desactivar ajuste de línea';

  @override
  String get wrapEnable => 'Activar ajuste de línea';

  @override
  String get dropFile => 'Suelta el archivo para cargarlo';

  @override
  String get pasteFromClipboard => 'Pegar desde el portapapeles';

  @override
  String get saveAsPng => 'Guardar como PNG';

  @override
  String get qrSaveTitle => 'Guardar código QR';

  @override
  String get qrSaved => 'Código QR guardado';

  @override
  String get qrInput => 'Texto o URL';

  @override
  String get qrEmpty => 'Escribe un texto arriba para generar un código QR';

  @override
  String get qrStyle => 'Estilo: ';

  @override
  String get qrStyleSmooth => 'Suave';

  @override
  String get qrStyleSquares => 'Cuadros';

  @override
  String get qrStyleDots => 'Puntos';

  @override
  String get qrErrorCorrection => 'Corrección de errores: ';

  @override
  String get qrErrorCorrectionHint => 'L = 7%  ·  M = 15%  ·  Q = 25%  ·  H = 30% de datos recuperables';

  @override
  String get qrCorners => 'Esquinas';

  @override
  String get qrDensity => 'Densidad';

  @override
  String get qrFill => 'Relleno: ';

  @override
  String get qrFillSolid => 'Sólido';

  @override
  String get qrFillGradient => 'Degradado';

  @override
  String get wifiSsid => 'Nombre de la red (SSID)';

  @override
  String get wifiPassword => 'Contraseña';

  @override
  String get wifiSecurity => 'Seguridad';

  @override
  String get wifiHidden => 'Red oculta';

  @override
  String get wifiEmpty => 'Escribe un nombre de red para generar el código QR';

  @override
  String get macLookupTab => 'Buscar OUI';

  @override
  String get generate => 'Generar';

  @override
  String get macInput => 'Dirección MAC o prefijo OUI';

  @override
  String get macCopyVendor => 'Copiar fabricante';

  @override
  String get macFormat => 'Formato';

  @override
  String get macLocalUnicast => 'Administrada localmente, unicast';

  @override
  String get uuidCount => 'Cantidad';

  @override
  String get uuidCountHint => 'Número de UUIDs';

  @override
  String get timestampInput => 'Marca de tiempo Unix (segundos)';

  @override
  String get timestampDate => 'Fecha ISO 8601 (UTC)';

  @override
  String get timestampNow => 'Ahora';

  @override
  String get timestampMilliseconds => 'Milisegundos';

  @override
  String get timestampRelative => 'Relativo';

  @override
  String get inspectorInput => 'Texto a inspeccionar';

  @override
  String get statChars => 'Caracteres';

  @override
  String get statCharsNoSpaces => 'Caracteres (sin espacios)';

  @override
  String get statWords => 'Palabras';

  @override
  String get statLines => 'Líneas';

  @override
  String get statSentences => 'Oraciones';

  @override
  String get statParagraphs => 'Párrafos';

  @override
  String get statUniqueChars => 'Caracteres únicos';

  @override
  String get cronInput => 'Expresión cron';

  @override
  String get cronReferenceShow => 'Referencia de cron';

  @override
  String get cronReferenceHide => 'Ocultar referencia';

  @override
  String get regexTestInput => 'Texto de prueba';

  @override
  String get regexPattern => 'Expresión regular';

  @override
  String get regexCaseSensitive => 'Distinguir mayúsculas';

  @override
  String get regexMultiline => 'Multilínea';

  @override
  String get regexDotAll => 'Punto incluye saltos';

  @override
  String get regexCheatsheetShow => 'Guía rápida de regex';

  @override
  String get regexCheatsheetHide => 'Ocultar guía rápida';

  @override
  String get regexEmpty => 'Escribe una expresión regular arriba';

  @override
  String get regexFixPattern => 'Corrige el patrón para ver coincidencias';

  @override
  String get regexSlow => 'Este patrón está tardando mucho…';

  @override
  String get regexStop => 'Detener';

  @override
  String get regexStopped => 'Detenido. Edita el patrón o el texto para volver a intentarlo';

  @override
  String get regexNoMatches => 'Sin coincidencias';

  @override
  String get queryStringInput => 'Cadena de consulta o URL';

  @override
  String get caseInput => 'Texto de entrada';

  @override
  String get caseInputHint => 'un texto para convertir';

  @override
  String get mimeSearch => 'Buscar tipos MIME';

  @override
  String get mimeCopy => 'Copiar tipo MIME';

  @override
  String get httpSearch => 'Buscar códigos de estado';

  @override
  String get httpSearchHint => '404, Not Found, redirect…';

  @override
  String get htmlEncodeNonAscii => 'Codificar no ASCII';

  @override
  String get hashHmacKey => 'Clave HMAC (opcional)';

  @override
  String get urlTypeComponent => 'Componente';

  @override
  String get urlTypeFull => 'URL completa';

  @override
  String get jwtLoadSample => 'Cargar token de ejemplo';

  @override
  String get jwtSignature => 'Firma';

  @override
  String get jwtMalformedHint => 'El token está mal formado o no es un JWT válido';

  @override
  String get jwtVerifiedHint => 'La firma es válida: verificada con el secreto HMAC indicado';

  @override
  String get jwtSignatureInvalidHint => 'La firma no coincide: el secreto o el token es incorrecto';

  @override
  String get jwtEnterSecretHint => 'El token es válido: introduce un secreto para verificar la firma';

  @override
  String get jwtEncodeNeedsSecret => 'Introduce un secreto para generar un token';

  @override
  String get jwtEncodeInvalid => 'JSON de carga útil o encabezado no válido';

  @override
  String get jsonValid => 'JSON válido';

  @override
  String get jsonInvalid => 'JSON no válido';

  @override
  String get categoryEncoders => 'Codificadores';

  @override
  String get categoryFormatters => 'Formateadores';

  @override
  String get categoryConverters => 'Convertidores';

  @override
  String get categoryGenerators => 'Generadores';

  @override
  String get categoryInspectors => 'Inspectores';

  @override
  String get categoryNetwork => 'Red';

  @override
  String get categoryReference => 'Referencia';

  @override
  String paletteGoTo(String tool) {
    return 'Ir a $tool…';
  }

  @override
  String clipboardOpenIn(String tool) {
    return 'Abrir en $tool';
  }

  @override
  String savedTo(String path) {
    return 'Guardado en $path';
  }

  @override
  String regexMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count coincidencias',
      one: '1 coincidencia',
    );
    return '$_temp0';
  }

  @override
  String regexMatchCountCapped(int count) {
    return '$count coincidencias (se muestran las primeras $count)';
  }

  @override
  String get cronEveryMinute => 'cada minuto';

  @override
  String cronEveryNMinutes(int n) {
    return 'cada $n minutos';
  }

  @override
  String cronAtMinutes(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'en los minutos $list',
      one: 'en el minuto $list',
    );
    return '$_temp0';
  }

  @override
  String cronOfEveryHour(String minutes) {
    return '$minutes de cada hora';
  }

  @override
  String cronEveryNHours(int n) {
    return 'cada $n horas';
  }

  @override
  String cronDuringHours(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'durante las horas $list',
      one: 'durante la hora $list',
    );
    return '$_temp0';
  }

  @override
  String cronAtTime(int hour, String time) {
    String _temp0 = intl.Intl.pluralLogic(hour, locale: localeName, other: 'a las $time', one: 'a la $time');
    return '$_temp0';
  }

  @override
  String get cronEveryDay => 'todos los días';

  @override
  String cronEveryNDays(int n) {
    return 'cada $n días';
  }

  @override
  String cronOnDays(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'los días $list del mes',
      one: 'el día $list del mes',
    );
    return '$_temp0';
  }

  @override
  String cronOnWeekdays(String list) {
    return 'cada $list';
  }

  @override
  String cronInMonths(String list) {
    return 'en $list';
  }

  @override
  String cronFromTo(String from, String to) {
    return 'de $from a $to';
  }

  @override
  String cronRange(String from, String to) {
    return '$from a $to';
  }

  @override
  String cronErrorFieldCount(int count) {
    return 'Se esperaban 5 campos y hay $count';
  }

  @override
  String cronErrorStep(String field) {
    return 'Paso no válido en \"$field\"';
  }

  @override
  String cronErrorRange(int min, int max, String field) {
    return 'Valor fuera del rango [$min–$max] en \"$field\"';
  }

  @override
  String get cronErrorInvalid => 'Expresión no válida';

  @override
  String get cronRunDatePattern => 'EEE d MMM \'a las\' HH:mm';

  @override
  String cronInWeeks(int n) {
    return 'en $n sem';
  }

  @override
  String cronInDays(int n) {
    return 'en $n d';
  }

  @override
  String cronInHours(int n) {
    return 'en $n h';
  }

  @override
  String cronInMinutes(int n) {
    return 'en $n min';
  }

  @override
  String get cronSoon => 'pronto';

  @override
  String get cronFieldLabels => 'min,hora,día,mes,sem';

  @override
  String get cronRefFields => 'Campos';

  @override
  String get cronRefDiagram =>
      '┌─────────── minuto (0 - 59)\n│ ┌───────── hora (0 - 23)\n│ │ ┌─────── día del mes (1 - 31)\n│ │ │ ┌───── mes (1 - 12)\n│ │ │ │ ┌─── día de la semana (0 - 6, dom=0)\n│ │ │ │ │\n* * * * *';

  @override
  String get cronRefNames => 'El mes y el día de la semana también aceptan nombres en inglés: jan–dec, sun–sat.';

  @override
  String get cronRefOperators => 'Operadores';

  @override
  String get cronRefAny => 'Cualquier valor';

  @override
  String get cronRefAnyExample => 'p. ej. * * * * *  → cada minuto';

  @override
  String get cronRefRange => 'Rango de valores';

  @override
  String get cronRefRangeExample => 'p. ej. 1-5 * * * *  → minutos del 1 al 5';

  @override
  String get cronRefList => 'Lista de valores';

  @override
  String get cronRefListExample => 'p. ej. 1,30 * * * *  → en los minutos 1 y 30';

  @override
  String get cronRefStep => 'Valores con paso';

  @override
  String get cronRefStepExample => 'p. ej. */10 * * * *  → cada 10 minutos';

  @override
  String get cronRefAliases => 'Cadenas especiales';

  @override
  String get cronRefYearly => 'Una vez al año, el 1 de enero a medianoche';

  @override
  String cronRefSameAs(String alias) {
    return 'Igual que $alias';
  }

  @override
  String get cronRefMonthly => 'Una vez al mes, el día 1 a medianoche';

  @override
  String get cronRefWeekly => 'Una vez a la semana, el domingo a medianoche';

  @override
  String get cronRefDaily => 'Una vez al día a medianoche';

  @override
  String get cronRefHourly => 'Una vez por hora, al comienzo';

  @override
  String get cronRefReboot => 'Se ejecuta una vez al iniciar el sistema';

  @override
  String get jwtFieldAlg => 'Algoritmo';

  @override
  String get jwtFieldAlgHint =>
      'RFC 7515 §4.1.1 — Algoritmo criptográfico que protege el JWS. Debe estar presente y el destinatario debe reconocerlo.';

  @override
  String get jwtFieldTyp => 'Tipo de token';

  @override
  String get jwtFieldTypHint =>
      'RFC 7515 §4.1.9 — Tipo de medio del JWS completo; las aplicaciones lo usan para distinguir entre distintos tipos de objetos.';

  @override
  String get jwtFieldKid => 'ID de clave';

  @override
  String get jwtFieldKidHint =>
      'RFC 7515 §4.1.4 — Indica qué clave protege el JWS; permite avisar a los destinatarios de un cambio de clave.';

  @override
  String get jwtFieldCty => 'Tipo de contenido';

  @override
  String get jwtFieldCtyHint =>
      'RFC 7515 §4.1.10 — Tipo de medio del contenido protegido; vale \"JWT\" cuando se anidan tokens firmados o cifrados.';

  @override
  String get jwtFieldX5t => 'Huella SHA-1 X.509';

  @override
  String get jwtFieldX5tHint =>
      'RFC 7515 §4.1.7 — Huella SHA-1 en Base64url de la codificación DER del certificado de firma X.509.';

  @override
  String get jwtFieldX5tS256 => 'Huella SHA-256 X.509';

  @override
  String get jwtFieldX5tS256Hint =>
      'RFC 7515 §4.1.8 — Huella SHA-256 en Base64url de la codificación DER del certificado de firma X.509.';

  @override
  String get jwtFieldScope => 'Ámbito de OAuth 2.0';

  @override
  String get jwtFieldScopeHint =>
      'RFC 6749 §3.3 — Cadenas separadas por espacios, sensibles a mayúsculas, que definen el acceso solicitado o concedido.';

  @override
  String get jwtFieldAzp => 'Parte autorizada';

  @override
  String get jwtFieldAzpHint =>
      'OIDC Core §2 — ID de cliente de la parte a la que se emitió el ID Token. Obligatorio cuando la audiencia es distinta de la parte autorizada.';

  @override
  String get jwtFieldNonce => 'Nonce';

  @override
  String get jwtFieldNonceHint =>
      'OIDC Core §2 — Asocia una sesión de cliente con un ID Token para mitigar ataques de repetición; se copia sin cambios de la solicitud de autenticación.';

  @override
  String get jwtFieldAtHash => 'Hash del token de acceso';

  @override
  String get jwtFieldAtHashHint =>
      'OIDC Core §3.1.3.6 — Mitad izquierda del hash del token de acceso, en Base64url. El algoritmo de hash corresponde al parámetro alg del encabezado.';

  @override
  String get jwtFieldCHash => 'Hash del código';

  @override
  String get jwtFieldCHashHint =>
      'OIDC Core §3.3.2.11 — Mitad izquierda del hash del código de autorización, en Base64url. El algoritmo de hash corresponde al parámetro alg del encabezado.';

  @override
  String get jwtFieldFullName => 'Nombre';

  @override
  String get jwtFieldFullNameHint =>
      'Claim habitual de OIDC o personalizado — nombre completo del sujeto según el emisor.';

  @override
  String get jwtFieldEmail => 'Correo electrónico';

  @override
  String get jwtFieldEmailHint =>
      'Claim habitual de OIDC o personalizado — correo electrónico del sujeto según el emisor.';

  @override
  String get jwtFieldRoles => 'Roles';

  @override
  String get jwtFieldRolesHint =>
      'Claim personalizado — roles definidos por la aplicación. Ningún RFC lo define; su significado depende del emisor.';

  @override
  String get jwtClaimIssName => 'Emisor';

  @override
  String get jwtClaimSubName => 'Sujeto';

  @override
  String get jwtClaimAudName => 'Audiencia';

  @override
  String get jwtClaimExpName => 'Caducidad';

  @override
  String get jwtClaimNbfName => 'No antes de';

  @override
  String get jwtClaimIatName => 'Emitido el';

  @override
  String get jwtClaimJtiName => 'ID del JWT';

  @override
  String get jwtCustomClaim => 'Claim personalizado';

  @override
  String get jwtHeaderHint => 'Encabezado en Base64URL — algoritmo y tipo de token';

  @override
  String get jwtPayloadHint => 'Carga útil en Base64URL — tus claims';

  @override
  String get jwtSignatureHint => 'Firma criptográfica de encabezado.carga útil';

  @override
  String jwtAlgHmac(String hash) {
    return 'HMAC con $hash — clave simétrica';
  }

  @override
  String jwtAlgRsa(String hash) {
    return 'RSA PKCS#1 con $hash — clave asimétrica';
  }

  @override
  String jwtAlgEcdsa(String curve, String hash) {
    return 'ECDSA con $curve y $hash — clave asimétrica';
  }

  @override
  String jwtAlgPss(String hash) {
    return 'RSA-PSS con $hash — clave asimétrica';
  }

  @override
  String get jwtAlgNone => '⚠ Sin firma digital — inseguro, no lo uses nunca en producción';

  @override
  String jwtAlgOther(String alg) {
    return 'Algoritmo: $alg';
  }

  @override
  String get jwtSecretExample => 'tu-secreto-de-256-bits';

  @override
  String get regexRefCharacters => 'Caracteres';

  @override
  String get regexRefAnyCharacterExceptNewline => 'Cualquier carácter excepto salto de línea';

  @override
  String get regexRefCharacterRange => 'Rango de caracteres (de la A a la Z)';

  @override
  String get regexRefCharacterSet => 'Conjunto de caracteres (a, b o c)';

  @override
  String get regexRefNegatedSet => 'Conjunto negado (ni a, ni b, ni c)';

  @override
  String get regexRefDigit => 'Dígito  [0-9]';

  @override
  String get regexRefNonDigit => 'No es un dígito';

  @override
  String get regexRefWordCharacter => 'Carácter de palabra  [A-Za-z0-9_]';

  @override
  String get regexRefNonWordCharacter => 'No es un carácter de palabra';

  @override
  String get regexRefWhitespace => 'Espacios en blanco';

  @override
  String get regexRefNonWhitespace => 'No es un espacio en blanco';

  @override
  String get regexRefQuantifiers => 'Cuantificadores';

  @override
  String get regexRefZeroOrMoreGreedy => 'Cero o más (codicioso)';

  @override
  String get regexRefOneOrMoreGreedy => 'Uno o más (codicioso)';

  @override
  String get regexRefZeroOrOneGreedy => 'Cero o uno (codicioso)';

  @override
  String get regexRefExactly2 => 'Exactamente 2';

  @override
  String get regexRefAtLeast2 => 'Al menos 2';

  @override
  String get regexRefBetween2And5 => 'Entre 2 y 5';

  @override
  String get regexRefZeroOrMoreLazy => 'Cero o más (perezoso)';

  @override
  String get regexRefOneOrMoreLazy => 'Uno o más (perezoso)';

  @override
  String get regexRefZeroOrOneLazy => 'Cero o uno (perezoso)';

  @override
  String get regexRefAnchors => 'Anclas';

  @override
  String get regexRefStartOfString => 'Inicio del texto (o de línea en modo multilínea)';

  @override
  String get regexRefEndOfString => 'Fin del texto (o de línea en modo multilínea)';

  @override
  String get regexRefWordBoundary => 'Límite de palabra';

  @override
  String get regexRefNonWordBoundary => 'No es un límite de palabra';

  @override
  String get regexRefGroups => 'Grupos';

  @override
  String get regexRefCapturingGroup => 'Grupo de captura';

  @override
  String get regexRefNonCapturingGroup => 'Grupo sin captura';

  @override
  String get regexRefNamedCapturingGroup => 'Grupo de captura con nombre';

  @override
  String get regexRefBackreferenceToGroup1 => 'Referencia al grupo 1';

  @override
  String get regexRefNamedBackreference => 'Referencia por nombre';

  @override
  String get regexRefAlternation => 'Alternancia (a o b)';

  @override
  String get regexRefLookaround => 'Aserciones de contexto';

  @override
  String get regexRefPositiveLookahead => 'Va seguido de';

  @override
  String get regexRefNegativeLookahead => 'No va seguido de';

  @override
  String get regexRefPositiveLookbehind => 'Va precedido de';

  @override
  String get regexRefNegativeLookbehind => 'No va precedido de';

  @override
  String get regexRefTab => 'Tabulación';

  @override
  String get regexRefNewline => 'Salto de línea (LF)';

  @override
  String get regexRefCarriageReturn => 'Retorno de carro (CR)';

  @override
  String get regexRefFormFeed => 'Salto de página';

  @override
  String get regexRefNullCharacter => 'Carácter nulo';

  @override
  String get regexRefEscaping => 'Escape';

  @override
  String get regexRefLiteralDot => 'Punto literal';

  @override
  String get regexRefLiteralAsterisk => 'Asterisco literal';

  @override
  String get regexRefLiteralPlus => 'Signo más literal';

  @override
  String get regexRefLiteralQuestionMark => 'Signo de interrogación literal';

  @override
  String get regexRefLiteralParenthesis => 'Paréntesis literal';

  @override
  String get regexRefLiteralBracket => 'Corchete literal';

  @override
  String get regexRefLiteralBrace => 'Llave literal';

  @override
  String get regexRefLiteralBackslash => 'Barra invertida literal';

  @override
  String get regexRefLiteralCaret => 'Acento circunflejo literal';

  @override
  String get regexRefLiteralDollarSign => 'Signo de dólar literal';

  @override
  String get regexRefLiteralPipe => 'Barra vertical literal';

  @override
  String regexGroup(int n) {
    return 'Grupo $n';
  }

  @override
  String regexHint(String example) {
    return 'p. ej. $example';
  }

  @override
  String get timestampErrorInteger => 'No es un número entero válido';

  @override
  String get timestampErrorIso => 'No es una fecha ISO 8601 válida';

  @override
  String timestampAgo(String span) {
    return 'hace $span';
  }

  @override
  String timestampFromNow(String span) {
    return 'dentro de $span';
  }

  @override
  String timestampSeconds(int n) {
    return '$n s';
  }

  @override
  String timestampMinutes(int n) {
    return '$n min';
  }

  @override
  String timestampHours(int n) {
    return '$n h';
  }

  @override
  String timestampDays(int n) {
    return '$n d';
  }

  @override
  String timestampMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n meses', one: '1 mes');
    return '$_temp0';
  }

  @override
  String timestampYears(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n años', one: '1 año');
    return '$_temp0';
  }

  @override
  String get cityLosAngeles => 'Los Ángeles';

  @override
  String get cityNewYork => 'Nueva York';

  @override
  String get cityLondon => 'Londres';

  @override
  String get cityParis => 'París';

  @override
  String get cityMoscow => 'Moscú';

  @override
  String get cityIndia => 'India';

  @override
  String get citySingapore => 'Singapur';

  @override
  String get cityTokyo => 'Tokio';

  @override
  String get citySydney => 'Sídney';

  @override
  String get macErrorDatabase => 'No se pudo cargar la base de datos OUI';

  @override
  String get macErrorTooShort => 'Escribe al menos 6 dígitos hexadecimales (p. ej. 00:1A:2B o 001A2B)';

  @override
  String macErrorNotFound(String prefix) {
    return 'El OUI $prefix no está en el registro MA-L';
  }

  @override
  String get macInputHint => '00:1A:2B:3C:4D:5E o 001A2B';

  @override
  String get wifiOpen => 'Abierta';

  @override
  String get uuidTime => 'tiempo';

  @override
  String get uuidRandom => 'aleatorio';

  @override
  String get uuidTimeOrdered => 'cronológico';

  @override
  String get findNone => 'ninguno';

  @override
  String get findPrevious => 'Anterior';

  @override
  String get findNext => 'Siguiente';

  @override
  String get findClose => 'Cerrar';

  @override
  String get findReplace => 'Reemplazar';

  @override
  String get findReplaceAll => 'Reemplazar todo';

  @override
  String xmlParseErrorAt(int line, int col, String message) {
    return 'Error de sintaxis en la línea $line, columna $col: $message';
  }

  @override
  String xmlParseError(String message) {
    return 'Error de sintaxis: $message';
  }

  @override
  String get dockerErrorNoImage => 'No se encontró el nombre de la imagen en el comando';

  @override
  String get dockerErrorQuote => 'Hay una comilla sin cerrar en el comando';

  @override
  String get trayShow => 'Mostrar Dash Tools';

  @override
  String get trayTransform => 'Transformar el portapapeles con la mejor herramienta';

  @override
  String get trayQuit => 'Salir';

  @override
  String get trayClipboardEmpty => 'El portapapeles está vacío';

  @override
  String get trayNoMatch => 'Ninguna herramienta coincide con el contenido del portapapeles';

  @override
  String trayNoTransform(String tool) {
    return '$tool no tiene transformación directa: ábrela manualmente';
  }

  @override
  String trayCouldNotProcess(String tool) {
    return '$tool no pudo procesar la entrada';
  }

  @override
  String trayTransformed(String tool) {
    return 'Portapapeles transformado con $tool';
  }

  @override
  String get trayFailed => 'No se pudo transformar el portapapeles';

  @override
  String get dockerErrorOther => 'No se pudo convertir este comando';

  @override
  String get regexRefAnyWhitespace => 'Espacio en blanco (espacio, tabulación, salto de línea)';

  @override
  String cronEither(String a, String b) {
    return '$a o $b';
  }
}
