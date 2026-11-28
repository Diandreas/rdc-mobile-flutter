import 'dart:async';
import 'package:flutter/foundation.dart';
import '../repositories/content_repository.dart';

class TickerConfig {
  final bool enabled;
  final String text;
  final double speed; // pixels per second
  final String backgroundColor;
  final String textColor;

  const TickerConfig({
    required this.enabled,
    required this.text,
    this.speed = 60,
    this.backgroundColor = '#003f7f',
    this.textColor = '#ffffff',
  });

  static TickerConfig fromMap(Map<String, dynamic> map) {
    return TickerConfig(
      enabled: map['enabled'] as bool? ?? true,
      text: map['text'] as String? ?? '',
      speed: (map['speed'] as num?)?.toDouble() ?? 60,
      backgroundColor: map['background_color'] as String? ?? '#003f7f',
      textColor: map['text_color'] as String? ?? '#ffffff',
    );
  }

  static const TickerConfig empty = TickerConfig(enabled: false, text: '');
}

class TickerService extends ChangeNotifier {
  final ContentRepository _repository;
  Timer? _refreshTimer;

  TickerConfig _config = TickerConfig.empty;
  TickerConfig get config => _config;

  TickerService(this._repository) {
    _load();
    // Refresh every 5 minutes
    _refreshTimer = Timer.periodic(const Duration(minutes: 5), (_) => _load());
  }

  Future<void> _load() async {
    try {
      final result = await _repository.getHomeData();
      result.fold(
        (failure) => _applyDefault(),
        (homeData) {
          final tickerMap = homeData.appConfig?.ticker;
          if (tickerMap != null) {
            _config = TickerConfig.fromMap(tickerMap);
          } else {
            _applyDefault();
          }
          notifyListeners();
        },
      );
    } catch (_) {
      _applyDefault();
    }
  }

  void _applyDefault() {
    _config = const TickerConfig(
      enabled: true,
      text: 'Bienvenue sur l\'application officielle du Président Faustin Archange Touadéra'
          '  •  République Centrafricaine',
    );
    notifyListeners();
  }

  Future<void> refresh() => _load();

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }
}
