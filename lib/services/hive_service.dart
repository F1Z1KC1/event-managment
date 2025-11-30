import 'package:hive_flutter/hive_flutter.dart';
import '../models/event.dart';
import '../models/user.dart';
import '../utils/app_constants.dart';

class HiveService {
  static const String eventsBoxName = HiveBoxes.events;
  static const String usersBoxName = HiveBoxes.users;
  static const String settingsBoxName = HiveBoxes.settings;

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(EventAdapter());
    Hive.registerAdapter(UserAdapter());

    await Hive.openBox<Event>(eventsBoxName);
    await Hive.openBox<User>(usersBoxName);
    await Hive.openBox(settingsBoxName);
  }

  static Box<Event> getEventsBox() {
    return Hive.box<Event>(eventsBoxName);
  }

  static Box<User> getUsersBox() {
    return Hive.box<User>(usersBoxName);
  }

  static Box getSettingsBox() {
    return Hive.box(settingsBoxName);
  }
}
