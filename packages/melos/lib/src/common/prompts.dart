import 'dart:io';

import 'package:ansi_styles/ansi_styles.dart';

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

/// Displays a numbered list of [options] and returns the one chosen by the
/// user, either by number or by its exact `toString()` value.
///
/// If [defaultsTo] is given, it is returned when the user enters an empty line.
T askChoice<T>(
  String message,
  Iterable<T> options, {
  T? defaultsTo,
  String prompt = 'Enter your choice',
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
