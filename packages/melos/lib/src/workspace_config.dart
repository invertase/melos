import 'dart:io';

import 'package:ansi_styles/ansi_styles.dart';
import 'package:collection/collection.dart';
import 'package:glob/glob.dart';
import 'package:meta/meta.dart';
import 'package:path/path.dart' as p;
import 'package:pubspec_parse/pubspec_parse.dart';
import 'package:yaml/yaml.dart';
import 'package:yaml_edit/yaml_edit.dart';

import '../melos.dart';
import 'common/git_repository.dart';
import 'common/glob.dart';
import 'common/glob_equality.dart';
import 'common/io.dart';
import 'common/utils.dart';
import 'common/validation.dart';
import 'package.dart';
import 'scripts.dart';

/// IDE-specific configurations.
@immutable
class IDEConfigs {
  const IDEConfigs({this.intelliJ = IntelliJConfig.disabled});

  factory IDEConfigs.fromYaml(Map<Object?, Object?> yaml) {
    return IDEConfigs(
      // IntelliJ support is opt-in: without an `intellij` section it
      // stays disabled and no files are generated.
      intelliJ: yaml.containsKey('intellij')
          ? IntelliJConfig.fromYaml(yaml['intellij'])
          : IntelliJConfig.disabled,
    );
  }

  static const empty = IDEConfigs();

  final IntelliJConfig intelliJ;

  Map<String, Object?> toJson() {
    return {
      'intellij': intelliJ.toJson(),
    };
  }

  @override
  bool operator ==(Object other) =>
      other is IDEConfigs &&
      runtimeType == other.runtimeType &&
      other.intelliJ == intelliJ;

  @override
  int get hashCode => Object.hashAll([runtimeType, intelliJ]);

  @override
  String toString() {
    return '''
IDEConfigs(
  intelliJ: ${intelliJ.toString().indent('  ')},
)''';
  }
}

/// IntelliJ-specific configurations
@immutable
class IntelliJConfig {
  const IntelliJConfig({
    this.enabled = _defaultEnabled,
    this.moduleNamePrefix = _defaultModuleNamePrefix,
    this.executeInTerminal = _defaultExecuteInTerminal,
    this.generateAppRunConfigs = _defaultGenerateAppRunConfigs,
    this.scriptNamePrefix = _defaultScriptNamePrefix,
    this.runArguments = const {},
  });

  factory IntelliJConfig.fromYaml(Object? yaml) {
    if (yaml is Map<Object?, Object?>) {
      final moduleNamePrefix = yaml.containsKey('moduleNamePrefix')
          ? assertKeyIsA<String>(
              map: yaml,
              key: 'moduleNamePrefix',
              path: 'ide/intellij',
            )
          : _defaultModuleNamePrefix;
      // An explicit `ide/intellij` section enables generation unless
      // `enabled` is set to `false`.
      final enabled = yaml.containsKey('enabled')
          ? assertKeyIsA<bool>(key: 'enabled', map: yaml, path: 'ide/intellij')
          : _defaultEnabled;
      final executeInTerminal = yaml.containsKey('executeInTerminal')
          ? assertKeyIsA<bool>(
              key: 'executeInTerminal',
              map: yaml,
              path: 'ide/intellij',
            )
          : _defaultExecuteInTerminal;
      final generateAppRunConfigs = yaml.containsKey('generateAppRunConfigs')
          ? assertKeyIsA<bool>(
              key: 'generateAppRunConfigs',
              map: yaml,
              path: 'ide/intellij',
            )
          : _defaultGenerateAppRunConfigs;
      final scriptNamePrefix = yaml.containsKey('scriptNamePrefix')
          ? assertKeyIsA<String>(
              key: 'scriptNamePrefix',
              map: yaml,
              path: 'ide/intellij',
            )
          : _defaultScriptNamePrefix;
      final runArguments = _runArgumentsFromYaml(yaml);

      return IntelliJConfig(
        enabled: enabled,
        moduleNamePrefix: moduleNamePrefix,
        executeInTerminal: executeInTerminal,
        generateAppRunConfigs: generateAppRunConfigs,
        scriptNamePrefix: scriptNamePrefix,
        runArguments: runArguments,
      );
    } else {
      final enabled = assertIsA<bool>(
        value: yaml,
        key: 'intellij',
        path: 'ide',
      );
      return IntelliJConfig(enabled: enabled);
    }
  }

  static Map<String, List<IdeRunConfiguration>> _runArgumentsFromYaml(
    Map<Object?, Object?> yaml,
  ) {
    const path = 'ide/intellij/runArguments';
    final runArgumentsYaml = assertKeyIsA<Map<Object?, Object?>?>(
      key: 'runArguments',
      map: yaml,
      path: 'ide/intellij',
    );

    final runArguments = <String, List<IdeRunConfiguration>>{};
    for (final MapEntry(:key, :value)
        in (runArgumentsYaml ?? const {}).entries) {
      final packageName = assertIsA<String>(
        value: key,
        key: key ?? 'null',
        path: path,
      );
      if (packageName.startsWith(extensionFieldPrefix)) {
        continue;
      }

      final runConfigurationsYaml = assertIsA<List<Object?>>(
        value: value,
        key: packageName,
        path: path,
      );
      final runConfigurations = [
        for (final (index, runConfiguration) in runConfigurationsYaml.indexed)
          IdeRunConfiguration.fromYaml(
            assertIsA<Map<Object?, Object?>>(
              value: runConfiguration,
              index: index,
              path: '$path/$packageName',
            ),
            path: '$path/$packageName/$index',
          ),
      ];

      final fileNameSuffixes = <String?>{};
      for (final runConfiguration in runConfigurations) {
        if (!fileNameSuffixes.add(runConfiguration.fileNameSuffix)) {
          throw MelosConfigException(
            'The run configurations at $path/$packageName must have unique '
            'names and only one of them can be the default, which is an entry '
            'that has "default: true" or that has no name.',
          );
        }
      }

      runArguments[packageName] = runConfigurations;
    }
    return runArguments;
  }

  static const empty = IntelliJConfig();

  /// The configuration used when no `ide/intellij` section is present:
  /// IntelliJ support is opt-in, so generation is disabled.
  static const disabled = IntelliJConfig(enabled: false);

  static const _defaultModuleNamePrefix = 'melos_';
  static const _defaultScriptNamePrefix = 'Melos Run -> ';
  static const _defaultEnabled = true;
  static const _defaultExecuteInTerminal = true;
  static const _defaultGenerateAppRunConfigs = true;

  final bool enabled;

  final String moduleNamePrefix;

  final bool executeInTerminal;

  final bool generateAppRunConfigs;

  final String scriptNamePrefix;

  final Map<String, List<IdeRunConfiguration>> runArguments;

  /// The entry points that are configured in [runArguments], by package name.
  Map<String, List<String>> get entryPoints => {
    for (final MapEntry(key: packageName, value: runConfigurations)
        in runArguments.entries)
      packageName: [
        for (final runConfiguration in runConfigurations)
          ?runConfiguration.entryPoint,
      ],
  };

  Object? toJson() {
    return {
      'enabled': enabled,
      'moduleNamePrefix': moduleNamePrefix,
      'executeInTerminal': executeInTerminal,
      'generateAppRunConfigs': generateAppRunConfigs,
      'scriptNamePrefix': scriptNamePrefix,
      'runArguments': runArguments.map(
        (key, value) => MapEntry(
          key,
          value.map((e) => e.toJson()).toList(),
        ),
      ),
    };
  }

  @override
  bool operator ==(Object other) =>
      other is IntelliJConfig &&
      runtimeType == other.runtimeType &&
      other.enabled == enabled &&
      other.moduleNamePrefix == moduleNamePrefix &&
      other.executeInTerminal == executeInTerminal &&
      other.generateAppRunConfigs == generateAppRunConfigs &&
      other.scriptNamePrefix == scriptNamePrefix &&
      const DeepCollectionEquality().equals(
        other.runArguments,
        runArguments,
      );

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    enabled,
    moduleNamePrefix,
    executeInTerminal,
    generateAppRunConfigs,
    scriptNamePrefix,
    const DeepCollectionEquality().hash(runArguments),
  ]);

  @override
  String toString() {
    return '''
IntelliJConfig(
  enabled: $enabled,
  moduleNamePrefix: $moduleNamePrefix,
  executeInTerminal: $executeInTerminal,
  generateAppRunConfigs: $generateAppRunConfigs,
  scriptNamePrefix: $scriptNamePrefix,
  runArguments: $runArguments,
)
''';
  }
}

@immutable
class AggregateChangelogConfig {
  const AggregateChangelogConfig({
    required this.path,
    required this.packageFilters,
    this.isWorkspaceChangelog = false,
    this.description,
  });

  const AggregateChangelogConfig.workspace()
    : this(
        isWorkspaceChangelog: true,
        path: 'CHANGELOG.md',
        packageFilters: const PackageFilters(),
        description: '''
All notable changes to this project will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.
''',
      );

  final bool isWorkspaceChangelog;
  final String path;
  final PackageFilters packageFilters;
  final String? description;

  Map<String, Object?> toJson() {
    return {
      'isWorkspaceChangelog': isWorkspaceChangelog,
      'path': path,
      'packageFilters': packageFilters.toJson(),
      'description': description,
    };
  }

  @override
  bool operator ==(Object other) =>
      other is AggregateChangelogConfig &&
      runtimeType == other.runtimeType &&
      other.isWorkspaceChangelog == isWorkspaceChangelog &&
      other.path == path &&
      other.packageFilters == packageFilters &&
      other.description == description;

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    isWorkspaceChangelog,
    path,
    packageFilters,
    description,
  ]);

  @override
  String toString() {
    return '''
AggregateChangelogConfig(
  isWorkspaceChangelog: $isWorkspaceChangelog,
  path: $path,
  packageFilters: $packageFilters,
  description: $description,
)''';
  }
}

@immutable
class MelosWorkspaceConfig {
  MelosWorkspaceConfig({
    required this.path,
    required this.name,
    required this.packages,
    this.sdkPath,
    this.quiet = false,
    this.repository,
    this.categories = const {},
    this.ignore = const [],
    this.scripts = Scripts.empty,
    this.ide = IDEConfigs.empty,
    this.commands = CommandConfigs.empty,
    this.pub = const PubClientConfig(),
    this.useRootAsPackage = false,
    this.discoverNestedWorkspaces = false,
    this.melosCommand = defaultMelosCommand,
  }) {
    _validate();
  }

  factory MelosWorkspaceConfig.fromYaml(
    Map<Object?, Object?> pubspecYaml, {
    required String path,
    List<String> melosCommand = defaultMelosCommand,
  }) {
    final name = assertKeyIsA<String>(key: 'name', map: pubspecYaml);
    if (!isValidPubPackageName(name)) {
      throw MelosConfigException(
        'The name $name is not a valid pub package name.',
      );
    }

    final melosYaml = pubspecYaml['melos'] as Map<Object?, Object?>? ?? {};

    HostedGitRepository? repository;
    if (melosYaml.containsKey('repository')) {
      final repositoryYaml = melosYaml['repository'];

      if (repositoryYaml is Map<Object?, Object?>) {
        final type = assertKeyIsA<String>(
          key: 'type',
          map: repositoryYaml,
          path: 'repository',
        );
        final origin = assertKeyIsA<String>(
          key: 'origin',
          map: repositoryYaml,
          path: 'repository',
        );
        final owner = assertKeyIsA<String>(
          key: 'owner',
          map: repositoryYaml,
          path: 'repository',
        );
        final repositoryName = assertKeyIsA<String>(
          key: 'name',
          map: repositoryYaml,
          path: 'repository',
        );

        try {
          repository = parseHostedGitRepositorySpec(
            type,
            origin,
            owner,
            repositoryName,
          );
        } on FormatException catch (e) {
          throw MelosConfigException(e.toString());
        }
      } else if (repositoryYaml is String) {
        repository = _urlToRepository(repositoryYaml);
      } else if (repositoryYaml != null) {
        throw MelosConfigException(
          'The repository value must be a string or repository spec',
        );
      }
    } else if (pubspecYaml.containsKey('repository')) {
      final repositoryYaml = pubspecYaml['repository'];
      if (repositoryYaml is String) {
        repository = _urlToRepository(repositoryYaml);
      }
    }

    final packages = assertListIsA<String>(
      key: 'workspace',
      map: pubspecYaml,
      isRequired: false,
      assertItemIsA: (index, value) => assertIsA<String>(
        value: value,
        index: index,
        path: 'workspace',
      ),
    );

    final categories = assertMapIsA<String, List<String>>(
      key: 'categories',
      map: melosYaml,
      isRequired: false,
      assertKey: (value) => assertIsA<String>(
        value: value,
      ),
      assertValue: (key, value) => assertListIsA<String>(
        key: key!,
        map: (melosYaml['categories'] ?? {}) as Map<Object?, Object?>,
        isRequired: false,
        assertItemIsA: (index, value) => assertIsA<String>(
          value: value,
          index: index,
        ),
      ),
    );

    final ignore = assertListIsA<String>(
      key: 'ignore',
      map: melosYaml,
      isRequired: false,
      assertItemIsA: (index, value) => assertIsA<String>(
        value: value,
        index: index,
        path: 'ignore',
      ),
    );

    final scriptsMap = assertKeyIsA<Map<Object?, Object?>?>(
      key: 'scripts',
      map: melosYaml,
    );

    final ideMap = assertKeyIsA<Map<Object?, Object?>?>(
      key: 'ide',
      map: melosYaml,
    );

    final commandMap = assertKeyIsA<Map<Object?, Object?>?>(
      key: 'command',
      map: melosYaml,
    );

    final sdkPath = assertKeyIsA<String?>(
      key: 'sdkPath',
      map: melosYaml,
    );

    final quiet =
        assertKeyIsA<bool?>(
          key: 'quiet',
          map: melosYaml,
        ) ??
        false;

    final useRootAsPackage =
        assertKeyIsA<bool?>(
          key: 'useRootAsPackage',
          map: melosYaml,
        ) ??
        false;

    final discoverNestedWorkspaces =
        assertKeyIsA<bool?>(
          key: 'discoverNestedWorkspaces',
          map: melosYaml,
        ) ??
        false;

    final pubConfig = melosYaml.containsKey('pub')
        ? PubClientConfig.fromYaml(melosYaml['pub'])
        : const PubClientConfig();

    return MelosWorkspaceConfig(
      path: path,
      name: name,
      repository: repository,
      pub: pubConfig,
      sdkPath: sdkPath,
      quiet: quiet,
      categories: categories.map(
        (key, value) => MapEntry(
          key,
          value.map(Glob.new).toList(),
        ),
      ),
      packages: packages
          .map((package) => createGlob(package, currentDirectoryPath: path))
          .toList(),
      ignore: ignore
          .map((ignore) => createGlob(ignore, currentDirectoryPath: path))
          .toList(),
      scripts: scriptsMap == null
          ? Scripts.empty
          : Scripts.fromYaml(scriptsMap, workspacePath: path),
      ide: ideMap == null ? IDEConfigs.empty : IDEConfigs.fromYaml(ideMap),
      commands: commandMap == null
          ? CommandConfigs.empty
          : CommandConfigs.fromYaml(
              commandMap,
              workspacePath: path,
              repositoryIsConfigured: repository != null,
            ),
      useRootAsPackage: useRootAsPackage,
      discoverNestedWorkspaces: discoverNestedWorkspaces,
      melosCommand: melosCommand,
    );
  }

  MelosWorkspaceConfig.empty()
    : this(
        name: 'Melos',
        packages: [],
        path: Directory.current.path,
        commands: CommandConfigs.empty,
        pub: const PubClientConfig(),
        useRootAsPackage: false,
        discoverNestedWorkspaces: false,
      );

  @visibleForTesting
  MelosWorkspaceConfig.emptyWith({
    String? name,
    String? path,
    bool? useRootAsPackage,
    bool? discoverNestedWorkspaces,
  }) : this(
         name: name ?? 'Melos',
         packages: [],
         path: path ?? Directory.current.path,
         commands: CommandConfigs.empty,
         pub: const PubClientConfig(),
         useRootAsPackage: useRootAsPackage ?? false,
         discoverNestedWorkspaces: discoverNestedWorkspaces ?? false,
       );

  /// Loads the [MelosWorkspaceConfig] for the workspace at [workspaceRoot].
  static Future<MelosWorkspaceConfig> fromWorkspaceRoot(
    Directory workspaceRoot, {
    List<String> melosCommand = defaultMelosCommand,
  }) async {
    final rootPubspecFile = File(pubspecPathForDirectory(workspaceRoot.path));

    if (!rootPubspecFile.existsSync()) {
      throw UnresolvedWorkspace(
        multiLine([
          'Found no pubspec.yaml file in "${workspaceRoot.path}".',
          '',
          'You must have a ${AnsiStyles.bold('pubspec.yaml')} file in the root '
              'of your workspace.',
          '',
          'For more information, see: '
              'https://melos.invertase.dev/configuration/overview',
        ]),
      );
    }

    late final Object? rootPubspecContent;
    try {
      rootPubspecContent = loadYamlNode(
        await rootPubspecFile.readAsString(),
        sourceUrl: rootPubspecFile.uri,
      ).toPlainObject();
    } on YamlException catch (error) {
      throw MelosConfigException('Failed to parse root pubspec.yaml:\n$error');
    }

    if (rootPubspecContent is! Map<Object?, Object?>) {
      throw MelosConfigException('pubspec.yaml must contain a valid YAML.');
    }

    if (rootPubspecContent['melos'] is! Map<Object?, Object?>?) {
      throw MelosConfigException(
        'If a melos section is present in the root pubspec.yaml file, it must '
        'be a map.',
      );
    }

    return MelosWorkspaceConfig.fromYaml(
      rootPubspecContent,
      path: workspaceRoot.path,
      melosCommand: melosCommand,
    );
  }

  /// Handles the case where a workspace could not be found in the [current]
  /// or a parent directory by throwing an error with a helpful message.
  static Future<Never> handleWorkspaceNotFound(Directory current) async {
    final legacyWorkspace = await _findRootPubspec(current);
    if (legacyWorkspace != null) {
      throw UnresolvedWorkspace(
        multiLine([
          'From version 7.0.0, the ${AnsiStyles.bold('melos')} package must be '
              'added as a dev_dependency in the root '
              '${AnsiStyles.bold('pubspec.yaml')} file.',
          '',
          'For more information on migrating to version 7.0.0, see: '
              'https://melos.invertase.dev/migration/7'
              '',
          'To migrate at a later time, ensure you have version 6.3.0 or below '
              'installed: dart pub global activate melos 6.3.0',
        ]),
      );
    }

    throw UnresolvedWorkspace(
      multiLine([
        'Your current directory does not appear to be within a Melos '
            'workspace.',
        '',
        'For setting up a workspace, see: '
            'https://melos.invertase.dev/getting-started#setup',
      ]),
    );
  }

  static Future<Directory?> _findRootPubspec(Directory start) async {
    final rootPubspecFile = File(pubspecPathForDirectory(start.path));
    if (rootPubspecFile.existsSync()) {
      final pubspec = Pubspec.parse(rootPubspecFile.readAsStringSync());
      if (pubspec.devDependencies.keys.contains('melos')) {
        return start;
      }
    }

    final parent = start.parent;
    return parent.path == start.path ? null : _findRootPubspec(parent);
  }

  static HostedGitRepository _urlToRepository(String repositoryYaml) {
    Uri repositoryUrl;
    try {
      repositoryUrl = Uri.parse(repositoryYaml);
    } on FormatException catch (e) {
      throw MelosConfigException(
        'The repository URL $repositoryYaml is not a valid URL:\n $e',
      );
    }

    try {
      return parseHostedGitRepositoryUrl(repositoryUrl);
    } on FormatException catch (e) {
      throw MelosConfigException(e.toString());
    }
  }

  /// The absolute path to the workspace folder.
  final String path;

  /// The name of the melos workspace – used by IDE documentation.
  final String name;

  /// The hosted git repository which contains the workspace.
  final HostedGitRepository? repository;

  /// A list of [Glob]s for paths that should be searched for packages.
  final List<Glob> packages;

  /// A map of [Glob]s for paths that should be searched for packages.
  final Map<String, List<Glob>> categories;

  /// A list of [Glob]s for paths that should be excluded from the search for
  /// packages.
  final List<Glob> ignore;

  /// A list of scripts that can be executed with `melos run` or will be
  /// executed before/after some specific melos commands.
  final Scripts scripts;

  /// IDE-specific configurations.
  ///
  /// This allows connecting the different [scripts] to the IDE or tells melos
  /// to generate the necessary files for mono-repositories to work in the IDE.
  final IDEConfigs ide;

  /// Command-specific configurations.
  ///
  /// This allows customizing the default behaviour of melos commands.
  final CommandConfigs commands;

  /// Configuration for interacting with pub or alternate registries.
  final PubClientConfig pub;

  /// Path to the Dart/Flutter SDK that should be used, unless overridden though
  /// the command line option or the environment variable.
  final String? sdkPath;

  /// Whether to only print warnings, errors and the output of failed commands,
  /// unless overridden though the command line option or the environment
  /// variable. Defaults to false.
  final bool quiet;

  /// Whether to include the repository root as a package in the workspace.
  /// Defaults to false.
  final bool useRootAsPackage;

  /// Whether to recursively discover packages in nested workspaces.
  /// Defaults to false.
  final bool discoverNestedWorkspaces;

  /// The command used to invoke Melos itself when a script runs a nested Melos
  /// command (e.g. `melos exec`).
  final List<String> melosCommand;

  /// Validates this workspace configuration for consistency.
  void _validate() {
    final workspaceDir = Directory(path);
    if (!workspaceDir.isAbsolute) {
      throw MelosConfigException('path must be an absolute path but got $path');
    }

    final linkToCommits = commands.version.linkToCommits;
    if (linkToCommits && repository == null) {
      throw MelosConfigException(
        'repository must be specified if commands/version/linkToCommits is true',
      );
    }

    if (commands.version.workspaceTag &&
        commands.version.mode != VersioningMode.fixed) {
      throw MelosConfigException(
        'commands/version/workspaceTag can only be enabled if '
        'commands/version/mode is "fixed"',
      );
    }

    scripts.validate();
    _validatePhysicalWorkspace();
  }

  /// Validates the physical workspace on the file system.
  void _validatePhysicalWorkspace() {
    try {
      if (!dirExists(path)) {
        throw MelosConfigException(
          'The path $path does not point to a directory',
        );
      }
    } on FileSystemException catch (e) {
      throw MelosConfigException(
        'The path $path does not point to a directory: ${e.message}',
      );
    }
  }

  @override
  bool operator ==(Object other) =>
      other is MelosWorkspaceConfig &&
      runtimeType == other.runtimeType &&
      other.path == path &&
      other.name == name &&
      other.repository == repository &&
      other.sdkPath == sdkPath &&
      other.quiet == quiet &&
      other.useRootAsPackage == useRootAsPackage &&
      other.discoverNestedWorkspaces == discoverNestedWorkspaces &&
      const DeepCollectionEquality(
        GlobEquality(),
      ).equals(other.packages, packages) &&
      const DeepCollectionEquality(
        GlobEquality(),
      ).equals(other.ignore, ignore) &&
      other.scripts == scripts &&
      other.ide == ide &&
      other.commands == commands &&
      other.pub == pub;

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    path,
    name,
    repository,
    sdkPath,
    quiet,
    useRootAsPackage,
    discoverNestedWorkspaces,
    const DeepCollectionEquality(GlobEquality()).hash(packages),
    const DeepCollectionEquality(GlobEquality()).hash(ignore),
    scripts,
    ide,
    commands,
    pub,
  ]);

  Map<String, Object> toJson() {
    return {
      'melos': {
        if (repository != null) 'repository': repository!,
        if (sdkPath != null) 'sdkPath': sdkPath!,
        if (quiet) 'quiet': quiet,
        if (useRootAsPackage) 'useRootAsPackage': useRootAsPackage,
        if (discoverNestedWorkspaces)
          'discoverNestedWorkspaces': discoverNestedWorkspaces,
        'categories': categories.map((category, packages) {
          return MapEntry(
            category,
            packages.map((p) => p.pattern).toList(),
          );
        }),
        if (ignore.isNotEmpty)
          'ignore': ignore.map((p) => p.toString()).toList(),
        if (scripts.isNotEmpty) 'scripts': scripts.toJson(),
        'ide': ide.toJson(),
        'command': commands.toJson(),
        'pub': pub.toJson(),
      },
    };
  }

  YamlNode toYaml() {
    return wrapAsYamlNode(toJson());
  }

  @override
  String toString() {
    return '''
MelosWorkspaceConfig(
  path: $path,
  name: $name,
  repository: $repository,
  sdkPath: $sdkPath,
  quiet: $quiet,
  useRootAsPackage: $useRootAsPackage,
  categories: $categories,
  packages: $packages,
  ignore: $ignore,
  scripts: ${scripts.toString().indent('  ')},
  ide: ${ide.toString().indent('  ')},
  commands: ${commands.toString().indent('  ')},
  pub: $pub,
)''';
  }
}

/// An exception thrown when a Melos workspace could not be resolved.
class UnresolvedWorkspace implements MelosException {
  UnresolvedWorkspace(this.message);

  final String message;

  @override
  String toString() => message;
}

/// A single named run configuration with an optional entry point and
/// additional arguments.
@immutable
class IdeRunConfiguration {
  const IdeRunConfiguration({
    this.args = '',
    this.name,
    this.entryPoint,
    this.isDefault = false,
  });

  factory IdeRunConfiguration.fromYaml(
    Map<Object?, Object?> yaml, {
    String? path,
  }) {
    final rawEntryPoint = assertKeyIsA<String?>(
      key: 'entryPoint',
      map: yaml,
      path: path,
    )?.trim();
    final entryPoint = rawEntryPoint == null
        ? null
        : p.posix.normalize(rawEntryPoint.replaceAll(r'\', '/'));
    if (rawEntryPoint != null &&
        entryPoint != null &&
        !_isInsidePackage(rawEntryPoint, entryPoint)) {
      throw MelosConfigException(
        'The entryPoint "$rawEntryPoint"${path == null ? '' : ' at $path'} '
        'must be a path inside of the package, relative to the package root.',
      );
    }

    return IdeRunConfiguration(
      name: assertKeyIsA<String?>(key: 'name', map: yaml, path: path),
      args: assertKeyIsA<String?>(key: 'args', map: yaml, path: path) ?? '',
      entryPoint: entryPoint,
      isDefault:
          assertKeyIsA<bool?>(key: 'default', map: yaml, path: path) ?? false,
    );
  }

  static bool _isInsidePackage(String rawEntryPoint, String entryPoint) {
    return rawEntryPoint.isNotEmpty &&
        !p.posix.isAbsolute(entryPoint) &&
        !p.windows.isAbsolute(rawEntryPoint) &&
        entryPoint != '.' &&
        entryPoint != '..' &&
        !entryPoint.startsWith('../');
  }

  final String? name;
  final String args;

  /// The Dart file to run, relative to the package root and using `/` as the
  /// separator, which defaults to `lib/main.dart` when not specified.
  final String? entryPoint;

  final bool isDefault;

  /// Whether this run configuration replaces the default run configuration of
  /// the package, which is the case when it is marked as the default or when
  /// it has no name.
  bool get replacesDefault => isDefault || (name?.isEmpty ?? true);

  /// The suffix that distinguishes the generated file of this run
  /// configuration from the others of the same package, which is `null` when
  /// it [replacesDefault].
  String? get fileNameSuffix => replacesDefault ? null : name;

  Map<String, Object?> toJson() => {
    'name': name,
    'args': args,
    if (entryPoint != null) 'entryPoint': entryPoint,
    'default': isDefault,
  };

  @override
  bool operator ==(Object other) =>
      other is IdeRunConfiguration &&
      runtimeType == other.runtimeType &&
      other.name == name &&
      other.args == args &&
      other.entryPoint == entryPoint &&
      other.isDefault == isDefault;

  @override
  int get hashCode =>
      Object.hashAll([runtimeType, name, args, entryPoint, isDefault]);

  @override
  String toString() {
    return '''
IdeRunConfiguration(
  name: $name,
  args: $args,
  entryPoint: $entryPoint,
  isDefault: $isDefault,
)''';
  }
}
