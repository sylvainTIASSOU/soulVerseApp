import 'package:get_storage/get_storage.dart';
import 'package:soul_verse_app/core/constants/storage_constants.dart';

class Utilitaires {
  static String capitalize(String s) => s[0].toUpperCase() + s.substring(1);

  static bool isVisitedOnboarding() {
    final isVisited = GetStorage().read<bool>(
      StorageConstants.onboardingCompleted,
    );
    return isVisited ?? false;
  }
}
