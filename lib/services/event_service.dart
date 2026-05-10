import '../data/mock_events.dart';
import '../models/event_model.dart';

class EventService {
  const EventService();

  List<CampusEvent> listEvents() {
    return MockEvents.events;
  }
}
