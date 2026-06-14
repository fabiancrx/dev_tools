abstract class ClipboardDetector {
  /// Confidence that this detector can handle [input], in [0.0, 1.0].
  /// 0.0 means no match; any positive value is a match.
  /// When multiple detectors match the same input, the highest score wins.
  double confidence(String input);
}
