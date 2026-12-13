import 'dart:async';
import 'dart:io' as io;

import 'package:meta/meta.dart';

@visibleForTesting
const currentPlatformZoneKey = #currentPlatform;

/// The system's platform. Should be used in place of `dart:io`'s `Platform`.
///
/// Can be stubbed during tests by setting the [currentPlatformZoneKey] zone
/// value to a [MelosPlatform] instance.
MelosPlatform get currentPlatform =>
    Zone.current[currentPlatformZoneKey] as MelosPlatform? ??
    const LocalPlatform();

/// The subset of `dart:io`'s `Platform` that Melos uses, as an interface that
/// can be replaced in tests.
abstract class MelosPlatform {
  const MelosPlatform();

  /// The environment variables of the current process.
  Map<String, String> get environment;

  /// The operating system, as returned by `dart:io`'s
  /// `Platform.operatingSystem`.
  String get operatingSystem;

  /// The path of the executable used to run the script in this isolate.
  String get resolvedExecutable;

  /// The URI of the script being run in this isolate.
  Uri get script;

  /// The path separator used by the operating system.
  String get pathSeparator => isWindows ? r'\' : '/';

  bool get isWindows => operatingSystem == 'windows';

  bool get isMacOS => operatingSystem == 'macos';

  bool get isLinux => operatingSystem == 'linux';
}

/// The [MelosPlatform] of the current process, backed by `dart:io`.
class LocalPlatform extends MelosPlatform {
  const LocalPlatform();

  @override
  Map<String, String> get environment => io.Platform.environment;

  @override
  String get operatingSystem => io.Platform.operatingSystem;

  @override
  String get resolvedExecutable => io.Platform.resolvedExecutable;

  @override
  Uri get script => io.Platform.script;

  @override
  String get pathSeparator => io.Platform.pathSeparator;
}
