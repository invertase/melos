import 'dart:io';

import 'package:args/args.dart';
import 'package:cli_launcher/cli_launcher.dart';
import 'package:glob/list_local_fs.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:yaml/yaml.dart';

import 'common/environment_variable_key.dart';
import 'common/glob.dart';
import 'common/io.dart';
import 'common/platform.dart';
import 'common/pubspec_overrides.dart';
import 'common/utils.dart';
import 'workspace.dart';

/// Resolves the [LocalLaunchConfig] that `cli_launcher` uses to resolve the
/// dependencies of, and launch, the local installation of Melos in the
/// workspace.
///
/// This happens before Melos reads the workspace configuration, so the SDK
/// path is resolved here separately. Without it, `cli_launcher` would use the
/// `dart`/`flutter` tools from the `PATH` regardless of the configured SDK,
/// which fails when no system-wide SDK is installed.
///
/// For the `clean` and `bootstrap` commands this also removes the dependency
/// overrides that older versions of Melos wrote to the
/// `pubspec_overrides.yaml` files of the packages, see
/// [cleanLegacyPubspecOverrides].
Future<LocalLaunchConfig> resolveLocalLaunchConfig(
  List<String> arguments,
  LaunchContext context,
) async {
  final workspaceRoot = context.localInstallation?.lockFileRoot;
  if (workspaceRoot != null &&
      _commandsCleaningLegacyOverrides.contains(_commandName(arguments))) {
    for (final path in cleanLegacyPubspecOverrides(workspaceRoot)) {
      stdout.writeln(
        'Removed the dependency overrides written by an older version of '
        'Melos from ${p.relative(path)}.',
      );
    }
  }
  return LocalLaunchConfig(
    sdkPath: resolveLaunchSdkPath(arguments, workspaceRoot: workspaceRoot),
  );
}

/// The commands, including aliases, that remove the dependency overrides
/// left by older versions of Melos before the local Melos is launched.
const _commandsCleaningLegacyOverrides = {
  'clean',
  'bootstrap',
  'bs',
  'bullshit',
};

/// Removes the Melos-managed dependency overrides from the
/// `pubspec_overrides.yaml` files of the members of the pub workspace at
/// [workspaceRoot], and returns the paths of the files that were changed or
/// deleted.
///
/// Before pub workspaces, `melos bootstrap` linked the local packages through
/// a `pubspec_overrides.yaml` in each package. These files are usually
/// git-ignored, so they stay around after a repository migrates to pub
/// workspaces, where they make `pub get` fail with "Cannot override workspace
/// packages". That also fails the resolution of the local Melos installation
/// by `cli_launcher`, so this has to happen before the local Melos is
/// launched.
@visibleForTesting
List<String> cleanLegacyPubspecOverrides(Directory workspaceRoot) {
  return [
    for (final member in _workspaceMembers(workspaceRoot.path, {}))
      if (cleanMelosManagedOverrides(pubspecOverridesPathForDirectory(member)))
        pubspecOverridesPathForDirectory(member),
  ];
}

/// Returns the directories of the members of the pub workspace at
/// [workspacePath], including the members of nested workspaces.
Iterable<String> _workspaceMembers(
  String workspacePath,
  Set<String> visited,
) sync* {
  if (!visited.add(p.canonicalize(workspacePath))) {
    return;
  }
  final workspace = _loadPubspec(Directory(workspacePath))?['workspace'];
  if (workspace is! List) {
    return;
  }
  for (final entry in workspace.whereType<String>()) {
    final List<FileSystemEntity> entities;
    try {
      entities = createGlob(
        entry,
        currentDirectoryPath: workspacePath,
      ).listSync(root: workspacePath);
    } on FileSystemException {
      continue;
    }
    for (final entity in entities.whereType<Directory>()) {
      if (fileExists(pubspecPathForDirectory(entity.path))) {
        yield entity.path;
        yield* _workspaceMembers(entity.path, visited);
      }
    }
  }
}

String? _commandName(List<String> arguments) {
  final rest = _parseGlobalOptions(arguments)?.rest;
  return rest == null || rest.isEmpty ? null : rest.first;
}

/// Resolves the SDK path that Melos should be launched with, using the same
/// precedence as [resolveSdkPath].
///
/// Returns `null` when no SDK path is configured, when the special value
/// [autoSdkPathOptionValue] is used, or when there is no [workspaceRoot].
///
/// Also returns `null` when the SDK has no `bin` directory, so that the
/// invalid path is reported by Melos instead of failing the launch.
@visibleForTesting
String? resolveLaunchSdkPath(
  List<String> arguments, {
  required Directory? workspaceRoot,
}) {
  if (workspaceRoot == null) {
    return null;
  }
  final sdkPath = resolveSdkPath(
    configSdkPath: _configSdkPath(workspaceRoot),
    envSdkPath:
        currentPlatform.environment[EnvironmentVariableKey.melosSdkPath],
    commandSdkPath: _commandLineSdkPath(arguments),
    workspacePath: workspaceRoot.path,
  );
  if (sdkPath == null || !dirExists(p.join(sdkPath, 'bin'))) {
    return null;
  }
  return sdkPath;
}

String? _commandLineSdkPath(List<String> arguments) =>
    _parseGlobalOptions(arguments)?[globalOptionSdkPath] as String?;

/// Parses the global options that precede the command in [arguments], or
/// returns `null` if they are invalid.
ArgResults? _parseGlobalOptions(List<String> arguments) {
  final parser = ArgParser(allowTrailingOptions: false)
    ..addFlag(globalOptionVerbose, negatable: false)
    ..addOption(globalOptionSdkPath);
  try {
    return parser.parse(arguments);
  } on FormatException {
    return null;
  }
}

Map<Object?, Object?>? _loadPubspec(Directory directory) {
  final pubspecFile = File(pubspecPathForDirectory(directory.path));
  if (!pubspecFile.existsSync()) {
    return null;
  }
  final pubspec = loadYaml(
    pubspecFile.readAsStringSync(),
    sourceUrl: pubspecFile.uri,
  );
  return pubspec is Map ? pubspec : null;
}

String? _configSdkPath(Directory workspaceRoot) {
  final melosSection = _loadPubspec(workspaceRoot)?['melos'];
  if (melosSection is! Map) {
    return null;
  }
  final sdkPath = melosSection['sdkPath'];
  return sdkPath is String ? sdkPath : null;
}
