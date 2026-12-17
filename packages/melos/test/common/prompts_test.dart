import 'package:ansi_styles/ansi_styles.dart';
import 'package:melos/src/common/prompts.dart';
import 'package:test/test.dart';

void main() {
  group('renderChoices', () {
    late bool previousAnsiStylesDisabled;

    setUp(() {
      previousAnsiStylesDisabled = ansiStylesDisabled;
      ansiStylesDisabled = true;
      addTearDown(() => ansiStylesDisabled = previousAnsiStylesDisabled);
    });

    test('marks the selected option', () {
      expect(
        renderChoices(['a', 'b', 'c'], 1),
        '  a\n'
        '❯ b\n'
        '  c\n',
      );
    });

    test('indents the following lines of multi-line options', () {
      expect(
        renderChoices(['a\n  └> description', 'b'], 0),
        '❯ a\n'
        '    └> description\n'
        '  b\n',
      );
    });
  });

  group('terminalLineCount', () {
    test('counts one row per line', () {
      expect(terminalLineCount('a\nb\nc\n', 80), 3);
      expect(terminalLineCount('a\nb\nc', 80), 3);
    });

    test('counts empty lines', () {
      expect(terminalLineCount('a\n\nb\n', 80), 3);
    });

    test('counts wrapped lines', () {
      expect(terminalLineCount('${'x' * 10}\n', 10), 1);
      expect(terminalLineCount('${'x' * 11}\n', 10), 2);
      expect(terminalLineCount('${'x' * 25}\nshort\n', 10), 4);
    });

    test('ignores ANSI escape codes', () {
      expect(terminalLineCount('\x1B[36m${'x' * 10}\x1B[39m\n', 10), 1);
    });
  });
}
