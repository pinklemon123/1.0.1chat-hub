import '../data/mock_data.dart';

class TaxonomyService {
  const TaxonomyService();

  List<String> get categoryTabs => MockData.categoryTabs;

  List<String> get feedTabs => MockData.feedTabs;

  Map<String, List<String>> get boards => MockData.boards;

  List<String> get skillPool => MockData.skillPool;

  List<String> boardsFor(String category) {
    if (category == '全部') {
      return const <String>[];
    }
    return ['全部', ...MockData.boards[category]!];
  }
}
