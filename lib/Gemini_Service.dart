import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {

  static const String apiKey =
      "AIzaSyCmSWWeQxqY2v2BFHsDt9asDpAOSXTcrlw";

  static Future<String> getWeatherAdvice(
      String condition,
      double temp,
      String city,
      ) async {

    try {

      final model = GenerativeModel(
        model: 'gemini-2.0-flash',
        apiKey: apiKey,
      );

      final prompt = """
You are a weather assistant.

City: $city
Weather: $condition
Temperature: $temp°C

Give short weather advice in 2 lines.
""";

      final response = await model.generateContent(
        [Content.text(prompt)],
      );

      return response.text ??
          "No advice available.";

    } catch (e) {

      return "Gemini Error: $e";

    }
  }
}