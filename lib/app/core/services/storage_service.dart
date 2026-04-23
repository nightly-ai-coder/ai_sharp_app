import 'package:get/get.dart';

class StorageService extends GetxService {
  final _storage = <String, dynamic>{};

  Future<StorageService> init() async {
    return this;
  }

  void set(String key, dynamic value) {
    _storage[key] = value;
  }

  T? get<T>(String key) {
    return _storage[key] as T?;
  }

  void remove(String key) {
    _storage.remove(key);
  }

  void clear() {
    _storage.clear();
  }

  List<String> get recentTools => get<List<String>>('recent_tools') ?? [];
  void addRecentTool(String toolId) {
    final list = recentTools;
    list.remove(toolId);
    list.insert(0, toolId);
    if (list.length > 10) list.removeLast();
    set('recent_tools', list);
  }

  List<String> get favoriteTools => get<List<String>>('favorite_tools') ?? [];
  void toggleFavorite(String toolId) {
    final list = favoriteTools;
    if (list.contains(toolId)) {
      list.remove(toolId);
    } else {
      list.add(toolId);
    }
    set('favorite_tools', list);
  }

  bool isFavorite(String toolId) => favoriteTools.contains(toolId);
}
