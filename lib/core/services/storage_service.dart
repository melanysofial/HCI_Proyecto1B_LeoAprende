import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';

class StorageService {
  static const String progressBox = 'progress_box';

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(dir.path);
    await Hive.openBox(progressBox);
  }

  static Box getProgressBox() => Hive.box(progressBox);
}

