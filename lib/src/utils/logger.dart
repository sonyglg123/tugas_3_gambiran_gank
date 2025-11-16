import 'package:intl/intl.dart';

mixin Logger {
  bool _enableLog = false;

  void enableLog() {
    _enableLog = true;
  }

  void log(String label, message) {
    if (_enableLog) {
      final l = label.toUpperCase();
      final now = DateTime.now().toLocal();

      DateFormat simple = DateFormat("dd/MM/yyyy HH:mm:ss");
      String idFormat = simple.format(now);

      print('[$l]  TIME=$idFormat  MSG=$message');
    }
  }
}
