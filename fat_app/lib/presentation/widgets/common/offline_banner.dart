import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/services/connectivity_service.dart';

class OfflineBanner extends StatefulWidget {
  final Widget child;

  const OfflineBanner({super.key, required this.child});

  @override
  State<OfflineBanner> createState() => _OfflineBannerState();
}

class _OfflineBannerState extends State<OfflineBanner> {
  bool _showReconnected = false;
  bool? _previousOnline;

  @override
  Widget build(BuildContext context) {
    final isOnline = context.watch<ConnectivityService>().isOnline;

    // Detect transition offline → online
    if (_previousOnline == false && isOnline) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() => _showReconnected = true);
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) setState(() => _showReconnected = false);
          });
        }
      });
    }
    _previousOnline = isOnline;

    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: !isOnline ? 36 : 0,
          child: !isOnline
              ? _banner(
                  color: Colors.orange.shade700,
                  icon: Icons.wifi_off,
                  label: 'Mode hors-ligne – données en cache',
                )
              : const SizedBox.shrink(),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: _showReconnected ? 36 : 0,
          child: _showReconnected
              ? _banner(
                  color: Colors.green.shade600,
                  icon: Icons.wifi,
                  label: 'Connexion rétablie',
                )
              : const SizedBox.shrink(),
        ),
        Expanded(child: widget.child),
      ],
    );
  }

  Widget _banner({required Color color, required IconData icon, required String label}) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: double.infinity,
        color: color,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 15),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
