import 'dart:developer';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:soul_verse_app/app/data/dayly_verse_model.dart';
import 'package:soul_verse_app/core/constants/storage_constants.dart';
import 'package:soul_verse_app/services/api_service.dart';

enum DaylyVerseState { initial, loading, success, error, notFound }

class OverviewController extends GetxController {
  RxString currentDate = ''.obs;
  Rx<DaylyVerseState> daylyVerseState = DaylyVerseState.initial.obs;
  Rxn<DaylyVerseModel> daylyVerseData = Rxn<DaylyVerseModel>();
  RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    currentDate.value = formatDateInFrench();
    fetchDaylyVerse();
  }

  @override
  void onReady() {
    super.onReady();
    // Recharger le verset quand la page revient au premier plan
    fetchDaylyVerse();
  }

  String formatDateInFrench() {
    final DateTime date = DateTime.now();
    initializeDateFormatting('fr_FR');
    final DateFormat formatter = DateFormat('EEEE, d MMMM', 'fr_FR');
    final String raw = formatter.format(date);
    return '${raw[0].toUpperCase()}${raw.substring(1)}';
  }

  // Fonction pour obtenir l'URL complète de l'image
  String? getFullImageUrl() {
    if (daylyVerseData.value?.verseImage?.imageUrl != null) {
      final baseUrl = ApiService.baseUrl;
      return '$baseUrl${daylyVerseData.value!.verseImage!.imageUrl}';
    }
    return null;
  }

  // Fonction pour rafraîchir le verset
  Future<void> refreshDaylyVerse() async {
    await fetchDaylyVerse();
  }

  // Fonction pour récupérer le verset du jour depuis l'API
  Future<void> fetchDaylyVerse() async {
    daylyVerseState.value = DaylyVerseState.loading;
    errorMessage.value = '';

    try {
      final userUuid =
          GetStorage().read<String>(StorageConstants.userUUID) ??
          '780373cc-dae5-4f10-9416-313b3a3a952b';
      final resp = await ApiService().get('verses/today?user_id=$userUuid');

      log('📡 Statut de la réponse API: ${resp.statusCode}');

      if (resp.statusCode == 200) {
        final data = resp.data as Map<String, dynamic>;
        log('✅ Données reçues: $data');

        try {
          daylyVerseData.value = DaylyVerseModel.fromJson(data);
          daylyVerseState.value = DaylyVerseState.success;
          log('✅ Verset du jour récupéré: ${daylyVerseData.value?.reference}');
        } catch (e) {
          log('❌ Erreur de parsing JSON: $e');
          errorMessage.value = 'Erreur de format des données';
          daylyVerseState.value = DaylyVerseState.error;
        }
      } else if (resp.statusCode == 404) {
        log('⚠️ Verset non trouvé (404)');
        errorMessage.value = resp.data?['detail'] ?? 'Verset non trouvé';
        daylyVerseState.value = DaylyVerseState.notFound;
      } else {
        log('❌ Erreur API - Statut: ${resp.statusCode}');
        errorMessage.value = 'Erreur de connexion (${resp.statusCode})';
        daylyVerseState.value = DaylyVerseState.error;
      }
    } catch (e, stackTrace) {
      log('❌ Exception lors de la récupération du verset: $e');
      log('Stack trace: $stackTrace');
      errorMessage.value =
          'Impossible de charger le verset. Vérifiez votre connexion.';
      daylyVerseState.value = DaylyVerseState.error;
    }
  }
}
