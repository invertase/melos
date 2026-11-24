// This file is generated. Do not manually edit.
// Run `dart run scripts/generate_templates.dart` to regenerate.
// ignore_for_file: lines_longer_than_80_chars

const Map<String, String> intellijTemplates = {
  'modules.xml.tmpl': '''
<?xml version="1.0" encoding="UTF-8"?>
<project version="4">
  <component name="ProjectModuleManager">
    <modules>
{{#modules}}
    </modules>
  </component>
</project>''',
  'modules/dart_package_module.iml.tmpl': r'''
<?xml version="1.0" encoding="UTF-8"?>
<module type="WEB_MODULE" version="4">
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/test" isTestSource="true" />
      <excludeFolder url="file://$MODULE_DIR$/.dart_tool" />
      <excludeFolder url="file://$MODULE_DIR$/.pub" />
      <excludeFolder url="file://$MODULE_DIR$/build" />
    </content>
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Dart SDK" level="project" />
    <orderEntry type="library" name="Dart Packages" level="project" />
  </component>
</module>''',
  'modules/flutter_app_android_java_module.iml.tmpl': r'''
<?xml version="1.0" encoding="UTF-8"?>
<module type="JAVA_MODULE" version="4">
  <component name="FacetManager">
    <facet type="android" name="Android">
      <configuration>
        <option name="ALLOW_USER_CONFIGURATION" value="false" />
        <option name="GEN_FOLDER_RELATIVE_PATH_APT" value="/gen" />
        <option name="GEN_FOLDER_RELATIVE_PATH_AIDL" value="/gen" />
        <option name="MANIFEST_FILE_RELATIVE_PATH" value="/app/src/main/AndroidManifest.xml" />
        <option name="RES_FOLDER_RELATIVE_PATH" value="/app/src/main/res" />
        <option name="ASSETS_FOLDER_RELATIVE_PATH" value="/app/src/main/assets" />
        <option name="LIBS_FOLDER_RELATIVE_PATH" value="/app/src/main/libs" />
        <option name="PROGUARD_LOGS_FOLDER_RELATIVE_PATH" value="/app/src/main/proguard_logs" />
      </configuration>
    </facet>
  </component>
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$/app/src/main/java" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/gen" isTestSource="false" generated="true" />
    </content>
    <orderEntry type="jdk" jdkName="Android API 25 Platform" jdkType="Android SDK" />
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Flutter for Android" level="project" />
  </component>
</module>
''',
  'modules/flutter_app_module.iml.tmpl': r'''
<?xml version="1.0" encoding="UTF-8"?>
<module type="JAVA_MODULE" version="4">
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/test" isTestSource="true" />
      <excludeFolder url="file://$MODULE_DIR$/.dart_tool" />
      <excludeFolder url="file://$MODULE_DIR$/.idea" />
      <excludeFolder url="file://$MODULE_DIR$/.pub" />
      <excludeFolder url="file://$MODULE_DIR$/build" />
      <excludeFolder url="file://$MODULE_DIR$/android/.gradle" />
      <excludeFolder url="file://$MODULE_DIR$/android/.idea" />
      <excludeFolder url="file://$MODULE_DIR$/ios/Flutter" />
      <excludeFolder url="file://$MODULE_DIR$/ios/Pods" />
      <excludeFolder url="file://$MODULE_DIR$/ios/.symlinks" />
      <excludeFolder url="file://$MODULE_DIR$/macos/Flutter" />
      <excludeFolder url="file://$MODULE_DIR$/macos/Pods" />
      <excludeFolder url="file://$MODULE_DIR$/macos/.symlinks" />
    </content>
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Dart SDK" level="project" />
    <orderEntry type="library" name="Flutter Plugins" level="project" />
    <orderEntry type="library" name="Dart Packages" level="project" />
  </component>
</module>
''',
  'modules/flutter_plugin_android_java_module.iml.tmpl': r'''
<?xml version="1.0" encoding="UTF-8"?>
<module type="JAVA_MODULE" version="4">
  <component name="FacetManager">
    <facet type="android" name="Android">
      <configuration>
        <option name="ALLOW_USER_CONFIGURATION" value="false" />
        <option name="GEN_FOLDER_RELATIVE_PATH_APT" value="/gen" />
        <option name="GEN_FOLDER_RELATIVE_PATH_AIDL" value="/gen" />
        <option name="MANIFEST_FILE_RELATIVE_PATH" value="/src/main/AndroidManifest.xml" />
        <option name="RES_FOLDER_RELATIVE_PATH" value="/src/main/res" />
        <option name="ASSETS_FOLDER_RELATIVE_PATH" value="/src/main/assets" />
        <option name="LIBS_FOLDER_RELATIVE_PATH" value="/src/main/libs" />
      </configuration>
    </facet>
  </component>
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$/src/main/java" isTestSource="false" />
      <sourceFolder url="file://$MODULE_DIR$/gen" isTestSource="false" generated="true" />
    </content>
    <orderEntry type="jdk" jdkName="Android API 25 Platform" jdkType="Android SDK" />
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Flutter for Android" level="project" />
  </component>
</module>
''',
  'modules/flutter_plugin_module.iml.tmpl': r'''
<?xml version="1.0" encoding="UTF-8"?>
<module type="JAVA_MODULE" version="4">
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$" isTestSource="false" />
      <excludeFolder url="file://$MODULE_DIR$/.dart_tool" />
      <excludeFolder url="file://$MODULE_DIR$/.idea" />
      <excludeFolder url="file://$MODULE_DIR$/.pub" />
      <excludeFolder url="file://$MODULE_DIR$/build" />
      <excludeFolder url="file://$MODULE_DIR$/example/.dart_tool" />
      <excludeFolder url="file://$MODULE_DIR$/example/.idea" />
      <excludeFolder url="file://$MODULE_DIR$/example/.pub" />
      <excludeFolder url="file://$MODULE_DIR$/example/build" />
      <excludeFolder url="file://$MODULE_DIR$/example/android/.gradle" />
      <excludeFolder url="file://$MODULE_DIR$/example/android/.idea" />
      <excludeFolder url="file://$MODULE_DIR$/example/ios/Flutter" />
      <excludeFolder url="file://$MODULE_DIR$/example/ios/Pods" />
      <excludeFolder url="file://$MODULE_DIR$/example/ios/.symlinks" />
      <excludeFolder url="file://$MODULE_DIR$/example/macos/Flutter" />
      <excludeFolder url="file://$MODULE_DIR$/example/macos/Pods" />
      <excludeFolder url="file://$MODULE_DIR$/example/macos/.symlinks" />
    </content>
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Dart SDK" level="project" />
    <orderEntry type="library" name="Flutter Plugins" level="project" />
    <orderEntry type="library" name="Dart Packages" level="project" />
  </component>
</module>
''',
  'modules/workspace_root_module.iml.tmpl': r'''
<?xml version="1.0" encoding="UTF-8"?>
<module type="WEB_MODULE" version="4">
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="file://$MODULE_DIR$">
      <sourceFolder url="file://$MODULE_DIR$" isTestSource="false" />
    </content>
    <orderEntry type="sourceFolder" forTests="false" />
    <orderEntry type="library" name="Dart SDK" level="project" />
    <orderEntry type="library" name="Dart Packages" level="project" />
  </component>
</module>
''',
  'runConfigurations/dart_run.xml.tmpl': '''
<!-- Generated by Melos -->
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="{{#dartRunName}}" type="DartCommandLineRunConfigurationType" factoryName="Dart Command Line Application">
    <option name="filePath" value="{{#dartRunFilePath}}" />
    <option name="workingDirectory" value="{{#dartRunWorkingDirectory}}" />
    <method v="2" />
  </configuration>
</component>
''',
  'runConfigurations/dart_test.xml.tmpl': '''
<!-- Generated by Melos -->
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="{{#testsName}}" type="DartTestRunConfigurationType" factoryName="Dart Test">
    <option name="filePath" value="{{#testsPath}}" />
    <option name="scope" value="FOLDER" />
    <method v="2" />
  </configuration>
</component>
''',
  'runConfigurations/flutter_run.xml.tmpl': r'''
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="{{#flutterRunName}}" type="FlutterRunConfigurationType" factoryName="Flutter">
    <option name="filePath" value="$PROJECT_DIR$/{{#flutterRunMainDartPathRelative}}" />
    <method v="2" />
  </configuration>
</component>''',
  'runConfigurations/flutter_run_with_args.xml.tmpl': r'''
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="{{#flutterRunName}}" type="FlutterRunConfigurationType" factoryName="Flutter">
    <option name="filePath" value="$PROJECT_DIR$/{{#flutterRunMainDartPathRelative}}" />
    <option name="additionalArgs" value="{{#flutterRunAdditionalArgs}}" />
    <method v="2" />
  </configuration>
</component>''',
  'runConfigurations/flutter_test.xml.tmpl': '''
<!-- Generated by Melos -->
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="{{#testsName}}" type="FlutterTestConfigType" factoryName="Flutter Test">
    <option name="testDir" value="{{#testsPath}}" />
    <method v="2" />
  </configuration>
</component>
''',
  'runConfigurations/shell_script.xml.tmpl': r'''
<!-- Generated by Melos -->
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="{{#scriptName}}" type="ShConfigurationType">
    <option name="EXECUTE_SCRIPT_FILE" value="false" />
    <option name="INDEPENDENT_SCRIPT_PATH" value="true" />
    <option name="INDEPENDENT_SCRIPT_WORKING_DIRECTORY" value="false" />
    <option name="SCRIPT_WORKING_DIRECTORY" value="$PROJECT_DIR$" />
    <option name="SCRIPT_TEXT" value="melos {{#scriptArgs}}" />
    <option name="EXECUTE_IN_TERMINAL" value="{{#executeInTerminal}}"/>
    <method v="2" />
  </configuration>
</component>
''',
  'vcs.xml.tmpl': '''
<?xml version="1.0" encoding="UTF-8"?>
<project version="4">
  <component name="VcsDirectoryMappings">
    <mapping directory="" vcs="Git" />
  </component>
</project>''',
};
