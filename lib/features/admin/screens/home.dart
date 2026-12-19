import 'package:flutter/material.dart';
import 'package:laundry_app/features/admin/screens/kelola_menu.dart';
import 'package:laundry_app/features/admin/screens/laporan.dart';
import 'package:laundry_app/features/admin/screens/pembayaran.dart';
import 'package:laundry_app/features/admin/screens/scan.dart';
import 'package:laundry_app/features/admin/screens/transaksi_detail.dart';
import 'package:laundry_app/features/admin/screens/transaksi_form.dart';
import 'package:laundry_app/features/admin/screens/transaksi_menu.dart';
import 'package:laundry_app/features/admin/screens/wa_log.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  int _selectedIndex = 0;

  final int _activeServicesCount = 5;
  final int _registeredCustomersCount = 5;
  final int _staffAccountsCount = 4;

  final List<_HomeTransactionItem> _recentTransactions = [
    _HomeTransactionItem(
      customerName: 'Rina Kartika',
      code: 'KW-2048',
      summary: 'Cuci Komplit • 4,5 kg • 10:15',
      amountText: 'Rp 36.000',
      status: 'Diproses',
      detailData: AdminTransactionDetailData.sample,
    ),
    const _HomeTransactionItem(
      customerName: 'Budi Santoso',
      code: 'KW-2047',
      summary: 'Cuci Express • 3 kg • 09:40',
      amountText: 'Rp 39.000',
      status: 'Siap Diambil',
      detailData: AdminTransactionDetailData(
        code: 'KW-2047',
        status: 'Siap Diambil',
        paymentStatus: 'Belum Lunas',
        customerName: 'Budi Santoso',
        phone: '0813-8821-4409',
        dateIn: '1 Des 2026 • 09:40',
        estimatedDone: '2 Des 2026 • 15:00',
        paymentMethod: 'Bayar di Kasir',
        notes: 'Lipat rapi, konfirmasi WA sebelum ambil.',
        items: [
          AdminTransactionServiceItem(
            name: 'Cuci Express 6 Jam',
            unitLabel: '3 kg × Rp 13.000 / kg',
            subtotal: 39000,
          ),
        ],
      ),
    ),
    const _HomeTransactionItem(
      customerName: 'Dewi Anggraini',
      code: 'KW-2046',
      summary: 'Setrika Saja • 6 kg • 08:55',
      amountText: 'Rp 30.000',
      status: 'Selesai',
      detailData: AdminTransactionDetailData(
        code: 'KW-2046',
        status: 'Selesai',
        paymentStatus: 'Lunas',
        customerName: 'Dewi Anggraini',
        phone: '0856-9012-3345',
        dateIn: '1 Des 2026 • 08:55',
        estimatedDone: '1 Des 2026 • 18:00',
        paymentMethod: 'QRIS',
        notes: 'Sudah diambil pelanggan.',
        items: [
          AdminTransactionServiceItem(
            name: 'Setrika Saja',
            unitLabel: '6 kg × Rp 5.000 / kg',
            subtotal: 30000,
          ),
        ],
      ),
    ),
    const _HomeTransactionItem(
      customerName: 'Hendra Wijaya',
      code: 'KW-2045',
      summary: 'Bedcover & Karpet • 2 pcs • 08:20',
      amountText: 'Rp 75.000',
      status: 'Siap Diambil',
      detailData: AdminTransactionDetailData(
        code: 'KW-2045',
        status: 'Siap Diambil',
        paymentStatus: 'Belum Lunas',
        customerName: 'Hendra Wijaya',
        phone: '0812-7744-1190',
        dateIn: '1 Des 2026 • 08:20',
        estimatedDone: '2 Des 2026 • 12:00',
        paymentMethod: 'Transfer',
        notes: 'Hubungi via WA saat siap antar.',
        items: [
          AdminTransactionServiceItem(
            name: 'Cuci Bedcover & Karpet',
            unitLabel: '2 pcs × Rp 37.500 / pcs',
            subtotal: 75000,
          ),
        ],
      ),
    ),
  ];

  void _handleNavFromChild(int navIndex) {
    if (navIndex == 0) {
      Navigator.popUntil(context, (route) => route.isFirst);
      setState(() => _selectedIndex = 0);
      return;
    }
    if (navIndex == 1) {
      _openTransactionMenu(replaceCurrent: true);
      return;
    }
    if (navIndex == 2) {
      _openScanScreen(replaceCurrent: true);
      return;
    }
    if (navIndex == 3) {
      _openManageMenu(replaceCurrent: true);
      return;
    }
    if (navIndex == 4) {
      _openReportScreen(replaceCurrent: true);
    }
  }

  void _openTransactionMenu({bool replaceCurrent = false}) {
    final route = MaterialPageRoute(
      builder: (_) => AdminTransactionMenuScreen(
        selectedIndex: 1,
        onSelectNav: _handleNavFromChild,
        onOpenInputTransaction: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AdminInputTransactionScreen(
                onSaved: () => Navigator.maybePop(context),
              ),
            ),
          );
        },
        onOpenPayment: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AdminPaymentScreen()),
          );
        },
      ),
    );

    if (replaceCurrent) {
      Navigator.pushReplacement(context, route);
    } else {
      Navigator.push(context, route).then((_) {
        if (mounted) setState(() => _selectedIndex = 0);
      });
    }
  }

  void _openScanScreen({bool replaceCurrent = false}) {
    final route = MaterialPageRoute(builder: (_) => const AdminScanScreen());
    if (replaceCurrent) {
      Navigator.pushReplacement(context, route);
    } else {
      Navigator.push(context, route).then((_) {
        if (mounted) setState(() => _selectedIndex = 0);
      });
    }
  }

  void _openManageMenu({bool replaceCurrent = false}) {
    final route = MaterialPageRoute(
      builder: (_) => AdminManageMenuScreen(
        selectedIndex: 3,
        activeServicesCount: _activeServicesCount,
        registeredCustomersCount: _registeredCustomersCount,
        staffAccountsCount: _staffAccountsCount,
        onSelectNav: _handleNavFromChild,
      ),
    );

    if (replaceCurrent) {
      Navigator.pushReplacement(context, route);
    } else {
      Navigator.push(context, route).then((_) {
        if (mounted) setState(() => _selectedIndex = 0);
      });
    }
  }

  void _openReportScreen({bool replaceCurrent = false}) {
    final route = MaterialPageRoute(
      builder: (_) =>
          AdminReportScreen(selectedIndex: 4, onSelectNav: _handleNavFromChild),
    );

    if (replaceCurrent) {
      Navigator.pushReplacement(context, route);
    } else {
      Navigator.push(context, route).then((_) {
        if (mounted) setState(() => _selectedIndex = 0);
      });
    }
  }

  void _navigateToIndex(int index) {
    if (index == 0) {
      setState(() => _selectedIndex = 0);
      return;
    }
    if (index == 1) {
      _openTransactionMenu();
      return;
    }
    if (index == 2) {
      _openScanScreen();
      return;
    }
    if (index == 3) {
      _openManageMenu();
      return;
    }
    if (index == 4) {
      _openReportScreen();
    }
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
                  _buildTopBar(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                'Ringkasan Hari Ini',
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              Text(
                                'Selasa, 1 Des',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF4B5563),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          _buildSummaryGrid(),
                          const SizedBox(height: 22),
                          const Text(
                            'Transaksi & Scan',
                            style: TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 12),
                          _buildActionGrid(),
                          const SizedBox(height: 22),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Transaksi Terbaru',
                                style: TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              InkWell(
                                onTap: () => _openTransactionMenu(),
                                child: const Text(
                                  'Lihat Semua',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF374151),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ..._recentTransactions.map(
                            (trx) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _TransactionCard(
                                item: trx,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          AdminTransactionDetailScreen(
                                            data: trx.detailData,
                                          ),
                                    ),
                                  );
                                },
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
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTopBar() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFCDE2FF),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF9AC5FF).withValues(alpha: 0.75),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'SW',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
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
                  'Selamat Datang,',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF374151)),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Flexible(
                      child: Text(
                        'Sari Wulandari',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF111827),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Admin',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdminWaLogScreen()),
              );
            },
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFF9AC5FF).withValues(alpha: 0.65),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                color: Color(0xFF1F2937),
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryGrid() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.receipt_long_outlined,
                iconBg: const Color(0xFF9AC5FF).withValues(alpha: 0.55),
                cardBg: const Color(0xFFCDE2FF),
                value: '28',
                label: 'Total Transaksi',
                onTap: () => _openTransactionMenu(),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _StatCard(
                icon: Icons.payments_outlined,
                iconBg: const Color(0xFF6EE7B7).withValues(alpha: 0.45),
                cardBg: const Color(0xFFCFFAF1),
                value: 'Rp 1.485.000',
                label: 'Pendapatan Hari Ini',
                onTap: () => _openReportScreen(),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.local_laundry_service_outlined,
                iconBg: const Color(0xFFFDBA74).withValues(alpha: 0.45),
                cardBg: const Color(0xFFFFEBD6),
                value: '12',
                label: 'Cucian Diproses',
                onTap: () => _openTransactionMenu(),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _StatCard(
                icon: Icons.check_circle_outline_rounded,
                iconBg: const Color(0xFFC4B5FD).withValues(alpha: 0.45),
                cardBg: const Color(0xFFEDE9FE),
                value: '7',
                label: 'Siap Diambil',
                onTap: () => _openScanScreen(),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionGrid() {
    return Row(
      children: [
        Expanded(
          child: _ActionTile(
            icon: Icons.add_circle_outline_rounded,
            iconBg: const Color(0xFF9AC5FF).withValues(alpha: 0.55),
            cardBg: const Color(0xFFCDE2FF),
            label: 'Transaksi',
            onTap: () => _openTransactionMenu(),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _ActionTile(
            icon: Icons.qr_code_scanner_rounded,
            iconBg: const Color(0xFF6EE7B7).withValues(alpha: 0.45),
            cardBg: const Color(0xFFCFFAF1),
            label: 'Scan Barcode',
            onTap: () => _openScanScreen(),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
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
                    final isSelected = _selectedIndex == index;
                    return InkWell(
                      onTap: () => _navigateToIndex(index),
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

class _HomeTransactionItem {
  final String customerName;
  final String code;
  final String summary;
  final String amountText;
  final String status;
  final AdminTransactionDetailData detailData;

  const _HomeTransactionItem({
    required this.customerName,
    required this.code,
    required this.summary,
    required this.amountText,
    required this.status,
    required this.detailData,
  });
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color cardBg;
  final String value;
  final String label;
  final VoidCallback onTap;

  const _StatCard({
    required this.icon,
    required this.iconBg,
    required this.cardBg,
    required this.value,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: const Color(0xFF1F2937)),
            ),
            const SizedBox(height: 18),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF111827),
              ),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(fontSize: 12.5, color: Color(0xFF374151)),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color cardBg;
  final String label;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.iconBg,
    required this.cardBg,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 20, color: const Color(0xFF1F2937)),
            ),
            const SizedBox(height: 18),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionCard extends StatelessWidget {
  final _HomeTransactionItem item;
  final VoidCallback onTap;

  const _TransactionCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color badgeBg = const Color(0xFFFFEBD6);
    Color badgeFg = const Color(0xFF9A3412);

    if (item.status == 'Selesai') {
      badgeBg = const Color(0xFFCFFAF1);
      badgeFg = const Color(0xFF065F46);
    } else if (item.status == 'Siap Diambil') {
      badgeBg = const Color(0xFFEDE9FE);
      badgeFg = const Color(0xFF5B21B6);
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          item.customerName,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        item.code,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.summary,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item.amountText,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    item.status,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: badgeFg,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
