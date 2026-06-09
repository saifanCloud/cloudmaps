import 'package:flutter/material.dart';

class FloatingButtons extends StatelessWidget {
  const FloatingButtons({
    super.key,
    this.onMyLocation,
    this.onZoomIn,
    this.onZoomOut,
  });

  final VoidCallback? onMyLocation;
  final VoidCallback? onZoomIn;
  final VoidCallback? onZoomOut;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 16,
      bottom: 220,
      child: Column(
        children: [
          // My Location Button
          _FAB(
            icon: Icons.my_location,
            onPressed: onMyLocation,
            isActive: true,
          ),
          const SizedBox(height: 12),
          // Zoom In
          _FAB(
            icon: Icons.add,
            onPressed: onZoomIn,
          ),
          const SizedBox(height: 8),
          // Zoom Out
          _FAB(
            icon: Icons.remove,
            onPressed: onZoomOut,
          ),
        ],
      ),
    );
  }
}

class _FAB extends StatelessWidget {
  const _FAB({
    required this.icon,
    required this.onPressed,
    this.isActive = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFF4285F4)
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(
              icon,
              color: isActive ? Colors.white : Colors.black87,
              size: 24,
            ),
          ),
        ),
      ),
    );
  }
}