import 'package:flutter/foundation.dart';
import '../models/event.dart';
import '../services/event_service.dart';

class EventProvider extends ChangeNotifier {
  final EventService _eventService = EventService();
  List<Event> _events = [];
  DateTime _selectedDate = DateTime.now();
  String _searchQuery = '';
  String _selectedStatus = 'all';

  List<Event> get events => _getFilteredEvents();
  List<Event> get allEvents => _events;
  DateTime get selectedDate => _selectedDate;
  String get searchQuery => _searchQuery;
  String get selectedStatus => _selectedStatus;

  EventProvider() {
    loadEvents();
  }

  void loadEvents() {
    _events = _eventService.getAllEvents();
    notifyListeners();
  }

  List<Event> _getFilteredEvents() {
    var filtered = List<Event>.from(_events);

    if (_searchQuery.isNotEmpty) {
      filtered = _eventService.searchEvents(_searchQuery);
    }

    if (_selectedStatus != 'all') {
      filtered = filtered.where((event) => event.status == _selectedStatus).toList();
    }

    filtered.sort((a, b) => b.date.compareTo(a.date));

    return filtered;
  }

  List<Event> getEventsForDate(DateTime date) {
    return _eventService.getEventsByDate(date);
  }

  Map<DateTime, List<Event>> getEventsGroupedByDate() {
    return _eventService.getEventsGroupedByDate();
  }

  Future<void> addEvent(Event event) async {
    await _eventService.addEvent(event);
    loadEvents();
  }

  Future<void> updateEvent(Event event) async {
    event.updatedAt = DateTime.now();
    await _eventService.updateEvent(event);
    loadEvents();
  }

  Future<void> deleteEvent(Event event) async {
    await _eventService.deleteEvent(event);
    loadEvents();
  }

  void setSelectedDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedStatus(String status) {
    _selectedStatus = status;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedStatus = 'all';
    notifyListeners();
  }
}
