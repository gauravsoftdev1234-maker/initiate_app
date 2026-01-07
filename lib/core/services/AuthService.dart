// lib/core/services/auth_service.dart
import 'dart:convert';
import 'package:dio/dio.dart';

import 'app_api_service.dart';

class AuthService {
  final ApiService _apiService = ApiService();

  Future<Map<String, dynamic>> sendOtp(String mobileNo) async {
    try {
      final response = await _apiService.post(
        '/api/auth/sendotp',
        {
          'mobileNo': mobileNo,
        },
      );
      final data = response.data;
      print("data ${data}");
      if (response.statusCode == 200) {

        if (data['isSuccess'] == 1) {
          return {
            'success': true,
            'message': data['message'],
            'otp': data['data']['otp'], // For demo/testing only
          };
        } else {
          return {
            'success': false,
            'message': data['message'] ?? 'Failed to send OTP',
          };
        }
      }
      return {
        'success': false,
        'message': 'Server error: ${response.statusCode}',
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  Future<Map<String, dynamic>> verifyOtp(String mobileNo, String otp) async {
    try {
      final response = await _apiService.post(
        '/api/auth/verifyotp',
        {
          'mobileNo': mobileNo,
          'otp': otp,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['isSuccess'] == 1) {
          return {
            'success': true,
            'message': data['message'],
            'token': data['data']['token'],
            'isProfileCompleted': data['data']['isProfileCompleted'] == 1,
          };
        } else {
          return {
            'success': false,
            'message': data['message'] ?? 'OTP verification failed',
          };
        }
      }
      return {
        'success': false,
        'message': 'Server error: ${response.statusCode}',
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }
}