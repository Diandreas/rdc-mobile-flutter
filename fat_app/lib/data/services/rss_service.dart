import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/international_news_item.dart';

class RssService {
  static const String _cacheKey = 'international_news_cache';

  static const List<Map<String, String>> _feeds = [
    {
      'url': 'https://www.rfi.fr/fr/rss/centrafrique',
      'source': 'RFI Centrafrique',
    },
    {
      'url': 'https://www.rfi.fr/fr/rss/afrique',
      'source': 'RFI Afrique',
    },
  ];

  Future<List<InternationalNewsItem>> fetchAll() async {
    try {
      final results = <InternationalNewsItem>[];
      for (final feed in _feeds) {
        try {
          final items = await _fetchFeed(feed['url']!, feed['source']!);
          results.addAll(items);
        } catch (_) {
          // Skip failing feeds silently
        }
      }
      results.sort((a, b) => _parseDate(b.pubDate).compareTo(_parseDate(a.pubDate)));
      if (results.isNotEmpty) {
        await _saveToCache(results);
      }
      return results;
    } catch (_) {
      return _loadFromCache();
    }
  }

  Future<void> _saveToCache(List<InternationalNewsItem> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final payload = json.encode({
        'timestamp': DateTime.now().millisecondsSinceEpoch,
        'items': items.map((i) => _itemToJson(i)).toList(),
      });
      await prefs.setString(_cacheKey, payload);
    } catch (_) {}
  }

  List<InternationalNewsItem> _loadFromCache() {
    return [];
  }

  static Future<List<InternationalNewsItem>> loadFromCacheStatic() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cacheKey);
      if (raw == null) return [];
      final payload = json.decode(raw) as Map<String, dynamic>;
      final items = payload['items'] as List<dynamic>;
      return items
          .map((i) => _itemFromJson(i as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Map<String, dynamic> _itemToJson(InternationalNewsItem item) => {
        'title': item.title,
        'description': item.description,
        'link': item.link,
        'pubDate': item.pubDate,
        'imageUrl': item.imageUrl,
        'source': item.source,
        'category': item.category,
      };

  static InternationalNewsItem _itemFromJson(Map<String, dynamic> m) =>
      InternationalNewsItem(
        title: m['title'] as String,
        description: m['description'] as String,
        link: m['link'] as String,
        pubDate: m['pubDate'] as String,
        imageUrl: m['imageUrl'] as String?,
        source: m['source'] as String?,
        category: m['category'] as String?,
      );

  Future<List<InternationalNewsItem>> _fetchFeed(String url, String source) async {
    final response = await http.get(
      Uri.parse(url),
      headers: {'Accept': 'application/rss+xml, application/xml, text/xml'},
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) return [];
    return _parseRss(response.body, source);
  }

  List<InternationalNewsItem> _parseRss(String xml, String source) {
    final items = <InternationalNewsItem>[];
    final itemMatches = RegExp(r'<item>(.*?)</item>', dotAll: true).allMatches(xml);

    for (final match in itemMatches) {
      final item = match.group(1) ?? '';
      final title = _extractTag(item, 'title');
      final link = _extractTag(item, 'link');
      if (title.isEmpty || link.isEmpty) continue;

      items.add(InternationalNewsItem(
        title: _cleanHtml(title),
        description: _cleanHtml(_extractTag(item, 'description')),
        link: link,
        pubDate: _extractTag(item, 'pubDate'),
        imageUrl: _extractImageUrl(item),
        source: source,
        category: _cleanHtml(_extractTag(item, 'category')),
      ));
    }
    return items;
  }

  String _extractTag(String xml, String tag) {
    final patterns = [
      RegExp('<$tag><!\\[CDATA\\[(.*?)\\]\\]></$tag>', dotAll: true),
      RegExp('<$tag>(.*?)</$tag>', dotAll: true),
    ];
    for (final pattern in patterns) {
      final match = pattern.firstMatch(xml);
      if (match != null) return match.group(1)?.trim() ?? '';
    }
    return '';
  }

  String? _extractImageUrl(String item) {
    // Try media:content
    final mediaMatch = RegExp(r'<media:(?:content|thumbnail)[^>]*url="([^"]+)"').firstMatch(item);
    if (mediaMatch != null) return mediaMatch.group(1);

    // Try enclosure
    final enclosureMatch = RegExp(r'<enclosure[^>]*url="([^"]+)"[^>]*type="image').firstMatch(item);
    if (enclosureMatch != null) return enclosureMatch.group(1);

    // Try image tag in description
    final imgMatch = RegExp(r'<img[^>]*src="([^"]+)"').firstMatch(item);
    if (imgMatch != null) return imgMatch.group(1);

    return null;
  }

  String _cleanHtml(String text) {
    return text
        .replaceAll(RegExp(r'<[^>]+>'), '')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&apos;', "'")
        .replaceAll('&#39;', "'")
        .replaceAll('&nbsp;', ' ')
        .trim();
  }

  DateTime _parseDate(String date) {
    try {
      return DateTime.parse(date);
    } catch (_) {
      try {
        // RFC 822 format: "Mon, 02 Jan 2006 15:04:05 -0700"
        final months = {
          'Jan': '01', 'Feb': '02', 'Mar': '03', 'Apr': '04',
          'May': '05', 'Jun': '06', 'Jul': '07', 'Aug': '08',
          'Sep': '09', 'Oct': '10', 'Nov': '11', 'Dec': '12',
        };
        var d = date.replaceAll(RegExp(r'^\w+, '), '');
        for (final entry in months.entries) {
          d = d.replaceAll(entry.key, entry.value);
        }
        return DateTime.parse(d.trim());
      } catch (_) {
        return DateTime.now();
      }
    }
  }
}
