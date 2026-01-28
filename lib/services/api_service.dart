// Service untuk komunikasi dengan equran.id API
// Akan diimplementasi di tutorial berikutnya
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/models.dart';
import 'api_exception.dart';

class ApiService {
  static const String baseUrl = 'https://equran.id/api/v2';
  static const Duration timeout = Duration(seconds: 30);

  Future<ApiResponse<SurahListResponse>> getSurahList() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/surat'))
          .timeout(timeout);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final apiResponse = ApiResponse.fromJson(
          jsonData,
          (data) => SurahListResponse.fromJson(data as List<dynamic>),
        );
        return apiResponse;
      } else if (response.statusCode == 404) {
        return ApiResponse(
          code: 404,
          message: 'Endpoint tidak ditemukan',
          data: null,
        );
      } else if (response.statusCode >= 500) {
        return ApiResponse(
          code: response.statusCode,
          message: 'Server error, silakan coba lagi nanti',
          data: null,
        );
      } else {
        return ApiResponse(
          code: response.statusCode,
          message: 'Failed to load surah list',
          data: null,
        );
      }
    } on SocketException {
      return ApiResponse(
        code: 0,
        message: 'Tidak ada koneksi internet',
        data: null,
      );
    // } on TimeoutException {
    //   return ApiResponse(
    //     code: 0,
    //     message: 'Request timeout, silakan coba lagi',
    //     data: null,
    //   );
    // } on FormatException {
    //   return ApiResponse(
    //     code: 0,
    //     message: 'Format response tidak valid',
    //     data: null,
    //   );
    } catch (e) {
      return ApiResponse(
        code: 500,
        message: 'Error: $e',
        data: null,
      );
    }
  }


  Future<ApiResponse<DetailedSurah>> getSurahDetail(int surahNumber) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/surat/$surahNumber'),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        final apiResponse = ApiResponse.fromJson(
          jsonData,
          (data) => DetailedSurah.fromJson(data as Map<String, dynamic>),
        );
        return apiResponse;
      } else {
        return ApiResponse(
          code: response.statusCode,
          message: 'Failed to load surah detail',
          data: null,
        );
      }
    } catch (e) {
      return ApiResponse(
        code: 500,
        message: 'Error: $e',
        data: null,
      );
    }
  }
}