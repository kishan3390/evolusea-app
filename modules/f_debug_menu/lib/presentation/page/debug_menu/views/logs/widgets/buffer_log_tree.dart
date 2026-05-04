import 'package:flutter/foundation.dart';
import 'package:fimber/fimber.dart';

class BufferLogTree extends LogTree with ChangeNotifier {
  factory BufferLogTree() => _instance;

  BufferLogTree._privateConstructor();

  static final BufferLogTree _instance = BufferLogTree._privateConstructor();

  static const int _maxBufferSize = 1000;
  final List<String> _buffer = <String>[];

  @override
  void log(String level, String message, {String? tag, dynamic ex, StackTrace? stacktrace}) {
    final String logMessage = '[${DateTime.now()}] $level ${tag ?? ''} $message';
    String fullMessage = logMessage;

    if (ex != null) {
      fullMessage += '\nException: $ex';
      _buffer.add(fullMessage);
    } else {
      _buffer.add(logMessage);
    }

    if (stacktrace != null) {
      final String stacktraceMessage = 'Stacktrace:\n$stacktrace';
      _buffer.add(stacktraceMessage);
      fullMessage += '\n$stacktraceMessage';
    }

    if (_buffer.length > _maxBufferSize) {
      _buffer.replaceRange(0, _buffer.length, _buffer.skip(_buffer.length - _maxBufferSize));
    }

    notifyListeners();
  }

  List<String> getLogs() => List<String>.unmodifiable(_buffer);

  void clearLogs() {
    _buffer.clear();
    notifyListeners();
  }

  @override
  List<String> getLevels() => <String>['V', 'D', 'I', 'W', 'E'];
}
