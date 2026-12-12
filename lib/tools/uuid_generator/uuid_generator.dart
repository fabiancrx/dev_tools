import 'package:uuid/uuid.dart';

const _uuid = Uuid();

enum UuidVersion { v1, v4, v7 }

extension UuidVersionX on UuidVersion {
  String get label => name;

  String generate() => switch (this) {
    UuidVersion.v1 => _uuid.v1(),
    UuidVersion.v4 => _uuid.v4(),
    UuidVersion.v7 => _uuid.v7(),
  };
}

List<String> generateUuids(UuidVersion version, int count) => List.generate(count, (_) => version.generate());
