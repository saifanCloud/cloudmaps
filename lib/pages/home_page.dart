import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import '../widgets/search_bar_widget.dart';
import '../widgets/quick_actions_widget.dart';
import '../widgets/floating_buttons.dart';
import '../widgets/search_page.dart';
import '../widgets/directions_bottom_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final MapController _mapController = MapController();
  Position? _currentPosition;
  bool _isLoading = true;
  final List<Marker> _markers = [];
  bool _showCompass = true;

  static const LatLng _defaultLocation = LatLng(-6.175392, 106.827153);
  LatLng _cameraPosition = _defaultLocation;
  double _zoomLevel = 14.0;

  @override
  void initState() {
    super.initState();
    _requestPermissions();
    _getMyLocation();
    _addDefaultMarkers();
  }

  Future<void> _requestPermissions() async {
    if (!kIsWeb) {
      await Permission.locationWhenInUse.request();
    }
  }

  Future<void> _getMyLocation() async {
    try {
      final hasPermission = await _checkPermission();
      if (!hasPermission) {
        setState(() => _isLoading = false);
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );

      setState(() {
        _currentPosition = position;
        _cameraPosition = LatLng(position.latitude, position.longitude);
        _isLoading = false;
      });

      _mapController.move(_cameraPosition, _zoomLevel);
    } catch (e) {
      debugPrint('Error getting location: $e');
      setState(() => _isLoading = false);
    }
  }

  Future<bool> _checkPermission() async {
    final status = await Geolocator.checkPermission();
    if (status == LocationPermission.denied ||
        status == LocationPermission.deniedForever) {
      if (status == LocationPermission.deniedForever) _showPermissionDialog();
      return false;
    }
    return true;
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Izin Lokasi Diperlukan'),
        content: const Text('CloudMaps membutuhkan izin lokasi untuk menampilkan posisi Anda di peta.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          TextButton(onPressed: () { Navigator.pop(context); openAppSettings(); }, child: const Text('Buka Pengaturan')),
        ],
      ),
    );
  }

  void _addDefaultMarkers() {
    setState(() {
      _markers.add(
        Marker(
          point: const LatLng(-6.175392, 106.827153),
          width: 40,
          height: 40,
          child: const Icon(Icons.location_on, color: Colors.red, size: 32),
        ),
      );
      _markers.add(
        Marker(
          point: const LatLng(-6.1812, 106.8166),
          width: 40,
          height: 40,
          child: const Icon(Icons.location_on, color: Colors.blue, size: 32),
        ),
      );
    });
  }

  void _goToMyLocation() {
    if (_currentPosition != null) {
      _mapController.move(LatLng(_currentPosition!.latitude, _currentPosition!.longitude), 16.0);
    } else {
      _getMyLocation();
    }
  }

  void _zoomIn() {
    setState(() => _zoomLevel = (_zoomLevel < 20) ? _zoomLevel + 1 : 20);
    _mapController.move(_cameraPosition, _zoomLevel);
  }

  void _zoomOut() {
    setState(() => _zoomLevel = (_zoomLevel > 2) ? _zoomLevel - 1 : 2);
    _mapController.move(_cameraPosition, _zoomLevel);
  }

  void _navigateToSearch() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchPage()));
  }

  void _showDirections() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: const DirectionsBottomSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentPosition != null
                  ? LatLng(_currentPosition!.latitude, _currentPosition!.longitude)
                  : _defaultLocation,
              initialZoom: _zoomLevel,
              onTap: (tapPosition, latLng) {
                setState(() {
                  _markers.add(
                    Marker(
                      point: latLng,
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.place,
                        color: Colors.green[800],
                        size: 32,
                      ),
                    ),
                  );
                });
              },
            ),
            children: [
              // OpenStreetMap Tiles (100% Gratis)
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c'],
                maxZoom: 19,
                minZoom: 3,
              ),
              MarkerLayer(markers: _markers),
            ],
          ),
          if (_isLoading)
            Container(
              color: Colors.white,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80, height: 80,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4285F4),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.map, color: Colors.white, size: 48),
                    ),
                    const SizedBox(height: 24),
                    const Text('CloudMaps', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF4285F4))),
                    const SizedBox(height: 8),
                    const Text('Memuat peta...', style: TextStyle(color: Colors.grey, fontSize: 14)),
                    const SizedBox(height: 24),
                    const SizedBox(width: 40, height: 40, child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4285F4)))),
                  ],
                ),
              ),
            ),
          if (!_isLoading)
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              left: 0, right: 0,
              child: SearchBarWidget(onSearchPressed: _navigateToSearch),
            ),
          if (!_isLoading)
            QuickActionsWidget(
              onNavigate: _showDirections,
              onShareLocation: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('📍 Fitur bagikan lokasi segera hadir!'), duration: Duration(seconds: 2))),
              onMyLocation: _goToMyLocation,
              onLayers: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('🗺️ Fitur lapisan peta segera hadir!'), duration: Duration(seconds: 2))),
            ),
          if (!_isLoading)
            FloatingButtons(
              onMyLocation: _goToMyLocation,
              onZoomIn: _zoomIn,
              onZoomOut: _zoomOut,
            ),
          if (!_isLoading)
            Positioned(
              bottom: 16, right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(6)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.map_outlined, size: 14, color: Color(0xFF4285F4)),
                    SizedBox(width: 4),
                    Text('CloudMaps', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF4285F4))),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}