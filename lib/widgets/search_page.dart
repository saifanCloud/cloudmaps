import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> _recentSearches = [
    {'name': 'Rumah Makan Padang', 'address': 'Jl. Sudirman No. 12'},
    {'name': 'Stasiun Jakarta', 'address': 'Jl. Tanah Abang I No. 1'},
    {'name': 'Monas', 'address': 'Jl. Medan Merdeka Utara'},
  ];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        FocusScope.of(context).requestFocus(_node);
      }
    });
  }

  final FocusNode _node = FocusNode();

  @override
  void dispose() {
    _searchController.dispose();
    _node.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF4285F4)),
          onPressed: () => Navigator.pop(context),
        ),
        title: TextField(
          controller: _searchController,
          focusNode: _node,
          decoration: InputDecoration(
            hintText: 'Cari tempat atau alamat...',
            hintStyle: TextStyle(color: Colors.grey[500]),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
          style: const TextStyle(fontSize: 16),
        ),
      ),
      body: Column(
        children: [
          // Quick Access Cards
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                _QuickAccessCard(
                  icon: Icons.directions_car,
                  label: 'Navigasi',
                  color: const Color(0xFF4285F4),
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(width: 12),
                _QuickAccessCard(
                  icon: Icons.restaurant,
                  label: 'Makanan',
                  color: const Color(0xFFEA4335),
                  onTap: () {},
                ),
                const SizedBox(width: 12),
                _QuickAccessCard(
                  icon: Icons.local_gas_station,
                  label: 'SPBU',
                  color: const Color(0xFFFBBC05),
                  onTap: () {},
                ),
                const SizedBox(width: 12),
                _QuickAccessCard(
                  icon: Icons.local_hospital,
                  label: 'Rumah Sakit',
                  color: const Color(0xFF34A853),
                  onTap: () {},
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // Recent Searches
          if (_recentSearches.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Pencarian Terbaru',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Hapus Semua'),
                  ),
                ],
              ),
            ),
          ..._recentSearches.map((search) => _RecentSearchTile(
                name: search['name'],
                address: search['address'],
                onTap: () {
                  Navigator.pop(context);
                },
              )),
        ],
      ),
    );
  }
}

class _QuickAccessCard extends StatelessWidget {
  const _QuickAccessCard({
    required this.icon,
    required this.label,
    required this.color,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecentSearchTile extends StatelessWidget {
  const _RecentSearchTile({
    required this.name,
    required this.address,
    this.onTap,
  });

  final String name;
  final String address;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundColor: Color(0xFFE8EAED),
        child: Icon(Icons.history, color: Color(0xFF4285F4), size: 20),
      ),
      title: Text(name),
      subtitle: Text(address),
      trailing: IconButton(
        icon: const Icon(Icons.north_east, color: Color(0xFF4285F4)),
        onPressed: onTap,
      ),
      onTap: onTap,
    );
  }
}