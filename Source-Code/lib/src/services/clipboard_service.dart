import 'package:flutter/services.dart';

class ClipboardService {
  const ClipboardService();

  Future<void> copyText(String text) {
    return Clipboard.setData(ClipboardData(text: text));
  }

  Future<String?> readText() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty) return null;
    return text;
  }
}
