import 'package:flutter/material.dart';
import 'package:laundry_app/features/admin/screens/kelola_menu.dart';
import 'package:laundry_app/features/admin/screens/laporan.dart';
import 'package:laundry_app/features/admin/screens/pembayaran.dart';
import 'package:laundry_app/features/admin/screens/scan.dart';
import 'package:laundry_app/features/admin/screens/transaksi_form.dart';

class AdminTransactionMenuScreen extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onSelectNav;
  final VoidCallback? onOpenInputTransaction;
  final VoidCallback? onOpenPayment;

  const AdminTransactionMenuScreen({
    super.key,
    this.selectedIndex = 1,
    this.onSelectNav,
    this.onOpenInputTransaction,
    this.onOpenPayment,
  });

  void _handleNavTap(BuildContext context, int index) {
    if (index == selectedIndex) return;

    if (onSelectNav != null) {
      onSelectNav!(index);
      return;
    }

    switch (index) {
      case 0:
        Navigator.popUntil(context, (route) => route.isFirst);
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminScanScreen()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AdminManageMenuScreen(selectedIndex: 3),
          ),
        );
        break;
      case 4:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const AdminReportScreen(selectedIndex: 4),
          ),
        );
        break;
    }
  }

  void _openInputTransaction(BuildContext context) {
    if (onOpenInputTransaction != null) {
      onOpenInputTransaction!();
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdminInputTransactionScreen(
          onSaved: () => Navigator.maybePop(context),
        ),
      ),
    );
  }

  void _openPayment(BuildContext context) {
    if (onOpenPayment != null) {
      onOpenPayment!();
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AdminPaymentScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Container(
              color: const Color(0xFFF3F6FA),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    color: const Color(0xFFCDE2FF),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Menu Transaksi',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Transaksi & Pembayaran • Pilih menu kasir',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                      child: Column(
                        children: [
                          _TransactionMenuCard(
                            icon: Icons.add_circle_outline_rounded,
                            iconBgColor: const Color(0xFFCDE2FF),
                            title: 'Input Transaksi',
                            subtitle:
                                'Catat pesanan cucian baru, pilih pelanggan, layanan, dan estimasi selesai.',
                            onTap: () => _openInputTransaction(context),
                          ),
                          const SizedBox(height: 16),
                          _TransactionMenuCard(
                            icon: Icons.payments_outlined,
                            iconBgColor: const Color(0xFFCFFAF1),
                            title: 'Pembayaran',
                            subtitle: 'Pelunasan pesanan yang belum lunas',
                            onTap: () => _openPayment(context),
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
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    const items = [
      {'icon': Icons.home_rounded, 'label': 'Beranda'},
      {'icon': Icons.receipt_long_outlined, 'label': 'Transaksi'},
      {'icon': Icons.qr_code_scanner_rounded, 'label': 'Scan'},
      {'icon': Icons.inventory_2_outlined, 'label': 'Kelola'},
      {'icon': Icons.bar_chart_rounded, 'label': 'Laporan'},
    ];

    return ColoredBox(
      color: const Color(0xFFE5E7EB),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Material(
              color: Colors.white,
              child: Container(
                decoration: const BoxDecoration(
                  border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
                ),
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(items.length, (index) {
                    final isSelected = selectedIndex == index;
                    return InkWell(
                      onTap: () => _handleNavTap(context, index),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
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
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TransactionMenuCard extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _TransactionMenuCard({
    required this.icon,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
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
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(icon, color: const Color(0xFF1F2937), size: 28),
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
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 13.5,
                      height: 1.35,
                      color: Color(0xFF4B5563),
                    ),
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
