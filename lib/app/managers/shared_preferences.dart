// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../core/extensions/date_time.dart';
// import '../../core/extensions/string.dart';
// import '../constants/app_const.dart';

// class SharedPrefManager {
//   SharedPrefManager(this.prefs);

//   final SharedPreferences prefs;

//   //! Theme
//   Future<void> saveTheme(String mode) async {
//     await prefs.setString(AppPrefsKey.themeState, mode);
//   }

//   /// by default: system
//   ThemeMode getTheme() {
//     final mode = prefs.getString(AppPrefsKey.themeState);
//     if (mode.isNotNullOrEmpty) {
//       if (mode == ThemeMode.light.name) return ThemeMode.light;
//       if (mode == ThemeMode.dark.name) return ThemeMode.dark;
//     }
//     return ThemeMode.system;
//   }

//   //! First Choosen Language
//   Future<void> saveOnboardCheckedIn() async {
//     await prefs.setBool(AppPrefsKey.onBoardState, true);
//   }

//   bool get isCheckedInOnboard =>
//       prefs.getBool(AppPrefsKey.onBoardState) ?? false;

//   //! Daily word [HomePage]
//   /// '[word, definition, dd/MM/yyyy]'
//   Future<void> saveDailyWord(List<String> wordData) async {
//     await prefs.setStringList(AppPrefsKey.dailyWordString, wordData);
//   }

//   /// '[word, definition, dd/MM/yyyy]'
//   List<String>? get getDailyWord =>
//       prefs.getStringList(AppPrefsKey.dailyWordString);

//   //! Notification [SettingPage]
//   Future<void> saveScheduleNotiTime(TimeOfDay time) async {
//     await prefs.setString(AppPrefsKey.scheduleNotiDateString, time.getHHmm);
//   }

//   TimeOfDay? get getScheduleNotiTime =>
//       prefs.getString(AppPrefsKey.scheduleNotiDateString)?.toTimeOfDay;

//   void removeScheduleNotiTime() =>
//       prefs.remove(AppPrefsKey.scheduleNotiDateString);

//   //! Favourite word
//   List<String> get getFavouriteWords =>
//       prefs.getStringList(AppPrefsKey.favouriteWordStringL) ?? [];

//   Future<void> addFavouriteWord(String word) async {
//     Set<String> list =
//         prefs.getStringList(AppPrefsKey.favouriteWordStringL)?.toSet() ?? {};
//     list.add(word);
//     await prefs.setStringList(AppPrefsKey.favouriteWordStringL, list.toList());
//   }

//   Future<void> saveFavouriteWord(List<String> words) async {
//     await prefs.setStringList(AppPrefsKey.favouriteWordStringL, words);
//   }

//   Future<void> removeFavouriteWord(String word) async {
//     Set<String> list =
//         prefs.getStringList(AppPrefsKey.favouriteWordStringL)?.toSet() ?? {};
//     if (list.isNotEmpty) {
//       list.removeWhere((element) => element == word);
//       await prefs.setStringList(
//           AppPrefsKey.favouriteWordStringL, list.toList());
//     }
//   }

//   void clearAllFavouriteWords() =>
//       prefs.remove(AppPrefsKey.favouriteWordStringL);

//   //! Favourite word
//   List<String> get getKnownWords =>
//       prefs.getStringList(AppPrefsKey.knownWordStringL) ?? [];

//   Future<void> addKnownWord(String word) async {
//     Set<String> list =
//         prefs.getStringList(AppPrefsKey.knownWordStringL)?.toSet() ?? {};
//     list.add(word);
//     await prefs.setStringList(AppPrefsKey.knownWordStringL, list.toList());
//   }

//   Future<void> addKnownWordList(List<String> words) async {
//     Set<String> list =
//         prefs.getStringList(AppPrefsKey.knownWordStringL)?.toSet() ?? {};
//     list.addAll(words);
//     await prefs.setStringList(AppPrefsKey.knownWordStringL, list.toList());
//   }

//   Future<void> saveKnownWord(List<String> words) async {
//     await prefs.setStringList(AppPrefsKey.knownWordStringL, words);
//   }

//   Future<void> removeKnownWord(String word) async {
//     Set<String> list =
//         prefs.getStringList(AppPrefsKey.knownWordStringL)?.toSet() ?? {};
//     if (list.isNotEmpty) {
//       list.removeWhere((element) => element == word);
//       await prefs.setStringList(AppPrefsKey.knownWordStringL, list.toList());
//     }
//   }

//   void clearAllKnownWords() => prefs.remove(AppPrefsKey.knownWordStringL);

//   //! Cart
//   Future<void> setCartBags(List<String> list) async {
//     await prefs.setStringList(AppPrefsKey.cartBagWordStringL, list);
//   }

//   List<String> get getCartBags =>
//       prefs.getStringList(AppPrefsKey.cartBagWordStringL) ?? [];

//   void removeLocalCartBags() => prefs.remove(AppPrefsKey.cartBagWordStringL);

//   //! Sliding puzzle
//   Future<void> slidingPuzzleMusic(bool isOn) async {
//     await prefs.setBool(AppPrefsKey.slidingPuzzleMusic, isOn);
//   }

//   bool get getSlidingPuzzleMusic =>
//       prefs.getBool(AppPrefsKey.slidingPuzzleMusic) ?? true;

//   Future<void> slidingPuzzleSound(bool isOn) async {
//     await prefs.setBool(AppPrefsKey.slidingPuzzleSound, isOn);
//   }

//   bool get getSlidingPuzzleSound =>
//       prefs.getBool(AppPrefsKey.slidingPuzzleSound) ?? true;

//   //! Coach mark
//   // Main
//   Future<void> saveCoachMarkMain() async {
//     await prefs.setBool(AppPrefsKey.coachMarkMain, false);
//   }

//   bool get getCoachMarkMain => prefs.getBool(AppPrefsKey.coachMarkMain) ?? true;
//   // Home
//   Future<void> saveCoachMarkHome() async {
//     await prefs.setBool(AppPrefsKey.coachMarkHome, false);
//   }

//   bool get getCoachMarkHome => prefs.getBool(AppPrefsKey.coachMarkHome) ?? true;
//   // Word detail
//   Future<void> saveCoachMarkWordDetail() async {
//     await prefs.setBool(AppPrefsKey.coachMarkWordDetail, false);
//   }

//   bool get getCoachMarkWordDetail =>
//       prefs.getBool(AppPrefsKey.coachMarkWordDetail) ?? true;
// }


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/extensions/date_time.dart';
import '../../core/extensions/string.dart';
import '../constants/app_const.dart';

class SharedPrefManager {
  SharedPrefManager(this.prefs);

  final SharedPreferences prefs;

  // ================= THEME =================
  Future<void> saveTheme(String mode) async {
    await prefs.setString(AppPrefsKey.themeState, mode);
  }

  ThemeMode getTheme() {
    final mode = prefs.getString(AppPrefsKey.themeState);
    if (mode.isNotNullOrEmpty) {
      if (mode == ThemeMode.light.name) return ThemeMode.light;
      if (mode == ThemeMode.dark.name) return ThemeMode.dark;
    }
    return ThemeMode.system;
  }

  // ================= ONBOARD =================
  Future<void> saveOnboardCheckedIn() async {
    await prefs.setBool(AppPrefsKey.onBoardState, true);
  }

  bool get isCheckedInOnboard =>
      prefs.getBool(AppPrefsKey.onBoardState) ?? false;

  // ================= DAILY WORD =================
  Future<void> saveDailyWord(List<String> wordData) async {
    await prefs.setStringList(AppPrefsKey.dailyWordString, wordData);
  }

  List<String>? get getDailyWord =>
      prefs.getStringList(AppPrefsKey.dailyWordString);

  // ================= NOTIFICATION =================
  Future<void> saveScheduleNotiTime(TimeOfDay time) async {
    await prefs.setString(AppPrefsKey.scheduleNotiDateString, time.getHHmm);
  }

  TimeOfDay? get getScheduleNotiTime =>
      prefs.getString(AppPrefsKey.scheduleNotiDateString)?.toTimeOfDay;

  void removeScheduleNotiTime() =>
      prefs.remove(AppPrefsKey.scheduleNotiDateString);

  // ================= FAVOURITE =================
  List<String> get getFavouriteWords =>
      _cleanList(prefs.getStringList(AppPrefsKey.favouriteWordStringL));

  Future<void> saveFavouriteWord(List<String> words) async {
    await prefs.setStringList(
        AppPrefsKey.favouriteWordStringL, _cleanList(words));
  }

  Future<void> addFavouriteWord(String word) async {
    if (word.trim().isEmpty) return;
    final list = getFavouriteWords.toSet()..add(word);
    await saveFavouriteWord(list.toList());
  }

  Future<void> removeFavouriteWord(String word) async {
    final list = getFavouriteWords.toSet()..remove(word);
    await saveFavouriteWord(list.toList());
  }

  void clearAllFavouriteWords() =>
      prefs.remove(AppPrefsKey.favouriteWordStringL);

  // ================= KNOWN WORD =================
  List<String> get getKnownWords =>
      _cleanList(prefs.getStringList(AppPrefsKey.knownWordStringL));

  Future<void> saveKnownWord(List<String> words) async {
    await prefs.setStringList(
        AppPrefsKey.knownWordStringL, _cleanList(words));
  }

  Future<void> addKnownWord(String word) async {
    if (word.trim().isEmpty) return;
    final list = getKnownWords.toSet()..add(word);
    await saveKnownWord(list.toList());
  }

  Future<void> addKnownWordList(List<String> words) async {
    final list = getKnownWords.toSet()..addAll(_cleanList(words));
    await saveKnownWord(list.toList());
  }

  Future<void> removeKnownWord(String word) async {
    final list = getKnownWords.toSet()..remove(word);
    await saveKnownWord(list.toList());
  }

  void clearAllKnownWords() =>
      prefs.remove(AppPrefsKey.knownWordStringL);

  // ================= CART =================
  Future<void> setCartBags(List<String> list) async {
    await prefs.setStringList(
        AppPrefsKey.cartBagWordStringL, _cleanList(list));
  }

  List<String> get getCartBags =>
      _cleanList(prefs.getStringList(AppPrefsKey.cartBagWordStringL));

  void removeLocalCartBags() =>
      prefs.remove(AppPrefsKey.cartBagWordStringL);

  // ================= SLIDING PUZZLE =================
  Future<void> slidingPuzzleMusic(bool isOn) async {
    await prefs.setBool(AppPrefsKey.slidingPuzzleMusic, isOn);
  }

  bool get getSlidingPuzzleMusic =>
      prefs.getBool(AppPrefsKey.slidingPuzzleMusic) ?? true;

  Future<void> slidingPuzzleSound(bool isOn) async {
    await prefs.setBool(AppPrefsKey.slidingPuzzleSound, isOn);
  }

  bool get getSlidingPuzzleSound =>
      prefs.getBool(AppPrefsKey.slidingPuzzleSound) ?? true;

  // ================= COACH MARK =================
  Future<void> saveCoachMarkMain() async {
    await prefs.setBool(AppPrefsKey.coachMarkMain, false);
  }

  bool get getCoachMarkMain => prefs.getBool(AppPrefsKey.coachMarkMain) ?? true;

  Future<void> saveCoachMarkHome() async {
    await prefs.setBool(AppPrefsKey.coachMarkHome, false);
  }

  bool get getCoachMarkHome => prefs.getBool(AppPrefsKey.coachMarkHome) ?? true;

  Future<void> saveCoachMarkWordDetail() async {
    await prefs.setBool(AppPrefsKey.coachMarkWordDetail, false);
  }

  bool get getCoachMarkWordDetail =>
      prefs.getBool(AppPrefsKey.coachMarkWordDetail) ?? true;

  // ================= HELPER =================
  List<String> _cleanList(List<String>? list) {
    if (list == null) return [];
    return list
        .where((e) => e.trim().isNotEmpty)
        .toSet()
        .toList();
  }
}
