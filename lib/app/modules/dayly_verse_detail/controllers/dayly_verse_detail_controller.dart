import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:soul_verse_app/app/data/dayly_verse_model.dart';

class DaylyVerseDetailController extends GetxController {
  // Récupération des données depuis les arguments de navigation
  late final DaylyVerseModel verseData;
  late final String? imageUrl;
  late final String? todayDate;

  final RxBool isFavorite = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Récupérer les données passées en arguments
    final arguments = Get.arguments as Map<String, dynamic>?;
    if (arguments != null) {
      verseData = arguments['verseData'] as DaylyVerseModel;
      imageUrl = arguments['imageUrl'] as String?;
      todayDate = arguments['todayDate'] as String?;
    }

    // TODO: Vérifier si le verset est déjà en favoris
    _checkIfFavorite();
  }

  // Vérifier si le verset est en favoris
  void _checkIfFavorite() {
    // TODO: Implémenter la vérification avec SharedPreferences ou DB
    isFavorite.value = false;
  }

  // Basculer le statut favori
  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;

    if (isFavorite.value) {
      // TODO: Sauvegarder en favoris
      Get.snackbar(
        '💙 Ajouté aux favoris',
        'Ce verset a été ajouté à vos favoris',
        duration: const Duration(seconds: 2),
      );
    } else {
      // TODO: Retirer des favoris
      Get.snackbar(
        '🗑️ Retiré des favoris',
        'Ce verset a été retiré de vos favoris',
        duration: const Duration(seconds: 2),
      );
    }
  }

  // Partager le verset
  void shareVerse() {
    final text =
        '''
📖 Verset du Jour

${verseData.verse?.text ?? verseData.aiReflection}

${verseData.reference}

Réflexion IA:
"${verseData.aiReflection}"

Partagé depuis SoulVerse ✨
''';
    Share.share(text);
  }

  // Lire le verset complet (navigation vers page de lecture)
  void readFullVerse() {
    // TODO: Naviguer vers la page de lecture complète du verset
    Get.snackbar(
      '📖 Lecture complète',
      'Navigation vers la page de lecture...',
      duration: const Duration(seconds: 2),
    );
    // Get.toNamed(Routes.VERSE_READER, arguments: verseData);
  }
}
