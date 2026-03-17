import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; 
import 'logic.dart';
import 'data.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url.startsWith('http') ? url : base + url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Не вдалося відкрити $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Refactoring Guru Patterns'),
        centerTitle: true,
        elevation: 4,
      ),
      body: FutureBuilder<List<Map<String, String>>>(
        future: AppParser.getPatterns(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Помилка: ${snapshot.error}'));
          } else {
            var patterns = snapshot.data!;
            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: patterns.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, i) => Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: patterns[i]['img']!.isNotEmpty 
                    ? Image.network(patterns[i]['img']!, width: 40)
                    : const Icon(Icons.extension),
                  title: Text(patterns[i]['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(patterns[i]['link']!, maxLines: 1),
                  trailing: const Icon(Icons.open_in_new, size: 18),
                  onTap: () => _openLink(patterns[i]['link']!), 
                ),
              ),
            );
          }
        },
      ),
    );
  }
}