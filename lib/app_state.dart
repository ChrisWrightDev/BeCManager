import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _checkedIn = prefs.getBool('ff_checkedIn') ?? _checkedIn;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _checkedIn = false;
  bool get checkedIn => _checkedIn;
  set checkedIn(bool value) {
    _checkedIn = value;
    prefs.setBool('ff_checkedIn', value);
  }

  int _loopcount = 0;
  int get loopcount => _loopcount;
  set loopcount(int value) {
    _loopcount = value;
  }

  DateTime? _selectedDateTime;
  DateTime? get selectedDateTime => _selectedDateTime;
  set selectedDateTime(DateTime? value) {
    _selectedDateTime = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
