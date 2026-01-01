import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:talker_flutter/talker_flutter.dart';


class ApiService {
  final Dio _dio = Dio();

  // URLs de base de l'API
  static  final String _baseUrl = kReleaseMode
      ? dotenv.env['API_URL'] ?? ''
      : dotenv.env['API_URL_DEV'] ?? '';
  // static const String _baseFileUrl = String.fromEnvironment('BASE_FILE_URL');
  // static const String _baseFaceUrl2 = String.fromEnvironment('BASE_FACE_URL_2');
  // static const String _wsUrl = String.fromEnvironment('WS_URL');

  // Getters pour accéder aux URLs publiquement
  static String get baseUrl => _baseUrl;
  // static String get baseFileUrl => _baseFileUrl;
  // static String get baseFaceUrl2 => _baseFaceUrl2;
  // static String get wsUrl => _wsUrl;

  // Singleton pattern
  static final ApiService _instance = ApiService._internal();

  factory ApiService() => _instance;

  ApiService._internal() {
    _dio.options = BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 15),
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    );

    // Configuration pour les versions anciennes d'Android (ex: Android 7)
    // Fix pour: https://github.com/cfug/dio/issues/158
    if (Platform.isAndroid) {
      (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final client = HttpClient()
        ..badCertificateCallback =
            (X509Certificate cert, String host, int port) {
              // Liste de vos domaines de confiance (extraits des URLs de base)
              final trustedHosts = [
                if (_baseUrl.isNotEmpty) Uri.parse(_baseUrl).host,
                // if (_baseFileUrl.isNotEmpty) Uri.parse(_baseFileUrl).host,
                // if (_baseFaceUrl2.isNotEmpty) Uri.parse(_baseFaceUrl2).host,
                // if (_wsUrl.isNotEmpty) Uri.parse(_wsUrl).host,
              ].where((h) => h.isNotEmpty).toSet().toList();

              // Accepter le certificat uniquement si le host est dans la liste
              return trustedHosts.any(
                (trustedHost) =>
                    host == trustedHost || host.endsWith('.$trustedHost'),
              );
            };
        return client;
      };
    }

    // Ajout de l'intercepteur pour gérer le token d'authentification
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Récupérer le token depuis AuthService
          final token = '';

          // Si un token existe, l'ajouter aux headers
          if (token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          return handler.next(options);
        },
        onError: (DioException error, handler) async {
          // Capture automatique des erreurs dans Sentry
          await Sentry.captureException(error, stackTrace: StackTrace.current);

          // Gestion des erreurs, notamment les erreurs 401 (non autorisé)
          if (error.response?.statusCode == 401) {
            talker.log('Token expiré ou invalide');
            // Vous pourriez implémenter ici une logique pour rafraîchir le token
          }
          return handler.next(error);
        },
      ),
    );

    // Reste du code de l'initialisation...
    if (kDebugMode) {
      _dio.interceptors.add(
        TalkerDioLogger(
          talker: talker,
          settings: const TalkerDioLoggerSettings(printRequestHeaders: true),
        ),
      );
    }
  }

  // Méthode GET
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException catch (e) {
      talker.log('GET Error: ${e.message}');
      rethrow;
    }
  }

  // Méthode POST
  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  // Méthode PUT
  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  // Méthode PATCH
  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  // Méthode DELETE
  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
      return response;
    } on DioException catch (e) {
      talker.log('DELETE Error: ${e.message}');
      rethrow;
    }
  }

  // Méthode pour upload de fichier simple
  Future<Response<T>> uploadFile<T>(
    String path,
    File file, {
    String fieldName = 'file',
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onSendProgress,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final formData = FormData.fromMap({
        fieldName: await MultipartFile.fromFile(
          file.path,
          filename: file.path.split('/').last,
        ),
        if (data != null) ...data,
      });

      final response = await _dio.post<T>(
        path,
        data: formData,
        queryParameters: queryParameters,
        onSendProgress: onSendProgress,
        options: options,
        cancelToken: cancelToken,
      );

      return response;
    } on DioException catch (e) {
      talker.log('Upload Error: ${e.message}');
      rethrow;
    }
  }

  // Méthode pour upload de fichier avec reconnaissance (pour l'endpoint face recognition)

  // Méthode pour upload de multiples fichiers
  Future<Response<T>> uploadMultipleFiles<T>(
    String path,
    Map<String, File> files, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onSendProgress,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final formDataMap = <String, dynamic>{};

      // Ajout des fichiers
      for (var entry in files.entries) {
        formDataMap[entry.key] = await MultipartFile.fromFile(
          entry.value.path,
          filename: entry.value.path.split('/').last,
        );
      }

      // Ajout des données additionnelles
      if (data != null) {
        formDataMap.addAll(data);
      }

      final formData = FormData.fromMap(formDataMap);

      final response = await _dio.post<T>(
        path,
        data: formData,
        queryParameters: queryParameters,
        onSendProgress: onSendProgress,
        options: options,
        cancelToken: cancelToken,
      );

      return response;
    } on DioException catch (e) {
      talker.log('Multiple Upload Error: ${e.message}');
      rethrow;
    }
  }
}

final talker = TalkerFlutter.init(
  settings: TalkerSettings(
    // maxHistoryItems: null,
    // useConsoleLogs: !kReleaseMode,
    enabled: !kReleaseMode,
  ),
  logger: TalkerLogger(
    output: log,
    settings: TalkerLoggerSettings(enableColors: !Platform.isIOS),
  ),
);
