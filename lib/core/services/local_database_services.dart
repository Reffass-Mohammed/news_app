import 'package:hive_flutter/adapters.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/models/news_api_response.dart';

class LocalDatabaseServices {
  static Future<void> initHive() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(SourceAdapter());
    }
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ArticleAdapter());
    }
    if (!Hive.isBoxOpen(AppConstants.localDatabaseBox)) {
      await Hive.openBox(AppConstants.localDatabaseBox);
    }
  }

  Future<void> saveData<T>(String key, T value) async {
    final box = Hive.box(AppConstants.localDatabaseBox);
    await box.put(key, value);
  }

  T getData<T>(String key) {
    final box = Hive.box(AppConstants.localDatabaseBox);
    return box.get(key);
  }

  Future<void> deleteData(String key) async {
    final box = Hive.box(AppConstants.localDatabaseBox);
    await box.delete(key);
  }
}
