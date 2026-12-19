import 'package:flutter/material.dart';

class LaundryServiceItem {
  final String id;
  final String name;
  final String unit;
  final int price;
  final int estimatedDays;
  final bool isAvailable;

  const LaundryServiceItem({
    required this.id,
    required this.name,
    required this.unit,
    required this.price,
    required this.estimatedDays,
    required this.isAvailable,
  });

  LaundryServiceItem copyWith({
    String? id,
    String? name,
    String? unit,
    int? price,
    int? estimatedDays,
    bool? isAvailable,
  }) {
    return LaundryServiceItem(
      id: id ?? this.id,
      name: name ?? this.name,
      unit: unit ?? this.unit,
      price: price ?? this.price,
      estimatedDays: estimatedDays ?? this.estimatedDays,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }
}

class AdminServiceManagementScreen extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int>? onSelectNav;

  const AdminServiceManagementScreen({
    super.key,
    this.selectedIndex = 3,
    this.onSelectNav,
  });

  @override
  State<AdminServiceManagementScreen> createState() =>
      _AdminServiceManagementScreenState();
}

class _AdminServiceManagementScreenState
    extends State<AdminServiceManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<LaundryServiceItem> _services = [
    const LaundryServiceItem(
      id: 'srv-1',
      name: 'Cuci Komplit Reguler',
      unit: 'kg',
      price: 8000,
      estimatedDays: 2,
      isAvailable: true,
    ),
    const LaundryServiceItem(
      id: 'srv-2',
      name: 'Cuci Express 6 Jam',
      unit: 'kg',
      price: 15000,
      estimatedDays: 1,
      isAvailable: true,
    ),
    const LaundryServiceItem(
      id: 'srv-3',
      name: 'Setrika Saja',
      unit: 'kg',
      price: 5000,
      estimatedDays: 1,
      isAvailable: true,
    ),
    const LaundryServiceItem(
      id: 'srv-4',
      name: 'Cuci Bedcover Besar',
      unit: 'pcs',
      price: 35000,
      estimatedDays: 3,
      isAvailable: true,
    ),
    const LaundryServiceItem(
      id: 'srv-5',
      name: 'Cuci Jas & Kebaya',
      unit: 'pcs',
      price: 25000,
      estimatedDays: 2,
      isAvailable: false,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LaundryServiceItem> get _filteredServices {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _services;
    return _services.where((item) {
      return item.name.toLowerCase().contains(query) ||
          item.unit.toLowerCase().contains(query);
    }).toList();
  }

  String _formatRupiah(int amount) {
    final digits = amount.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(digits[i]);
    }
    return 'Rp ${buffer.toString()}';
  }

  void _toggleAvailability(String id, bool value) {
    setState(() {
      final index = _services.indexWhere((item) => item.id == id);
      if (index != -1) {
        _services[index] = _services[index].copyWith(isAvailable: value);
      }
    });
  }

  void _openServiceForm({LaundryServiceItem? existing}) {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final priceController = TextEditingController(
      text: existing != null ? existing.price.toString() : '',
    );
    final daysController = TextEditingController(
      text: existing != null ? existing.estimatedDays.toString() : '2',
    );
    String selectedUnit = existing?.unit ?? 'kg';
    bool isAvailable = existing?.isAvailable ?? true;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                18,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    existing == null ? 'Tambah Layanan' : 'Ubah Layanan',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Nama Layanan',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: priceController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Harga (Rp)',
                            filled: true,
                            fillColor: const Color(0xFFF8FAFC),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          initialValue: selectedUnit,
                          decoration: InputDecoration(
                            labelText: 'Satuan',
                            filled: true,
                            fillColor: const Color(0xFFF8FAFC),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'kg', child: Text('kg')),
                            DropdownMenuItem(value: 'pcs', child: Text('pcs')),
                          ],
                          onChanged: (val) {
                            if (val != null) {
                              setModalState(() => selectedUnit = val);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: daysController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Estimasi Selesai (hari)',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Status Tersedia'),
                    value: isAvailable,
                    activeTrackColor: const Color(0xFF9AC5FF),
                    onChanged: (val) => setModalState(() => isAvailable = val),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        final name = nameController.text.trim();
                        final price = int.tryParse(priceController.text.trim());
                        final days =
                            int.tryParse(daysController.text.trim()) ?? 1;

                        if (name.isEmpty || price == null || price <= 0) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Isi nama layanan dan harga yang valid.',
                              ),
                            ),
                          );
                          return;
                        }

                        setState(() {
                          if (existing == null) {
                            _services.add(
                              LaundryServiceItem(
                                id: 'srv-${DateTime.now().millisecondsSinceEpoch}',
                                name: name,
                                unit: selectedUnit,
                                price: price,
                                estimatedDays: days < 1 ? 1 : days,
                                isAvailable: isAvailable,
                              ),
                            );
                          } else {
                            final idx = _services.indexWhere(
                              (item) => item.id == existing.id,
                            );
                            if (idx != -1) {
                              _services[idx] = existing.copyWith(
                                name: name,
                                unit: selectedUnit,
                                price: price,
                                estimatedDays: days < 1 ? 1 : days,
                                isAvailable: isAvailable,
                              );
                            }
                          }
                        });
                        Navigator.pop(ctx);
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFCDE2FF),
                        foregroundColor: const Color(0xFF1F2937),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        existing == null
                            ? 'Simpan Layanan'
                            : 'Perbarui Layanan',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _handleNavTap(int index) {
    if (index == widget.selectedIndex) return;

    if (widget.onSelectNav != null) {
      widget.onSelectNav!(index);
      return;
    }

    if (index == 0) {
      Navigator.maybePop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredServices;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSearchBar(),
                        const SizedBox(height: 18),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Daftar Layanan',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                            Text(
                              'Ketuk kartu untuk ubah',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (items.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFDDE3EC),
                              ),
                            ),
                            child: const Text(
                              'Layanan tidak ditemukan.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF6B7280)),
                            ),
                          )
                        else
                          ...items.map(
                            (service) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: _ServiceCard(
                                item: service,
                                formattedPrice: _formatRupiah(service.price),
                                onTap: () =>
                                    _openServiceForm(existing: service),
                                onToggle: (val) =>
                                    _toggleAvailability(service.id, val),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(color: Color(0xFFCDE2FF)),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.maybePop(context),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFF9AC5FF).withValues(alpha: 0.72),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_rounded,
                color: Color(0xFF1F2937),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Kelola Layanan & Harga',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                Text(
                  '${_services.length} layanan',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => _openServiceForm(),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.75),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Color(0xFF1F2937),
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFDDE3EC)),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Cari nama layanan (misal: Cuci Komplit)...',
          hintStyle: const TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF374151),
          ),
          suffixIcon: _searchQuery.isEmpty
              ? null
              : IconButton(
                  icon: const Icon(Icons.close_rounded, size: 20),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = const [
      {'icon': Icons.home_rounded, 'label': 'Beranda'},
      {'icon': Icons.receipt_long_outlined, 'label': 'Transaksi'},
      {'icon': Icons.qr_code_scanner_rounded, 'label': 'Scan'},
      {'icon': Icons.inventory_2_outlined, 'label': 'Kelola'},
      {'icon': Icons.bar_chart_rounded, 'label': 'Laporan'},
    ];

    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
          ),
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = widget.selectedIndex == index;
              return GestureDetector(
                onTap: () => _handleNavTap(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFCDE2FF)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        items[index]['icon'] as IconData,
                        size: 22,
                        color: isSelected
                            ? const Color(0xFF1F2937)
                            : const Color(0xFF4B5563),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      items[index]['label'] as String,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? const Color(0xFF1F2937)
                            : const Color(0xFF4B5563),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final LaundryServiceItem item;
  final String formattedPrice;
  final VoidCallback onTap;
  final ValueChanged<bool> onToggle;

  const _ServiceCard({
    required this.item,
    required this.formattedPrice,
    required this.onTap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFDDE3EC)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDBEAFE),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          item.unit,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E3A8A),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: item.isAvailable
                        ? const Color(0xFFCFFAF1)
                        : const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    item.isAvailable ? 'Tersedia' : 'Nonaktif',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: item.isAvailable
                          ? const Color(0xFF065F46)
                          : const Color(0xFF4B5563),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  '$formattedPrice / ${item.unit}',
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Estimasi ${item.estimatedDays} hari',
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Status Tersedia',
                  style: TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
                ),
                Switch(
                  value: item.isAvailable,
                  onChanged: onToggle,
                  activeThumbColor: Colors.white,
                  activeTrackColor: const Color(0xFF9AC5FF),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
