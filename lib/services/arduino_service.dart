import 'dart:convert';
import 'package:http/http.dart' as http;
import 'quiz_state.dart';

class ArduinoService {
  static String baseUrl = "http://192.168.1.100";

  // 📡 ENVOI FINAL QUIZ → ESP8266
  static Future<bool> sendQuizResult() async {
    final url = Uri.parse("$baseUrl/quiz");

    final data = {
      "personality": QuizState.personality,
      "mood": QuizState.mood,
      "memory": QuizState.souvenir,
      "event": QuizState.event,
    };

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      return response.statusCode == 200;
    } catch (e) {
      print("Erreur ESP: $e");
      return false;
    }
  }
}