import 'package:flutter/material.dart';

class QuickActionsWidget extends StatelessWidget {
  const QuickActionsWidget({
    super.key,
    this.onNavigate,
    this.onShareLocation,
    this.onMyLocation,
    this.onLayers,
  });

  final VoidCallback? onNavigate;
  final VoidCallback? onShareLocation;
  final VoidCallback? onMyLocation;
  final VoidCallback? onLayers;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100,
      left: 16,
      right: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _QuickActionItem(icon: Icons.navigation_outlined, label: 'Arah', onTap: onNavigate),
_QuickActionItem(icon: Icons.share_location, label: 'Bagi Lokasi', onTap: onShareLocation),            _QuickActionItem(icon: Icons.my_location_outlined, label: 'Lokasi', onTap: onMyLocation),
            _QuickActionItem(icon: Icons.layers_outlined, label: 'Lapisan', onTap: onLayers),
          ],
        ),
      ),
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  const _QuickActionItem({required this.icon, required this.label, this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 2)), // ✅ Diperbaiki
              ],
            ),
            child: Icon(icon, color: const Color(0xFF4285F4), size: 28),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.black87)),
        ],
      ),
    );
  }
}