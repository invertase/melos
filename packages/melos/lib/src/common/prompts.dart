import 'dart:io';

import 'dart:math';

import 'package:ansi_styles/ansi_styles.dart';
import 'package:meta/meta.dart';

import 'platform.dart';

/// Moves the cursor up one line and clears it.
void _clearPreviousLine() {
  if (ansiStylesDisabled) return;
  stdout.write('\x1B[1A\x1B[2K\r');
}

/// Prompts the user and returns the first line read that passes [validate].
///
/// [validate] defaults to checking that the input is not empty. If
/// [defaultsTo] is given, it is shown after the [message] and is returned when
/// the user enters an empty line.
///
/// If [chevron] is `true`, a `»` is appended to the prompt.
String askLine(
  String message, {
  bool Function(String)? validate,
  String? defaultsTo,
  bool chevron = true,
}) {
  // Some environments report `stdin.hasTerminal == true` while terminal
  // operations fail. Reading the echo mode throws a [StdinException] there,
  // which lets callers fall back to non-interactive defaults.
  stdin.echoMode;

  var isValid = validate ?? (s) => s.trim().isNotEmpty;
  if (defaultsTo != null) {
    final validateInput = isValid;
    isValid = (s) => s.trim().isEmpty || validateInput(s);
  }

  void writePrompt(String prefix, String chevronSymbol) {
    stdout.write('$prefix ${AnsiStyles.gray.bold(message)}');
    if (defaultsTo != null) stdout.write(' ($defaultsTo)');
    if (chevron) stdout.write(AnsiStyles.white(' $chevronSymbol'));
    stdout.write(' ');
    // Clear the rest of the line.
    if (!ansiStylesDisabled) stdout.write('\x1B[0K');
  }

  var prefix = AnsiStyles.cyan('?');
  while (true) {
    if (message.isNotEmpty) writePrompt(prefix, '»');

    final input = stdin.readLineSync();
    if (input == null) {
      throw const StdinException('Reached end of input while prompting.');
    }
    final line = input.trim();

    if (!isValid(line)) {
      prefix = AnsiStyles.red('✗');
      _clearPreviousLine();
      continue;
    }

    if (!ansiStylesDisabled) {
      _clearPreviousLine();
      writePrompt(AnsiStyles.green('✔'), '‥');
      stdout.writeln(AnsiStyles.gray(line));
    }

    return line.isEmpty && defaultsTo != null ? defaultsTo : line;
  }
}

/// Presents a yes/no prompt to the user.
bool askYesNo(String message, {bool defaultsTo = false}) {
  final result = askLine(
    '$message ${defaultsTo ? '(Y/n)' : '(y/N)'}',
    validate: (s) {
      final answer = s.trim().toLowerCase();
      return answer.isEmpty || answer.startsWith('y') || answer.startsWith('n');
    },
  ).toLowerCase();

  if (result.isEmpty) return defaultsTo;
  return result.startsWith('y');
}

/// Lets the user pick one of [options] and returns it.
///
/// If [interactive] is `true` and the terminal supports it, the user moves
/// through the options with the arrow keys (or `j`/`k`, or a digit to jump to
/// that option) and confirms with enter. The selection starts at [defaultsTo],
/// or at the first option.
///
/// Otherwise a numbered list is shown and the user types either the number or
/// the exact `toString()` value of an option. If [defaultsTo] is given, it is
/// returned when the user enters an empty line.
T askChoice<T>(
  String message,
  Iterable<T> options, {
  T? defaultsTo,
  String prompt = 'Enter your choice',
  bool interactive = true,
}) {
  final optionList = options.toList();
  if (optionList.isEmpty) {
    throw ArgumentError.value(options, 'options', 'may not be empty.');
  }
  if (defaultsTo != null && !optionList.contains(defaultsTo)) {
    throw ArgumentError.value(
      defaultsTo,
      'defaultsTo',
      'is not contained in the options.',
    );
  }
  final names = optionList.map((option) => option.toString()).toList();

  if (interactive && _supportsArrowKeys) {
    final index = _askChoiceWithArrowKeys(
      message,
      names,
      initialIndex: defaultsTo == null ? 0 : optionList.indexOf(defaultsTo),
    );
    return optionList[index];
  }

  final buffer = StringBuffer()
    ..writeln('$message:')
    ..writeln();
  for (var i = 0; i < optionList.length; i++) {
    buffer.write('${i + 1}) ${names[i]}');
    if (optionList[i] == defaultsTo) buffer.write(' [Default - Press Enter]');
    buffer.writeln();
  }
  stdout.writeln(AnsiStyles.gray.bold(buffer.toString()));

  final line = askLine(
    prompt,
    chevron: false,
    validate: (s) {
      if (s.isEmpty) return defaultsTo != null;
      if (names.contains(s)) return true;
      final index = int.tryParse(s);
      return index != null && index >= 1 && index <= optionList.length;
    },
  );

  if (line.isEmpty) return defaultsTo as T;
  final index = int.tryParse(line);
  if (index != null) return optionList[index - 1];
  return optionList[names.indexOf(line)];
}

/// Whether the terminal can be driven for [askChoice]'s arrow-key mode.
///
/// Windows consoles don't reliably deliver arrow keys as escape sequences in
/// non-line mode, so they use the numbered list instead.
bool get _supportsArrowKeys =>
    !ansiStylesDisabled &&
    !currentPlatform.isWindows &&
    stdin.hasTerminal &&
    stdout.hasTerminal;

const _esc = 0x1B;

/// A key press that is relevant to [askChoice]'s arrow-key mode.
sealed class _Key {
  const _Key();
}

class _Up extends _Key {
  const _Up();
}

class _Down extends _Key {
  const _Down();
}

class _Enter extends _Key {
  const _Enter();
}

class _Digit extends _Key {
  const _Digit(this.value);

  final int value;
}

class _Other extends _Key {
  const _Other();
}

/// Reads a single key press from stdin, which must not be in line mode.
_Key _readKey() {
  int read() {
    final byte = stdin.readByteSync();
    if (byte == -1) {
      throw const StdinException('Reached end of input while prompting.');
    }
    return byte;
  }

  final byte = read();
  switch (byte) {
    case _esc:
      // Arrow keys are sent as `ESC [ A` or, in application cursor mode,
      // `ESC O A`.
      final next = read();
      if (next != 0x5B && next != 0x4F) return const _Other();
      return switch (read()) {
        0x41 => const _Up(),
        0x42 => const _Down(),
        _ => const _Other(),
      };
    case 0x0A || 0x0D:
      return const _Enter();
    case 0x6B: // k
      return const _Up();
    case 0x6A: // j
      return const _Down();
    case >= 0x31 && <= 0x39: // 1-9
      return _Digit(byte - 0x30);
    default:
      return const _Other();
  }
}

/// Returns the index of the option the user picked with the arrow keys.
int _askChoiceWithArrowKeys(
  String message,
  List<String> names, {
  required int initialIndex,
}) {
  // Throws a [StdinException] in environments where terminal operations fail,
  // which lets callers fall back to non-interactive defaults (see [askLine]).
  final oldEchoMode = stdin.echoMode;
  final oldLineMode = stdin.lineMode;

  stdout.writeln(
    '${AnsiStyles.cyan('?')} ${AnsiStyles.gray.bold(message)} '
    '${AnsiStyles.gray('(use arrow keys, enter to select)')}',
  );

  var index = initialIndex;
  var renderedLines = 0;

  void render() {
    // Move back to the start of the previously rendered options and clear
    // everything below the cursor before drawing them again.
    if (renderedLines > 0) stdout.write('\x1B[${renderedLines}A\r');
    stdout.write('\x1B[0J');
    final rendered = renderChoices(names, index);
    stdout.write(rendered);
    renderedLines = terminalLineCount(rendered, stdout.terminalColumns);
  }

  try {
    stdin
      ..echoMode = false
      ..lineMode = false;

    while (true) {
      render();
      switch (_readKey()) {
        case _Up():
          index = (index - 1) % names.length;
        case _Down():
          index = (index + 1) % names.length;
        case _Digit(:final value) when value <= names.length:
          index = value - 1;
        case _Enter():
          // Replace the header and the options with a summary line.
          stdout
            ..write('\x1B[${renderedLines + 1}A\r\x1B[0J')
            ..writeln(
              '${AnsiStyles.green('✔')} ${AnsiStyles.gray.bold(message)} '
              '${AnsiStyles.white('‥')} '
              '${AnsiStyles.gray(names[index].split('\n').first)}',
            );
          return index;
        case _Digit() || _Other():
          break;
      }
    }
  } finally {
    stdin
      ..lineMode = oldLineMode
      ..echoMode = oldEchoMode;
  }
}

/// Renders [names] as the option list of [askChoice]'s arrow-key mode, with
/// the option at [selectedIndex] highlighted.
///
/// Options whose name spans several lines have their following lines
/// indented to line up with the first.
@visibleForTesting
String renderChoices(List<String> names, int selectedIndex) {
  final buffer = StringBuffer();
  for (var i = 0; i < names.length; i++) {
    final selected = i == selectedIndex;
    final marker = selected ? AnsiStyles.cyan('❯') : ' ';
    final name = names[i].split('\n').join('\n  ');
    buffer.writeln('$marker ${selected ? AnsiStyles.cyan(name) : name}');
  }
  return buffer.toString();
}

final _ansiEscape = RegExp('\x1B\\[[0-9;]*[A-Za-z]');

/// The number of terminal rows that [text] takes up when written to a
/// terminal that is [columns] wide, taking line wrapping into account.
///
/// A trailing newline doesn't start a new row.
@visibleForTesting
int terminalLineCount(String text, int columns) {
  final lines = text.split('\n');
  if (lines.last.isEmpty) lines.removeLast();
  return lines.fold(0, (total, line) {
    final width = line.replaceAll(_ansiEscape, '').runes.length;
    return total + max(1, (width / max(1, columns)).ceil());
  });
}
