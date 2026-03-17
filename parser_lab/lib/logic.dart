import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;
import 'data.dart';

class AppParser {
  static Future<List<Map<String, String>>> getPatterns() async {
    try {
      final response = await http.get(Uri.parse(base + path));
      
      if (response.statusCode == 200) {
        var document = parser.parse(response.body);
        List<Map<String, String>> data = [];
        
        var items = document.querySelectorAll('a.pattern-card');

        for (var item in items) {
          var name = item.querySelector('.pattern-name')?.text.trim() ?? "Без назви";
          var link = item.attributes['href'] ?? "";
          var img = item.querySelector('img')?.attributes['src'] ?? "";
          
          data.add({
            'name': name,
            'link': link,
            'img': img.startsWith('http') ? img : base + img
          });
        }
        return data;
      } else {
        throw 'Помилка: ${response.statusCode}';
      }
    } catch (e) {
      throw 'Не вдалося підключитися: $e';
    }
  }
}