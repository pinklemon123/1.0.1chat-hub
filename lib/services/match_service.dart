import '../data/mock_data.dart';
import '../models/hub_models.dart';

class MatchService {
  const MatchService();

  List<MatchCandidate> listCandidates() {
    return MockData.candidates;
  }
}
