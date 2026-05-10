import '../data/mock_data.dart';
import '../models/hub_models.dart';

class ChatService {
  const ChatService();

  List<ChatMessage> listMessages() {
    return MockData.chatMessages;
  }
}
