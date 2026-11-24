// ignore_for_file: avoid_print

import 'dart:io' show Directory, File;

import 'package:path/path.dart' as p;

Future<void> main() async {
  final templatesDir = Directory(
    p.joinAll([
      Directory.current.path,
      'packages',
      'melos',
      'templates',
      'intellij',
    ]),
  );
  final outputPath = p.joinAll([
    Directory.current.path,
    'packages',
    'melos',
    'lib',
    'src',
    'common',
    'intellij_templates.g.dart',
  ]);

  final templateEntries = <MapEntry<String, String>>[];
  for (final entity in templatesDir.listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.tmpl')) {
      continue;
    }
    final relativePath = p.posix.joinAll(
      p.split(p.relative(entity.path, from: templatesDir.path)),
    );
    final contents = entity.readAsStringSync().replaceAll('\r\n', '\n');
    if (contents.contains("'''") || contents.endsWith("'")) {
      throw StateError(
        'Template "$relativePath" cannot be encoded as a triple-single-quoted '
        'Dart string literal.',
      );
    }
    templateEntries.add(MapEntry(relativePath, contents));
  }
  templateEntries.sort((a, b) => a.key.compareTo(b.key));

  final buffer = StringBuffer()
    ..writeln('// This file is generated. Do not manually edit.')
    ..writeln(
      '// Run `dart run scripts/generate_templates.dart` to regenerate.',
    )
    ..writeln('// ignore_for_file: lines_longer_than_80_chars')
    ..writeln()
    ..writeln('const Map<String, String> intellijTemplates = {');

  for (final entry in templateEntries) {
    final isRaw = entry.value.contains(r'$') || entry.value.contains(r'\');
    final openQuote = isRaw ? "r'''" : "'''";
    buffer
      ..writeln("  '${entry.key}': $openQuote")
      ..write(entry.value)
      ..writeln("''',");
  }

  buffer.writeln('};');

  await File(outputPath).writeAsString(buffer.toString());
  print(
    'Generated $outputPath with ${templateEntries.length} IntelliJ templates.',
  );
}
