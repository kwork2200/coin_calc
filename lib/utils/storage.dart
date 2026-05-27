import 'package:get_storage/get_storage.dart';
import '../api_service/api_params.dart';

class GetStorageData {
  final storage = GetStorage();

  static const String userData = ApiParams.category;

  saveStorage(String key, var data) {
    storage.write(key, data);
  }

  getStorage(String key) {
    return storage.read(key);
  }

  removeStorage(String key) {
    storage.remove(key);
  }
}
