import 'package:core/domain/general/service/clipboard_service.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ClipboardService)
class ClipboardServiceImpl implements ClipboardService {
  @override
  Future<void> setData(String value) => Clipboard.setData(ClipboardData(text: value));
}
