import 'package:shared_preferences/shared_preferences.dart';

const String keyOnBoard = 'on_board_key';

final class Pref {
  late SharedPreferences prefs;

  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveOnBoard(bool value) async {
    await prefs.setBool(keyOnBoard, value);
  }

  bool getOnBoard() {
    return prefs.getBool(keyOnBoard) ?? false;
  }
}
