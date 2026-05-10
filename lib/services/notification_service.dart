import '../data/mock_data.dart';
import '../models/hub_models.dart';

class NotificationService {
  const NotificationService();

  List<HubNotification> listNotifications() {
    return MockData.notifications;
  }
}
