part of 'runner.dart';

mixin _CleanMixin on _Melos {
  Future<void> clean({
    GlobalOptions? global,
    PackageFilters? packageFilters,
  }) async {
    final workspace = await createWorkspace(
      global: global,
      packageFilters: packageFilters,
    );

    return _runLifecycle(
      workspace,
      CommandWithLifecycle.clean,
      () async {
        logger.log('Cleaning workspace...');

        workspace.filteredPackages.values.forEach(_cleanPackage);

        cleanMelosManagedOverrides(
          utils.pubspecOverridesPathForDirectory(workspace.path),
        );

        await cleanIntelliJ(workspace);

        logger
          ..newLine()
          ..log(
            'Workspace cleaned. You will need to run the bootstrap command '
            'again to use this workspace.',
          );
      },
    );
  }

  void _cleanPackage(Package package) {
    final pathsToClean = [
      ...cleanablePubFilePaths,
      '.dart_tool',
    ].map((relativePath) => p.join(package.path, relativePath));

    for (final path in pathsToClean) {
      try {
        deleteEntry(path);
      } catch (error) {
        logger.warning('Failed to delete $path: $error');
      }
    }

    // Strip any Melos-managed dependency overrides from per-package
    // `pubspec_overrides.yaml` files. These were written by older versions of
    // Melos (pre pub-workspaces); current versions write to the workspace
    // root file instead, but cleaning these keeps legacy workspaces tidy.
    cleanMelosManagedOverrides(
      p.join(package.path, 'pubspec_overrides.yaml'),
    );
  }

  Future<void> cleanIntelliJ(MelosWorkspace workspace) async {
    if (dirExists(workspace.ide.intelliJ.runConfigurationsDir.path)) {
      final melosXmlGlob = createGlob(
        p.join(
          workspace.ide.intelliJ.runConfigurationsDir.path,
          '$kRunConfigurationPrefix*.xml',
        ),
        currentDirectoryPath: workspace.path,
      );

      await for (final melosXmlFile in melosXmlGlob.listFileSystem(
        const LocalFileSystem(),
      )) {
        deleteEntry(melosXmlFile.path);
      }
    }
  }
}
