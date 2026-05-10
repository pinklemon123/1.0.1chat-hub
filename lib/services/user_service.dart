import '../data/mock_data.dart';
import '../models/hub_models.dart';

class UserService {
  const UserService();

  HubUser get currentUser => MockData.currentUser;

  HubUser userById(String id) {
    return MockData.userById(id);
  }
}
