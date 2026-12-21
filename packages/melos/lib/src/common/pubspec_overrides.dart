import 'package:collection/collection.dart';
import 'package:pubspec_parse/pubspec_parse.dart';
import 'package:yaml/yaml.dart';
import 'package:yaml_edit/yaml_edit.dart';

import 'extensions/dependency.dart';
import 'io.dart';

/// Encapsulates the dependency overrides from pubspec_overrides.yaml.
///
/// This is needed since the pubspec_parse library requires a name field to
/// parse the pubspec.
class PubspecOverrides {
  const PubspecOverrides(this.dependencyOverrides);

  factory PubspecOverrides.parse(String yaml) {
    // A file with only comments, or with an empty flow mapping (`{}`), has no
    // overrides. Prepending `name: dummy` to the latter would not be valid
    // YAML.
    final contents = loadYaml(yaml);
    if (contents == null || (contents is Map && contents.isEmpty)) {
      return const PubspecOverrides({});
    }
    final pubspec = Pubspec.parse('name: dummy\n$yaml');
    return PubspecOverrides(pubspec.dependencyOverrides);
  }

  final Map<String, Dependency> dependencyOverrides;
}

/// Removes the Melos-managed `dependency_overrides` from the
/// `pubspec_overrides.yaml` at [path], preserving any user-defined entries.
///
/// Deletes the file if no overrides remain. Returns whether the file was
/// changed or deleted.
bool cleanMelosManagedOverrides(String path) {
  if (!fileExists(path)) {
    return false;
  }
  final updatedContents = mergeMelosPubspecOverrides({}, readTextFile(path));
  if (updatedContents == null) {
    return false;
  }
  if (updatedContents.isEmpty) {
    deleteEntry(path);
  } else {
    writeTextFile(path, updatedContents);
  }
  return true;
}

/// Merges the [melosDependencyOverrides] for other workspace packages into the
/// `pubspec_overrides.yaml` file for a package.
///
/// [melosDependencyOverrides] must contain a mapping of workspace package names
/// to their paths relative to the package.
///
/// [pubspecOverridesContent] are the current contents of the package's
/// `pubspec_overrides.yaml` and may be `null` if the file does not exist.
///
/// Whitespace and comments in an existing `pubspec_overrides.yaml` file are
/// preserved.
///
/// Dependency overrides for a melos workspace package that have not been added
/// by melos are not changed or removed. To mark a dependency override as being
/// managed by melos, it is added to marker comment when first added by this
/// function:
///
/// ```yaml
/// # melos_managed_dependency_overrides: a
/// dependency_overrides:
///   a:
///     path: ../a
/// ```
///
/// This function also takes care of removing any dependency overrides that are
/// obsolete from `dependency_overrides` and the marker comment.
String? mergeMelosPubspecOverrides(
  Map<String, Dependency> melosDependencyOverrides,
  String? pubspecOverridesContent,
) {
  const managedDependencyOverridesMarker = 'melos_managed_dependency_overrides';
  final managedDependencyOverridesRegex = RegExp(
    '^# $managedDependencyOverridesMarker: (.*)\n',
    multiLine: true,
  );
  final pubspecOverridesEditor = YamlEditor(pubspecOverridesContent ?? '');
  final pubspecOverrides =
      pubspecOverridesEditor
              .parseAt([], orElse: () => wrapAsYamlNode(null))
              .value
          as Object?;

  final dependencyOverrides = pubspecOverridesContent?.isEmpty ?? true
      ? null
      : PubspecOverrides.parse(pubspecOverridesContent!).dependencyOverrides;
  final currentManagedDependencyOverrides =
      managedDependencyOverridesRegex
          .firstMatch(pubspecOverridesContent ?? '')
          ?.group(1)
          ?.split(',')
          .toSet() ??
      {};
  final newManagedDependencyOverrides = {...currentManagedDependencyOverrides};

  if (dependencyOverrides != null) {
    for (final dependencyOverride in dependencyOverrides.entries.toList()) {
      final packageName = dependencyOverride.key;

      if (currentManagedDependencyOverrides.contains(packageName)) {
        // This dependency override is managed by melos and might need to be
        // updated.

        if (melosDependencyOverrides.containsKey(packageName)) {
          // Update changed dependency override.
          final currentRef = dependencyOverride.value;
          final newRef = melosDependencyOverrides[packageName];
          if (currentRef != newRef) {
            pubspecOverridesEditor.update(
              ['dependency_overrides', packageName],
              wrapAsYamlNode(
                newRef!.toYaml(),
                collectionStyle: CollectionStyle.BLOCK,
              ),
            );
          }
        } else {
          // Remove obsolete dependency override.
          pubspecOverridesEditor.remove(['dependency_overrides', packageName]);
          dependencyOverrides.remove(packageName);
          newManagedDependencyOverrides.remove(packageName);
        }
      }

      // Remove this dependency from the list of workspace dependency overrides,
      // so we only add new overrides later on.
      melosDependencyOverrides.remove(packageName);
    }
  }

  // The marker comment can name packages that have no entry in
  // `dependency_overrides`, e.g. when it is empty. Those are not managed
  // overrides anymore.
  newManagedDependencyOverrides.removeWhere(
    (packageName) => !(dependencyOverrides?.containsKey(packageName) ?? false),
  );

  if (melosDependencyOverrides.isNotEmpty) {
    // Now melosDependencyOverrides only contains new dependencies that need to
    // be added to the `pubspec_overrides.yaml` file.

    newManagedDependencyOverrides.addAll(melosDependencyOverrides.keys);

    if (pubspecOverrides == null) {
      pubspecOverridesEditor.update(
        [],
        wrapAsYamlNode(
          {
            'dependency_overrides': {
              for (final dependencyOverride in melosDependencyOverrides.entries)
                dependencyOverride.key: dependencyOverride.value.toYaml(),
            },
          },
          collectionStyle: CollectionStyle.BLOCK,
        ),
      );
    } else {
      if (dependencyOverrides == null) {
        pubspecOverridesEditor.update(
          ['dependency_overrides'],
          wrapAsYamlNode(
            {
              for (final dependencyOverride in melosDependencyOverrides.entries)
                dependencyOverride.key: dependencyOverride.value.toYaml(),
            },
            collectionStyle: CollectionStyle.BLOCK,
          ),
        );
      } else {
        for (final dependencyOverride in melosDependencyOverrides.entries) {
          pubspecOverridesEditor.update(
            ['dependency_overrides', dependencyOverride.key],
            wrapAsYamlNode(
              dependencyOverride.value.toYaml(),
              collectionStyle: CollectionStyle.BLOCK,
            ),
          );
        }
      }
    }
  } else {
    // No dependencies need to be added to the `pubspec_overrides.yaml` file.
    // This means it is possible that dependency_overrides and/or
    // melos_managed_dependency_overrides are now empty.
    if ((dependencyOverrides?.isEmpty ?? false) &&
        pubspecOverrides is Map &&
        pubspecOverrides.containsKey('dependency_overrides')) {
      pubspecOverridesEditor.remove(['dependency_overrides']);
    }
  }

  // The changes to the `pubspec_overrides.yaml` file might require a change
  // in the managed dependencies marker comment.
  final setOfManagedDependenciesChanged =
      !const DeepCollectionEquality.unordered().equals(
        currentManagedDependencyOverrides,
        newManagedDependencyOverrides,
      );

  if (pubspecOverridesEditor.edits.isNotEmpty ||
      setOfManagedDependenciesChanged) {
    var result = pubspecOverridesEditor.toString();

    if (setOfManagedDependenciesChanged) {
      if (newManagedDependencyOverrides.isEmpty) {
        // When there are no managed dependencies, remove the marker comment.
        result = result.replaceAll(managedDependencyOverridesRegex, '');
      } else {
        if (!managedDependencyOverridesRegex.hasMatch(result)) {
          // When there is no marker comment, add one.
          result =
              '# $managedDependencyOverridesMarker: '
              '${newManagedDependencyOverrides.join(',')}\n$result';
        } else {
          // When there is a marker comment, update it.
          result = result.replaceFirstMapped(
            managedDependencyOverridesRegex,
            (match) =>
                '# $managedDependencyOverridesMarker: '
                '${newManagedDependencyOverrides.join(',')}\n',
          );
        }
      }
    }

    final trimmedResult = result.trim();
    if (trimmedResult.isEmpty || trimmedResult == '{}') {
      // YamlEditor uses an empty dictionary ({}) when all properties have been
      // removed and the file is essentially empty.
      return '';
    }

    // Make sure the `pubspec_overrides.yaml` file always ends with a newline.
    if (result.isEmpty || !result.endsWith('\n')) {
      result += '\n';
    }

    return result;
  } else {
    return null;
  }
}
