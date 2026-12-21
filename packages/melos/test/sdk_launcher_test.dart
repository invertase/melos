import 'dart:io';

import 'package:cli_launcher/cli_launcher.dart';
import 'package:melos/melos.dart';
import 'package:melos/src/common/environment_variable_key.dart';
import 'package:melos/src/common/io.dart';
import 'package:melos/src/sdk_launcher.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'mock_env.dart';
import 'utils.dart';

FakePlatform _platformWithEnvironment(Map<String, String> environment) {
  return FakePlatform(
    operatingSystem: Platform.operatingSystem,
    environment: environment,
  );
}

void main() {
  Future<Directory> createWorkspace({String? sdkPath}) {
    return createTemporaryWorkspace(
      workspacePackages: ['a'],
      configBuilder: (path) => MelosWorkspaceConfig(
        path: path,
        name: 'test_workspace',
        packages: const [],
        sdkPath: sdkPath,
      ),
    );
  }

  /// Creates an SDK directory with a `bin` directory at [sdkPath], resolved
  /// relative to [workspace], and returns its absolute path.
  String createSdk(Directory workspace, String sdkPath) {
    final absoluteSdkPath = p.join(workspace.path, sdkPath);
    ensureDir(p.join(absoluteSdkPath, 'bin'));
    return absoluteSdkPath;
  }

  group('resolveLaunchSdkPath', () {
    test('returns null without a workspace root', () {
      expect(resolveLaunchSdkPath([], workspaceRoot: null), isNull);
    });

    test('returns null when no sdk path is configured', () async {
      final workspace = await createWorkspace();

      expect(resolveLaunchSdkPath([], workspaceRoot: workspace), isNull);
    });

    test(
      'resolves sdkPath from the root pubspec relative to the workspace',
      () async {
        final workspace = await createWorkspace(sdkPath: '.fvm/flutter_sdk');
        final sdkPath = createSdk(workspace, '.fvm/flutter_sdk');

        expect(resolveLaunchSdkPath([], workspaceRoot: workspace), sdkPath);
      },
    );

    test(
      'the environment variable has precedence over the root pubspec',
      withMockPlatform(
        () async {
          final workspace = await createWorkspace(sdkPath: '.fvm/flutter_sdk');
          createSdk(workspace, '.fvm/flutter_sdk');
          final envSdkPath = createSdk(workspace, 'env_sdk');

          expect(
            resolveLaunchSdkPath([], workspaceRoot: workspace),
            envSdkPath,
          );
        },
        platform: _platformWithEnvironment({
          EnvironmentVariableKey.melosSdkPath: 'env_sdk',
        }),
      ),
    );

    test(
      'the command line option has precedence over the environment variable',
      withMockPlatform(
        () async {
          final workspace = await createWorkspace(sdkPath: '.fvm/flutter_sdk');
          createSdk(workspace, '.fvm/flutter_sdk');
          createSdk(workspace, 'env_sdk');
          final commandSdkPath = createSdk(workspace, 'command_sdk');

          expect(
            resolveLaunchSdkPath(
              ['--sdk-path', 'command_sdk', 'bootstrap'],
              workspaceRoot: workspace,
            ),
            commandSdkPath,
          );
          expect(
            resolveLaunchSdkPath(
              ['--verbose', '--sdk-path=command_sdk', 'bootstrap'],
              workspaceRoot: workspace,
            ),
            commandSdkPath,
          );
        },
        platform: _platformWithEnvironment({
          EnvironmentVariableKey.melosSdkPath: 'env_sdk',
        }),
      ),
    );

    test('returns null when the special value "auto" is used', () async {
      final workspace = await createWorkspace(sdkPath: '.fvm/flutter_sdk');
      createSdk(workspace, '.fvm/flutter_sdk');

      expect(
        resolveLaunchSdkPath(
          ['--sdk-path', 'auto', 'bootstrap'],
          workspaceRoot: workspace,
        ),
        isNull,
      );
    });

    test('keeps absolute sdk paths as is', () async {
      final sdkDirectory = createTestTempDir();
      ensureDir(p.join(sdkDirectory.path, 'bin'));
      final workspace = await createWorkspace(sdkPath: sdkDirectory.path);

      expect(
        resolveLaunchSdkPath([], workspaceRoot: workspace),
        sdkDirectory.path,
      );
    });

    test('returns null when the sdk has no bin directory', () async {
      final workspace = await createWorkspace(sdkPath: '.fvm/flutter_sdk');

      expect(resolveLaunchSdkPath([], workspaceRoot: workspace), isNull);
    });
  });

  group('resolveLocalLaunchConfig', () {
    test('uses the lock file root of the local installation', () async {
      final workspace = await createWorkspace(sdkPath: '.fvm/flutter_sdk');
      final sdkPath = createSdk(workspace, '.fvm/flutter_sdk');
      final context = LaunchContext(
        directory: Directory(p.join(workspace.path, 'packages', 'a')),
        localInstallation: ExecutableInstallation(
          name: ExecutableName('melos'),
          isSelf: false,
          packageRoot: workspace,
        ),
      );

      final config = await resolveLocalLaunchConfig(['bootstrap'], context);

      expect(config.sdkPath, p.normalize(sdkPath));
    });

    test('has no sdk path without a local installation', () async {
      final context = LaunchContext(directory: createTestTempDir());

      final config = await resolveLocalLaunchConfig(['bootstrap'], context);

      expect(config.sdkPath, isNull);
    });
  });
  group('cleanLegacyPubspecOverrides', () {
    const legacyOverrides = '''
# melos_managed_dependency_overrides: b
dependency_overrides:
  b:
    path: ../b
''';

    /// Creates a workspace with the packages `a` and `b`, where `a` has a
    /// `pubspec_overrides.yaml` with [overrides].
    Future<Directory> createWorkspaceWithOverrides(String overrides) async {
      final workspace = await createTemporaryWorkspace(
        workspacePackages: ['a', 'b'],
        configBuilder: (path) => MelosWorkspaceConfig(
          path: path,
          name: 'test_workspace',
          packages: const [],
        ),
      );
      for (final name in ['a', 'b']) {
        ensureDir(p.join(workspace.path, 'packages', name));
        writeTextFile(
          p.join(workspace.path, 'packages', name, 'pubspec.yaml'),
          'name: $name\nresolution: workspace\n',
        );
      }
      writeTextFile(overridesPath(workspace), overrides);
      return workspace;
    }

    test('deletes files with only melos-managed overrides', () async {
      final workspace = await createWorkspaceWithOverrides(legacyOverrides);

      expect(
        cleanLegacyPubspecOverrides(workspace),
        [overridesPath(workspace)],
      );
      expect(fileExists(overridesPath(workspace)), isFalse);
    });

    /// Expects the `pubspec_overrides.yaml` with [overrides] to be deleted.
    Future<void> expectDeleted(String overrides) async {
      final workspace = await createWorkspaceWithOverrides(overrides);

      expect(
        cleanLegacyPubspecOverrides(workspace),
        [overridesPath(workspace)],
      );
      expect(fileExists(overridesPath(workspace)), isFalse);
    }

    test(
      'deletes files with empty melos-managed dependency_overrides',
      () => expectDeleted(
        '# melos_managed_dependency_overrides: b\ndependency_overrides:\n',
      ),
    );

    test(
      'deletes files with only the melos-managed marker comment',
      () => expectDeleted('# melos_managed_dependency_overrides: b\n'),
    );

    test(
      'deletes files with the marker comment and an empty mapping',
      () => expectDeleted('# melos_managed_dependency_overrides: b\n{}\n'),
    );

    test('preserves user-defined overrides', () async {
      final workspace = await createWorkspaceWithOverrides(
        '$legacyOverrides  other:\n    path: ../../other\n',
      );

      expect(
        cleanLegacyPubspecOverrides(workspace),
        [overridesPath(workspace)],
      );
      final contents = readTextFile(overridesPath(workspace));
      expect(contents, contains('other:'));
      expect(contents, isNot(contains('b:')));
      expect(contents, isNot(contains('melos_managed_dependency_overrides')));
    });

    test('leaves files without melos-managed overrides alone', () async {
      const overrides = 'dependency_overrides:\n  other:\n    path: ../o\n';
      final workspace = await createWorkspaceWithOverrides(overrides);

      expect(cleanLegacyPubspecOverrides(workspace), isEmpty);
      expect(readTextFile(overridesPath(workspace)), overrides);
    });

    test('resolves glob workspace entries', () async {
      final workspace = await createWorkspaceWithOverrides(legacyOverrides);
      writeTextFile(
        p.join(workspace.path, 'pubspec.yaml'),
        'name: workspace\nworkspace:\n  - packages/*\n',
      );

      expect(
        cleanLegacyPubspecOverrides(workspace),
        [overridesPath(workspace)],
      );
    });

    test('runs before the local launch of clean and bootstrap', () async {
      for (final command in ['clean', 'bootstrap', 'bs']) {
        final workspace = await createWorkspaceWithOverrides(legacyOverrides);

        await resolveLocalLaunchConfig(
          ['--verbose', command],
          launchContextFor(workspace),
        );

        expect(fileExists(overridesPath(workspace)), isFalse, reason: command);
      }
    });

    test('does not run before the local launch of other commands', () async {
      final workspace = await createWorkspaceWithOverrides(legacyOverrides);

      await resolveLocalLaunchConfig(['list'], launchContextFor(workspace));

      expect(readTextFile(overridesPath(workspace)), legacyOverrides);
    });
  });
}

String overridesPath(Directory workspace) =>
    p.join(workspace.path, 'packages', 'a', 'pubspec_overrides.yaml');

LaunchContext launchContextFor(Directory workspace) => LaunchContext(
  directory: workspace,
  localInstallation: ExecutableInstallation(
    name: ExecutableName('melos'),
    isSelf: false,
    packageRoot: workspace,
  ),
);
