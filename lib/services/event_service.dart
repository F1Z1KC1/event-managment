import 'package:hive/hive.dart';
import '../models/event.dart';
import 'hive_service.dart';

class EventService {
  final Box<Event> _eventsBox = HiveService.getEventsBox();

  Future<void> addEvent(Event event) async {
    await _eventsBox.add(event);
  }

  Future<void> updateEvent(Event event) async {
    // Hive'da event'i bulup güncelle
    final index = _eventsBox.values.toList().indexWhere((e) => e.id == event.id);
    if (index != -1) {
      final key = _eventsBox.keyAt(index);
      await _eventsBox.put(key, event);
    }
  }

  Future<void> deleteEvent(Event event) async {
    // Hive'da event'i bulup sil
    final index = _eventsBox.values.toList().indexWhere((e) => e.id == event.id);
    if (index != -1) {
      final key = _eventsBox.keyAt(index);
      await _eventsBox.delete(key);
    }
  }

  List<Event> getAllEvents() {
    return _eventsBox.values.toList();
  }

  List<Event> getEventsByDate(DateTime date) {
    return _eventsBox.values.where((event) {
      return event.date.year == date.year &&
          event.date.month == date.month &&
          event.date.day == date.day;
    }).toList();
  }

  List<Event> getEventsByDateRange(DateTime start, DateTime end) {
    return _eventsBox.values.where((event) {
      return event.date.isAfter(start.subtract(const Duration(days: 1))) &&
          event.date.isBefore(end.add(const Duration(days: 1)));
    }).toList();
  }

  List<Event> searchEvents(String query) {
    final lowerQuery = query.toLowerCase();
    return _eventsBox.values.where((event) {
      return event.title.toLowerCase().contains(lowerQuery) ||
          event.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  List<Event> getEventsByStatus(String status) {
    return _eventsBox.values.where((event) => event.status == status).toList();
  }

  Map<DateTime, List<Event>> getEventsGroupedByDate() {
    final Map<DateTime, List<Event>> grouped = {};

    for (var event in _eventsBox.values) {
      final date = DateTime(event.date.year, event.date.month, event.date.day);

      if (grouped[date] == null) {
        grouped[date] = [];
      }
      grouped[date]!.add(event);
    }

    return grouped;
  }
}
