import '../data/mock_data.dart';
import '../models/hub_models.dart';

class AuthService {
  const AuthService();

  HubUser mockLogin() {
    return MockData.currentUser;
  }
}
