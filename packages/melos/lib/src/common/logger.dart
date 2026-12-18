import 'dart:async';
import 'dart:io' as io;

import 'package:ansi_styles/ansi_styles.dart';

/// Writes errors, status messages, trace output and progress indicators.
///
/// [StandardLogger] and [VerboseLogger] write to the process's stdout and
/// stderr. Wrap a [Logger] in a `MelosLogger` to get Melos's own output
/// styling.
abstract class Logger {
  /// Creates a [StandardLogger], which doesn't print trace output.
  factory Logger.standard() = StandardLogger;

  /// Creates a [VerboseLogger], which prints trace output.
  ///
  /// If [logTime] is `true`, each line is prefixed with the time elapsed since
  /// the logger was created.
  factory Logger.verbose({bool logTime = true}) =>
      VerboseLogger(logTime: logTime);

  /// Whether trace output is printed.
  bool get isVerbose;

  /// Prints an error message.
  void stderr(String message);

  /// Prints a status message.
  void stdout(String message);

  /// Prints trace output.
  void trace(String message);

  /// Prints [message] to stdout, without a trailing newline.
  void write(String message);

  /// Starts an indeterminate progress display.
  Progress progress(String message);
}

/// A handle to an indeterminate progress display.
abstract class Progress {
  Progress(this.message) : _stopwatch = Stopwatch()..start();

  final String message;
  final Stopwatch _stopwatch;

  Duration get elapsed => _stopwatch.elapsed;

  /// Finishes the progress display, printing [message] or, if [showTiming] is
  /// `true`, the elapsed time.
  void finish({String? message, bool showTiming = false});

  /// Cancels the progress display.
  void cancel();
}

/// Whether stdout is a terminal that can display ANSI escape codes, such as
/// those that animate a progress spinner.
bool get _terminalSupportsAnsi =>
    io.stdout.supportsAnsiEscapes &&
    io.stdioType(io.stdout) == io.StdioType.terminal;

/// A [Logger] that doesn't print trace output.
class StandardLogger implements Logger {
  Progress? _currentProgress;

  @override
  bool get isVerbose => false;

  @override
  void stderr(String message) {
    _cancelProgress();
    io.stderr.writeln(message);
  }

  @override
  void stdout(String message) {
    _cancelProgress();
    io.stdout.writeln(message);
  }

  @override
  void trace(String message) {}

  @override
  void write(String message) {
    _cancelProgress();
    io.stdout.write(message);
  }

  @override
  Progress progress(String message) {
    _cancelProgress();
    return _currentProgress = _terminalSupportsAnsi
        ? _AnsiProgress(message)
        : _SimpleProgress(this, message);
  }

  void _cancelProgress() {
    final progress = _currentProgress;
    _currentProgress = null;
    progress?.cancel();
  }
}

/// A [Logger] that prints trace output.
class VerboseLogger implements Logger {
  VerboseLogger({this.logTime = false});

  /// Whether each line is prefixed with the time elapsed since the logger was
  /// created.
  final bool logTime;

  final _stopwatch = Stopwatch()..start();

  @override
  bool get isVerbose => true;

  @override
  void stdout(String message) => io.stdout.writeln('${_prefix()}$message');

  @override
  void stderr(String message) =>
      io.stderr.writeln('${_prefix()}${AnsiStyles.red(message)}');

  @override
  void trace(String message) =>
      io.stdout.writeln('${_prefix()}${AnsiStyles.gray(message)}');

  @override
  void write(String message) => io.stdout.write(message);

  @override
  Progress progress(String message) => _SimpleProgress(this, message);

  String _prefix() {
    if (!logTime) {
      return '';
    }

    final elapsed = _stopwatch.elapsedMilliseconds / 1000.0;
    final minutes = elapsed ~/ 60;
    final seconds = (elapsed - minutes * 60.0).toStringAsFixed(3);
    final time = minutes > 0
        ? '${minutes % 60}m ${seconds.padLeft(6, '0')}s'
        : '${seconds}s';

    return '[${time.padLeft(11)}] ';
  }
}

/// A [Progress] that prints its message once and nothing else.
class _SimpleProgress extends Progress {
  _SimpleProgress(Logger logger, super.message) {
    logger.stdout('$message...');
  }

  @override
  void cancel() {}

  @override
  void finish({String? message, bool showTiming = false}) {}
}

/// A [Progress] that animates a spinner after its message until it ends.
class _AnsiProgress extends Progress {
  _AnsiProgress(super.message) {
    _timer = Timer.periodic(
      const Duration(milliseconds: 80),
      (_) => _updateDisplay(),
    );
    io.stdout.write('$message...  '.padRight(40));
    _updateDisplay();
  }

  static const _animationFrames = ['/', '-', r'\', '|'];

  late final Timer _timer;

  @override
  void cancel() {
    if (_timer.isActive) {
      _timer.cancel();
      _updateDisplay(isDone: true);
    }
  }

  @override
  void finish({String? message, bool showTiming = false}) {
    if (_timer.isActive) {
      _timer.cancel();
      _updateDisplay(
        isDone: true,
        message: message,
        showTiming: showTiming,
      );
    }
  }

  void _updateDisplay({
    bool isDone = false,
    String? message,
    bool showTiming = false,
  }) {
    final frame = isDone
        ? ''
        : _animationFrames[_timer.tick % _animationFrames.length];
    io.stdout.write('\b$frame');
    if (!isDone) {
      return;
    }

    if (message != null) {
      io.stdout.write(message.isEmpty ? ' ' : message);
    } else if (showTiming) {
      final seconds = (elapsed.inMilliseconds / 1000.0).toStringAsFixed(1);
      io.stdout.write('${seconds}s');
    } else {
      io.stdout.write(' ');
    }
    io.stdout.writeln();
  }
}
