import 'dart:developer';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:soul_verse_app/app/data/prayer_model.dart';
import 'package:soul_verse_app/core/constants/storage_constants.dart';
import 'package:soul_verse_app/services/api_service.dart';

enum PrayerState { initial, loading, success, error }

class MorningPrayerController extends GetxController {
  Rx<PrayerState> prayerState = PrayerState.initial.obs;
  Rxn<PrayerModel> prayerData = Rxn<PrayerModel>();
  RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMorningPrayer();
  }

  // Fonction pour rafraîchir la prière
  Future<void> refreshPrayer() async {
    await fetchMorningPrayer();
  }

  // Fonction pour récupérer la prière du matin depuis l'API
  Future<void> fetchMorningPrayer() async {
    prayerState.value = PrayerState.loading;
    errorMessage.value = '';

    try {
      final userUuid =
          GetStorage().read<String>(StorageConstants.userUUID) ??
          '780373cc-dae5-4f10-9416-313b3a3a952b';
      final resp = await ApiService().get('prayers/morning?user_id=$userUuid');

      log('📡 Statut de la réponse API (Morning Prayer): ${resp.statusCode}');

      if (resp.statusCode == 200) {
        final data = resp.data as Map<String, dynamic>;
        log('✅ Prière du matin reçue: ${data['prayer_title']}');

        try {
          prayerData.value = PrayerModel.fromJson(data);
          prayerState.value = PrayerState.success;
          log('✅ Prière du matin chargée avec succès');
        } catch (e) {
          log('❌ Erreur de parsing JSON: $e');
          errorMessage.value = 'Erreur de format des données';
          prayerState.value = PrayerState.error;
        }
      } else {
        log('❌ Erreur API - Statut: ${resp.statusCode}');
        errorMessage.value = 'Erreur de connexion (${resp.statusCode})';
        prayerState.value = PrayerState.error;
      }
    } catch (e, stackTrace) {
      log('❌ Exception lors de la récupération de la prière: $e');
      log('Stack trace: $stackTrace');
      errorMessage.value =
          'Impossible de charger la prière. Vérifiez votre connexion.';
      prayerState.value = PrayerState.error;
    }
  }
}
