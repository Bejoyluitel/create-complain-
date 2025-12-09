import 'package:flutter/material.dart';

class ConnectivityProvider extends ChangeNotifier {
  // Simple stub provider — always online. Replace with actual connectivity logic if needed.
  bool _isOnline = true;
  bool get isOnline => _isOnline;

  void setOnline(bool val) {
    _isOnline = val;
    notifyListeners();
  }
}
