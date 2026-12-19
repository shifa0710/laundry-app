import 'package:flutter/material.dart';
import 'package:laundry_app/features/admin/screens/kelola_layanan.dart';
import 'package:laundry_app/features/admin/screens/kelola_member.dart';
import 'package:laundry_app/features/admin/screens/kelola_pegawai.dart';
import 'package:laundry_app/features/admin/screens/laporan.dart';

class AdminManageMenuScreen extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int>? onSelectNav;
  final int activeServicesCount;
  final int registeredCustomersCount;
  final int staffAccountsCount;

  const AdminManageMenuScreen({
    super.key,
    this.selectedIndex = 3,
    this.onSelectNav,
    this.activeServicesCount = 5,
    this.registeredCustomersCount = 5,
    this.staffAccountsCount = 4,
  });

  @override
  State<AdminManageMenuScreen> createState() => _AdminManageMenuScreenState();
}

class _AdminManageMenuScreenState extends State<AdminManageMenuScreen> {
  late int _activeServicesCount;
  late int _registeredCustomersCount;
  late int _staffAccountsCount;

  @override
  void initState() {
    super.initState();
    _activeServicesCount = widget.activeServicesCount;
    _registeredCustomersCount = widget.registeredCustomersCount;
    _staffAccountsCount = widget.staffAccountsCount;
  }

  void _handleNavTap(int index) {
    if (index == widget.selectedIndex) return;

    if (widget.onSelectNav != null) {
      widget.onSelectNav!(index);
      return;
    }

    if (index == 0) {
      Navigator.maybePop(context);
      return;
    }

    if (index == 4) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const AdminReportScreen()),
      );
    }
  }

  Future<void> _openServicesScreen() async {
    final updatedCount = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (_) => AdminServiceManagementScreen(
          selectedIndex: widget.selectedIndex,
          onSelectNav: widget.onSelectNav,
        ),
      ),
    );
    if (!mounted || updatedCount == null) return;
    setState(() => _activeServicesCount = updatedCount);
  }

  Future<void> _openCustomersScreen() async {
    final updatedCount = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (_) => AdminCustomerManagementScreen(
          selectedIndex: widget.selectedIndex,
          onSelectNav: widget.onSelectNav,
        ),
      ),
    );
    if (!mounted || updatedCount == null) return;
    setState(() => _registeredCustomersCount = updatedCount);
  }

  Future<void> _openStaffScreen() async {
    final updatedCount = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (_) => AdminStaffManagementScreen(
          selectedIndex: widget.selectedIndex,
          onSelectNav: widget.onSelectNav,
        ),
      ),
    );
    if (!mounted || updatedCount == null) return;
    setState(() => _staffAccountsCount = updatedCount);
  }

  @override
  Widget build(BuildContext context) {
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
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                    child: Column(
                      children: [
                        _ManageModuleCard(
                          icon: Icons.local_laundry_service_outlined,
                          iconBgColor: const Color(0xFFCDE2FF),
                          iconColor: const Color(0xFF1F2937),
                          title: 'Kelola Layanan & Harga',
                          subtitle:
                              'Atur jenis layanan, satuan (kg/pcs), harga, dan estimasi selesai.',
                          badges: [
                            _ModuleBadge(
                              label: '$_activeServicesCount layanan aktif',
                              bgColor: const Color(0xFFF1F5F9),
                              textColor: const Color(0xFF1F2937),
                            ),
                          ],
                          onTap: _openServicesScreen,
                        ),
                        const SizedBox(height: 16),
                        _ManageModuleCard(
                          icon: Icons.groups_outlined,
                          iconBgColor: const Color(0xFFEDE9FE),
                          iconColor: const Color(0xFF374151),
                          title: 'Kelola Member / Pelanggan',
                          subtitle:
                              'Kelola data pelanggan, nomor WhatsApp, email, dan alamat.',
                          badges: [
                            _ModuleBadge(
                              label:
                                  '$_registeredCustomersCount pelanggan terdaftar',
                              bgColor: const Color(0xFFF1F5F9),
                              textColor: const Color(0xFF1F2937),
                            ),
                          ],
                          onTap: _openCustomersScreen,
                        ),
                        const SizedBox(height: 16),
                        _ManageModuleCard(
                          icon: Icons.manage_accounts_outlined,
                          iconBgColor: const Color(0xFFCFFAF1),
                          iconColor: const Color(0xFF1F2937),
                          title: 'Kelola Pegawai',
                          subtitle:
                              'Atur akun pengguna internal, peran Admin/Pegawai, dan status aktif.',
                          badges: [
                            const _ModuleBadge(
                              label: 'Khusus Admin',
                              bgColor: Color(0xFFCDE2FF),
                              textColor: Color(0xFF1E3A8A),
                            ),
                            _ModuleBadge(
                              label: '$_staffAccountsCount akun',
                              bgColor: const Color(0xFFF1F5F9),
                              textColor: const Color(0xFF1F2937),
                            ),
                          ],
                          onTap: _openStaffScreen,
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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Menu Pengelolaan',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 2),
          Text(
            'Data Master • Pilih modul yang ingin dikelola',
            style: TextStyle(fontSize: 13, color: Color(0xFF374151)),
          ),
        ],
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

class _ModuleBadge {
  final String label;
  final Color bgColor;
  final Color textColor;

  const _ModuleBadge({
    required this.label,
    required this.bgColor,
    required this.textColor,
  });
}

class _ManageModuleCard extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;
  final String title;
  final String subtitle;
  final List<_ModuleBadge> badges;
  final VoidCallback onTap;

  const _ManageModuleCard({
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.badges,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFDDE3EC)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.38,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: badges
                        .map(
                          (badge) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: badge.bgColor,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              badge.label,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: badge.textColor,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFF374151),
              size: 24,
            ),
          ],
        ),
      ),
    );
  }
}
