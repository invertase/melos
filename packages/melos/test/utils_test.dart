import 'dart:io';

import 'package:ansi_styles/ansi_styles.dart';
import 'package:melos/src/common/environment_variable_key.dart';
import 'package:melos/src/common/io.dart';
import 'package:melos/src/common/utils.dart';
import 'package:melos/src/logging.dart';
import 'package:path/path.dart' as p;
import 'package:platform/platform.dart' show FakePlatform;
import 'package:pub_semver/pub_semver.dart';
import 'package:test/test.dart';

import 'matchers.dart';
import 'mock_env.dart';
import 'utils.dart';

void main() {
  group('currentDartVersion', () {
    test('returns correct version', () {
      // We assume that the test is executed with the version of Dart that
      // is on the path.
      expect(
        currentDartVersion('dart'),
        Version.parse(Platform.version.split(' ')[0]),
      );
    });

    test('supports absolute paths', () {
      // We assume that the test is executed with the version of Dart that
      // is on the path, which is what the dart_wrapper uses. The wrapper
      // just makes it easy to construct an absolute path.
      final dartWrapper = p.join(
        Directory.current.path,
        'test/test_assets/dart_wrapper',
      );
      expect(
        currentDartVersion(dartWrapper),
        Version.parse(Platform.version.split(' ')[0]),
      );
    });
  });

  group('pubCommandExecArgs', () {
    test('no sdk path specified', () {
      final workspace = VirtualWorkspaceBuilder('').build();

      expect(
        pubCommandExecArgs(
          workspace: workspace,
          useFlutter: true,
        ),
        ['flutter', 'pub'],
      );
      expect(
        pubCommandExecArgs(
          workspace: workspace,
          useFlutter: false,
        ),
        [if (isPubSubcommand(workspace: workspace)) 'dart', 'pub'],
      );
    });

    test('with sdk path specified', () {
      final sdkPath = p.join('flutter_sdks', 'stable');
      final workspace = VirtualWorkspaceBuilder('', sdkPath: sdkPath).build();

      expect(
        pubCommandExecArgs(
          workspace: workspace,
          useFlutter: true,
        ),
        [p.join(sdkPath, 'bin', 'flutter'), 'pub'],
      );
      expect(
        pubCommandExecArgs(
          workspace: workspace,
          useFlutter: false,
        ),
        [p.join(sdkPath, 'bin', 'dart'), 'pub'],
      );
    });
  });

  group('startProcess', () {
    test('runs command chain in single shell', () async {
      final workspaceDir = await createTemporaryWorkspace(
        workspacePackages: [],
      );
      final testDir = p.join(workspaceDir.path, 'test');

      ensureDir(testDir);

      final logger = TestLogger();
      await startCommand(
        [
          'cd',
          'test',
          '&&',
          if (Platform.isWindows) 'cd' else 'pwd',
        ],
        logger: logger.toMelosLogger(),
        workingDirectory: workspaceDir.path,
      );

      expect(
        logger.output.normalizeLines(),
        ignoringAnsii('$testDir\n'),
      );
    });
  });

  group('ansiStyles', () {
    late bool initialAnsiStylesDisabled;

    setUp(() => initialAnsiStylesDisabled = ansiStylesDisabled);

    tearDown(() => ansiStylesDisabled = initialAnsiStylesDisabled);

    for (final enabled in [true, false]) {
      test(
        'passes on to scripts that styles are '
        '${enabled ? 'enabled' : 'disabled'}',
        () async {
          ansiStylesDisabled = !enabled;
          final workspaceDir = await createTemporaryWorkspace(
            workspacePackages: [],
          );
          const variable = EnvironmentVariableKey.melosAnsiStyles;

          final logger = TestLogger();
          await startCommand(
            ['echo', if (Platform.isWindows) '%$variable%' else '\$$variable'],
            logger: logger.toMelosLogger(),
            workingDirectory: workspaceDir.path,
          );

          expect(logger.output.normalizeLines(), '$enabled\n');
        },
      );

      test(
        'are ${enabled ? 'enabled' : 'disabled'} by the environment variable',
        withMockPlatform(
          () {
            ansiStylesDisabled = enabled;

            applyAnsiStylesEnvironment();

            expect(ansiStylesDisabled, !enabled);
          },
          platform: FakePlatform(
            environment: {
              EnvironmentVariableKey.melosAnsiStyles: enabled.toString(),
            },
          ),
        ),
      );
    }

    test(
      'are left untouched without the environment variable',
      withMockPlatform(
        () {
          ansiStylesDisabled = true;

          applyAnsiStylesEnvironment();

          expect(ansiStylesDisabled, isTrue);
        },
        platform: FakePlatform(environment: {}),
      ),
    );
  });

  group('resolveEnvironmentVariableReferences', () {
    const environment = {'FOO': 'bar', 'FOOBAR': 'baz'};

    group('on POSIX', () {
      test(
        'leaves references untouched so the shell expands them natively',
        withMockPlatform(
          () async {
            expect(
              resolveEnvironmentVariableReferences(
                r'echo $FOO ${FOO} %FOO%',
                environment: environment,
              ),
              r'echo $FOO ${FOO} %FOO%',
            );
          },
          platform: FakePlatform(operatingSystem: 'linux'),
        ),
      );
    });

    group('on Windows', () {
      test(
        'substitutes each reference syntax with its value',
        withMockPlatform(
          () async {
            expect(
              resolveEnvironmentVariableReferences(
                r'echo $FOO',
                environment: environment,
              ),
              'echo bar',
            );
            expect(
              resolveEnvironmentVariableReferences(
                r'echo ${FOO}',
                environment: environment,
              ),
              'echo bar',
            );
            expect(
              resolveEnvironmentVariableReferences(
                'echo %FOO%',
                environment: environment,
              ),
              'echo bar',
            );
          },
          platform: FakePlatform(
            operatingSystem: 'windows',
            environment: const {},
          ),
        ),
      );

      test(
        'only substitutes whole-identifier references',
        withMockPlatform(
          () async {
            expect(
              resolveEnvironmentVariableReferences(
                r'echo $FOOBAR',
                environment: environment,
              ),
              'echo baz',
            );
            expect(
              resolveEnvironmentVariableReferences(
                r'echo $FOO_BAR',
                environment: environment,
              ),
              r'echo $FOO_BAR',
            );
          },
          platform: FakePlatform(
            operatingSystem: 'windows',
            environment: const {},
          ),
        ),
      );

      test(
        'leaves unknown variables untouched',
        withMockPlatform(
          () async {
            expect(
              resolveEnvironmentVariableReferences(
                r'echo $BAR',
                environment: const {},
              ),
              r'echo $BAR',
            );
          },
          platform: FakePlatform(
            operatingSystem: 'windows',
            environment: const {},
          ),
        ),
      );

      test(
        'substitutes variables inherited from the parent process environment',
        withMockPlatform(
          () async {
            expect(
              resolveEnvironmentVariableReferences(
                r'echo $INHERITED',
                environment: const {},
              ),
              'echo qux',
            );
          },
          platform: FakePlatform(
            operatingSystem: 'windows',
            environment: const {'INHERITED': 'qux'},
          ),
        ),
      );

      test(
        'prefers the script environment over an inherited value',
        withMockPlatform(
          () async {
            expect(
              resolveEnvironmentVariableReferences(
                r'echo $FOO',
                environment: environment,
              ),
              'echo bar',
            );
          },
          platform: FakePlatform(
            operatingSystem: 'windows',
            environment: const {'FOO': 'inherited'},
          ),
        ),
      );
    });
  });

  group('isDartInstallation', () {
    test(
      'is true when running from a dart install app bundle',
      withMockPlatform(
        () => expect(isDartInstallation, isTrue),
        platform: FakePlatform(
          resolvedExecutable: p.join(
            'home',
            '.dart-tool',
            'install',
            'app-bundles',
            'melos',
            'hosted',
            'bundle',
            'bin',
            'melos',
          ),
        ),
      ),
    );

    test(
      'is false when running from the Dart VM',
      withMockPlatform(
        () => expect(isDartInstallation, isFalse),
        platform: FakePlatform(
          resolvedExecutable: p.join('sdk', 'bin', 'dart'),
        ),
      ),
    );

    test(
      'is false when a directory only ends with app-bundles',
      withMockPlatform(
        () => expect(isDartInstallation, isFalse),
        platform: FakePlatform(
          resolvedExecutable: p.join('my-app-bundles', 'melos', 'bin', 'melos'),
        ),
      ),
    );

    test(
      'is false when running from another app bundle',
      withMockPlatform(
        () => expect(isDartInstallation, isFalse),
        platform: FakePlatform(
          resolvedExecutable: p.join(
            'app-bundles',
            'melos_extra',
            'hosted',
            'bundle',
            'bin',
            'melos_extra',
          ),
        ),
      ),
    );
  });

  group('mergeYaml', () {
    test('correctly handles value overriding', () {
      final base = {
        'abc': 123,
        'def': [4, 5, 6],
        'ghi': {'j': 'k', 'l': 'm', 'n': 'o'},
        'pqr': ['1', '2', '3'],
        'stu': 'aStringValue',
        'vwx': true,
      };
      const overlay = {
        'abc': 098,
        'def': [7],
        'ghi': {'j': 'i', 'l': 'm', 'n': 'o', 'p': 'q'},
        'pqr': 'differentType',
        'stu': ['another', 'different', 'type'],
        'yza': false,
      };
      mergeMap(base, overlay);
      expect(base, const {
        'abc': 098,
        'def': [4, 5, 6, 7],
        'ghi': {'j': 'i', 'l': 'm', 'n': 'o', 'p': 'q'},
        'pqr': 'differentType',
        'stu': ['another', 'different', 'type'],
        'vwx': true,
        'yza': false,
      });
    });
  });

  group('prompts', () {
    // Regression test for https://github.com/invertase/melos/issues/1057.
    //
    // Some environments report `stdin.hasTerminal == true` while any actual
    // terminal operation (such as reading the echo mode) fails with a
    // `StdinException`. Prompting must degrade to the non-interactive
    // defaults in that case instead of crashing.
    test('fall back to defaults when the terminal throws StdinException', () {
      IOOverrides.runZoned(
        () {
          expect(
            promptBool(defaultsToWithoutPrompt: true),
            isTrue,
          );
          expect(
            promptInput('message', defaultsTo: 'default'),
            'default',
          );
          expect(
            () => promptBool(requirePrompt: true),
            throwsA(isA<PromptException>()),
          );
        },
        stdin: _BrokenStdin.new,
      );
    });
  });
}

class _BrokenStdin implements Stdin {
  @override
  bool get hasTerminal => true;

  @override
  bool get echoMode => throw const StdinException(
    'Error getting terminal echo mode, OS Error: Operation not supported by '
    'device, errno = 19',
  );

  @override
  set echoMode(bool value) => throw const StdinException(
    'Error setting terminal echo mode, OS Error: Operation not supported by '
    'device, errno = 19',
  );

  @override
  bool get lineMode => throw const StdinException(
    'Error getting terminal line mode, OS Error: Operation not supported by '
    'device, errno = 19',
  );

  @override
  set lineMode(bool value) => throw const StdinException(
    'Error setting terminal line mode, OS Error: Operation not supported by '
    'device, errno = 19',
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
