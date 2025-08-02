import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:5002'; // Change to IP for physical device

  static Future<bool> submitAssignment({
    required String name,
    required String subject,
    required String deadline,
    required String description,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/teacher'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "subject": subject,
        "deadline": deadline,
        "description": description,
      }),
    );
    return response.statusCode == 200;
  }

  static Future<List<Map<String, String>>> fetchAssignments() async {
  final response = await http.get(Uri.parse('$baseUrl/student'));

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    List assignments = data['assignments'];

    return assignments.map<Map<String, String>>((e) => {
      "title": e['title'],           // subject
      "description": e['description'],
      "deadline": e['deadline'],
    }).toList();
  } else {
    throw Exception("Failed to fetch assignments");
  }
}

}
