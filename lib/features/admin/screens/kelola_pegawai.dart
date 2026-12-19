import 'package:flutter/material.dart';

class LaundryStaffItem {
  final String id;
  final String name;
  final String role; // 'Admin' atau 'Pegawai'
  final String phone;
  final String email;
  final bool isActive;

  const LaundryStaffItem({
    required this.id,
    required this.name,
    required this.role,
    required this.phone,
    required this.email,
    required this.isActive,
  });

  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) {
      return parts.first
          .substring(0, parts.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  LaundryStaffItem copyWith({
    String? id,
    String? name,
    String? role,
    String? phone,
    String? email,
    bool? isActive,
  }) {
    return LaundryStaffItem(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      isActive: isActive ?? this.isActive,
    );
  }
}

class AdminStaffManagementScreen extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int>? onSelectNav;

  const AdminStaffManagementScreen({
    super.key,
    this.selectedIndex = 3,
    this.onSelectNav,
  });

  @override
  State<AdminStaffManagementScreen> createState() =>
      _AdminStaffManagementScreenState();
}

class _AdminStaffManagementScreenState
    extends State<AdminStaffManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<LaundryStaffItem> _staffList = [
    const LaundryStaffItem(
      id: 'stf-1',
      name: 'Sari Wulandari',
      role: 'Admin',
      phone: '0812-1111-2222',
      email: 'sari.admin@kilauwash.id',
      isActive: true,
    ),
    const LaundryStaffItem(
      id: 'stf-2',
      name: 'Dimas Pratama',
      role: 'Pegawai',
      phone: '0813-2222-3333',
      email: 'dimas.pegawai@kilauwash.id',
      isActive: true,
    ),
    const LaundryStaffItem(
      id: 'stf-3',
      name: 'Ayu Lestari',
      role: 'Pegawai',
      phone: '0856-3333-4444',
      email: 'ayu.pegawai@kilauwash.id',
      isActive: true,
    ),
    const LaundryStaffItem(
      id: 'stf-4',
      name: 'Rizky Hidayat',
      role: 'Pegawai',
      phone: '0878-4444-5555',
      email: 'rizky.pegawai@kilauwash.id',
      isActive: false,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<LaundryStaffItem> get _filteredStaff {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _staffList;
    return _staffList.where((item) {
      return item.name.toLowerCase().contains(query) ||
          item.role.toLowerCase().contains(query) ||
          item.phone.toLowerCase().contains(query) ||
          item.email.toLowerCase().contains(query);
    }).toList();
  }

  void _toggleActive(String id, bool value) {
    setState(() {
      final idx = _staffList.indexWhere((item) => item.id == id);
      if (idx != -1) {
        _staffList[idx] = _staffList[idx].copyWith(isActive: value);
      }
    });
  }

  void _openStaffForm({LaundryStaffItem? existing}) {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final phoneController = TextEditingController(text: existing?.phone ?? '');
    final emailController = TextEditingController(text: existing?.email ?? '');
    String selectedRole = existing?.role ?? 'Pegawai';
    bool isActive = existing?.isActive ?? true;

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
                    existing == null ? 'Tambah Pegawai' : 'Ubah Akun Pegawai',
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
                      labelText: 'Nama Lengkap',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: selectedRole,
                    decoration: InputDecoration(
                      labelText: 'Peran',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                      DropdownMenuItem(
                        value: 'Pegawai',
                        child: Text('Pegawai'),
                      ),
                    ],
                    onChanged: (val) {
                      if (val != null) {
                        setModalState(() => selectedRole = val);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Nomor WhatsApp',
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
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
                    title: const Text('Status Akun Aktif'),
                    value: isActive,
                    activeTrackColor: const Color(0xFF9AC5FF),
                    onChanged: (val) => setModalState(() => isActive = val),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        final name = nameController.text.trim();
                        final phone = phoneController.text.trim();
                        final email = emailController.text.trim();

                        if (name.isEmpty || phone.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Nama dan nomor WhatsApp wajib diisi.',
                              ),
                            ),
                          );
                          return;
                        }

                        setState(() {
                          if (existing == null) {
                            _staffList.add(
                              LaundryStaffItem(
                                id: 'stf-${DateTime.now().millisecondsSinceEpoch}',
                                name: name,
                                role: selectedRole,
                                phone: phone,
                                email: email.isEmpty
                                    ? 'pegawai@kilauwash.id'
                                    : email,
                                isActive: isActive,
                              ),
                            );
                          } else {
                            final idx = _staffList.indexWhere(
                              (item) => item.id == existing.id,
                            );
                            if (idx != -1) {
                              _staffList[idx] = existing.copyWith(
                                name: name,
                                role: selectedRole,
                                phone: phone,
                                email: email.isEmpty
                                    ? 'pegawai@kilauwash.id'
                                    : email,
                                isActive: isActive,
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
                        existing == null ? 'Simpan Akun' : 'Perbarui Akun',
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
    final items = _filteredStaff;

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
                              'Daftar Akun Internal',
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
                              'Akun pegawai tidak ditemukan.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF6B7280)),
                            ),
                          )
                        else
                          ...items.map(
                            (staff) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: _StaffCard(
                                item: staff,
                                onTap: () => _openStaffForm(existing: staff),
                                onToggle: (val) => _toggleActive(staff.id, val),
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
            onTap: () => Navigator.pop(context, _staffList.length),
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
                  'Kelola Pegawai',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                Text(
                  '${_staffList.length} akun terdaftar',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => _openStaffForm(),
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
          hintText: 'Cari nama, peran, atau WhatsApp...',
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

class _StaffCard extends StatelessWidget {
  final LaundryStaffItem item;
  final VoidCallback onTap;
  final ValueChanged<bool> onToggle;

  const _StaffCard({
    required this.item,
    required this.onTap,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final isAdmin = item.role == 'Admin';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFDDE3EC)),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: isAdmin
                        ? const Color(0xFFCDE2FF)
                        : const Color(0xFFCFFAF1),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    item.initials,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              item.name,
                              style: const TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: isAdmin
                                  ? const Color(0xFFDBEAFE)
                                  : const Color(0xFFEDE9FE),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              item.role,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: isAdmin
                                    ? const Color(0xFF1E3A8A)
                                    : const Color(0xFF5B21B6),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.phone,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.email,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(height: 1, color: Color(0xFFE5E7EB)),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.isActive ? 'Akun Aktif' : 'Akun Nonaktif',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: item.isActive
                        ? const Color(0xFF065F46)
                        : const Color(0xFF6B7280),
                  ),
                ),
                Switch(
                  value: item.isActive,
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
