import 'package:http/http.dart' as http;

class ApiService {
  static const baseUrl = "http://10.0.2.2:5000";

  static Future<String> ping() async {
    final res = await http.get(Uri.parse("${baseUrl}"));
    return res.body;
  }
}
