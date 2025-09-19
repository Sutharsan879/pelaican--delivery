import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'constant.dart';

class ThemeController extends GetxController implements GetxService {
  final GetStorage getStorage;
  ThemeController({required this.getStorage}) {
    _loadCurrentTheme();
  }

  bool _darkTheme = false;
  bool get darkTheme => _darkTheme;

  void toggleTheme() {
    _darkTheme = !_darkTheme;
    getStorage.write(AppConstants.THEME, _darkTheme);
    update();
  }

  void _loadCurrentTheme() async {
    _darkTheme = getStorage.read(AppConstants.THEME) ?? false;
    update();
  }
}
