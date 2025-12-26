import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/secrets.dart';

class GeminiService {
  static const _endpoint =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent";

  static Future<Map<String, String>> detectAndTranslate({
    required String base64Image,
    required String targetLang,
  }) async {
    final url = Uri.parse("$_endpoint?key=${Secrets.geminiApiKey}");

    final body = {
      "contents": [
        {
          "role": "user",
          "parts": [
            {
              "inline_data": {
                "mime_type": "image/jpeg",
                "data": base64Image
              }
            },
            {
              "text": """
Identify the main object in the image and translate it to $targetLang.

Respond with ONLY valid JSON.
Format:
{"english":"apple","translated":"quả táo"}
"""
            }
          ]
        }
      ]
    };

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (res.statusCode != 200) {
      final decoded = jsonDecode(res.body);
      throw Exception(decoded["error"]?["message"] ?? "Gemini error");
    }

    final rawText =
        jsonDecode(res.body)["candidates"][0]["content"]["parts"][0]["text"];

    final jsonString = _extractJson(rawText);
    final parsed = jsonDecode(jsonString);

    return {
      "english": parsed["english"].toString().trim(),
      "translated": parsed["translated"].toString().trim(),
    };
  }

  static String _extractJson(String text) {
    final start = text.indexOf('{');
    final end = text.lastIndexOf('}');
    if (start == -1 || end == -1 || end <= start) {
      throw Exception("Invalid JSON from Gemini");
    }
    return text.substring(start, end + 1);
  }
}
