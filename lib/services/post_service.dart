import '../data/mock_data.dart';
import '../models/hub_models.dart';

class PostService {
  const PostService();

  List<Post> listPosts({
    String category = '全部',
    String board = '全部',
    String feed = '最新',
    String query = '',
  }) {
    return MockData.posts.where((post) {
      final categoryMatch = category == '全部' || post.category == category;
      final boardMatch = board == '全部' || post.board == board;
      final feedMatch =
          feed == '最新' ||
          feed == '热门' && post.heat >= 90 ||
          feed == '组队' && post.tags.contains('组队') ||
          feed == '赛事' && post.tags.contains('赛事');
      final queryMatch =
          query.isEmpty ||
          post.title.contains(query) ||
          post.summary.contains(query) ||
          post.tags.any((tag) => tag.contains(query));

      return categoryMatch && boardMatch && feedMatch && queryMatch;
    }).toList();
  }

  List<Post> postsByAuthor(String userId) {
    return MockData.posts.where((post) => post.authorId == userId).toList();
  }

  List<Spotlight> spotlightItems() {
    return MockData.spotlightItems;
  }
}
