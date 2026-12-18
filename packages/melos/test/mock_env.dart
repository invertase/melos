import 'dart:async';

import 'package:melos/src/common/platform.dart';

/// Overrides the current platform in [testBody] with [platform] for the
/// duration of [testBody].
FutureOr<void> Function() withMockPlatform(
  FutureOr<void> Function() testBody, {
  required MelosPlatform platform,
}) {
  return () async {
    return runZoned(
      testBody,
      zoneValues: {
        currentPlatformZoneKey: platform,
      },
    );
  };
}

/// A [MelosPlatform] with configurable values, for tests.
///
/// Reading a value that was not provided throws a [StateError].
class FakePlatform extends MelosPlatform {
  FakePlatform({
    Map<String, String>? environment,
    String? operatingSystem,
    String? resolvedExecutable,
    Uri? script,
  }) : _environment = environment,
       _operatingSystem = operatingSystem,
       _resolvedExecutable = resolvedExecutable,
       _script = script;

  /// Creates a copy of [platform] whose [environment] can be modified.
  FakePlatform.fromPlatform(MelosPlatform platform)
    : this(
        environment: Map.of(platform.environment),
        operatingSystem: platform.operatingSystem,
        resolvedExecutable: platform.resolvedExecutable,
        script: platform.script,
      );

  final Map<String, String>? _environment;
  final String? _operatingSystem;
  final String? _resolvedExecutable;
  final Uri? _script;

  FakePlatform copyWith({
    Map<String, String>? environment,
    String? operatingSystem,
    String? resolvedExecutable,
    Uri? script,
  }) {
    return FakePlatform(
      environment: environment ?? _environment,
      operatingSystem: operatingSystem ?? _operatingSystem,
      resolvedExecutable: resolvedExecutable ?? _resolvedExecutable,
      script: script ?? _script,
    );
  }

  @override
  Map<String, String> get environment => _require(_environment, 'environment');

  @override
  String get operatingSystem => _require(_operatingSystem, 'operatingSystem');

  @override
  String get resolvedExecutable =>
      _require(_resolvedExecutable, 'resolvedExecutable');

  @override
  Uri get script => _require(_script, 'script');

  T _require<T>(T? value, String name) {
    if (value == null) {
      throw StateError('FakePlatform.$name was not set.');
    }
    return value;
  }
}
