import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:homework10/app/application.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

void main() {
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }
  runApp(Application());
}
