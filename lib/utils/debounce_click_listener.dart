import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
class DebouncerClick {
  final int milliseconds = 400;
  Timer? _timer;


  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void dispose() {
    _timer?.cancel();
  }
}
