import 'package:flutter/material.dart';

import 'pegawai_detail_transaksi_screen.dart';
import 'pegawai_kelola_menu_screen.dart';
import 'pegawai_scan_barcode_screen.dart';
import 'pegawai_transaksi_menu_screen.dart';

class PegawaiDashboardScreen extends StatefulWidget {
  const PegawaiDashboardScreen({super.key});

  @override
  State<PegawaiDashboardScreen> createState() => _PegawaiDashboardScreenState();
}

class _PegawaiDashboardScreenState extends State<PegawaiDashboardScreen> {
  int _selectedIndex = 0;

  final List<TransactionDetailData> _transactions = const [
    TransactionDetailData(
      code: 'KW-2048',
      customerName: 'Rina Kartika',
      phone: '0812-3456-7890',
      dateIn: '1 Des 2026 • 10:15',
      estimatedDone: '3 Des 2026 • 17:00',
      status: 'Diproses',
      statusBg: Color(0xFFFFF3E0),
      statusText: Color(0xFFB45309),
      paymentStatus: 'Lunas',
      paymentMethod: 'Tunai',
      totalFormatted: 'Rp 71.000',
      notes:
          'Pisahkan pakaian putih, gunakan pewangi lembut. Bedcover mohon dikemas terpisah.',
      items: [
        (
          name: 'Cuci Komplit Reguler',
          formula: '4,5 kg × Rp 8.000 / kg',
          price: 'Rp 36.000',
        ),
        (
          name: 'Cuci Bedcover Besar',
          formula: '1 pcs × Rp 35.000 / pcs',
          price: 'Rp 35.000',
        ),
      ],
    ),
    TransactionDetailData(
      code: 'KW-2047',
      customerName: 'Budi Santoso',
      phone: '0813-9876-5432',
      dateIn: '1 Des 2026 • 09:40',
      estimatedDone: '1 Des 2026 • 18:00',
      status: 'Siap Diambil',
      statusBg: Color(0xFFEDE9FE),
      statusText: Color(0xFF5B21B6),
      paymentStatus: 'Lunas',
      paymentMethod: 'QRIS',
      totalFormatted: 'Rp 39.000',
      notes: 'Lipat rapi tanpa parfum menyengat.',
      items: [
        (
          name: 'Cuci Express',
          formula: '3 kg × Rp 13.000 / kg',
          price: 'Rp 39.000',
        ),
      ],
    ),
    TransactionDetailData(
      code: 'KW-2046',
      customerName: 'Dewi Anggraini',
      phone: '0856-1122-3344',
      dateIn: '1 Des 2026 • 08:55',
      estimatedDone: '2 Des 2026 • 15:00',
      status: 'Selesai',
      statusBg: Color(0xFFD1FAE5),
      statusText: Color(0xFF065F46),
      paymentStatus: 'Lunas',
      paymentMethod: 'Transfer',
      totalFormatted: 'Rp 30.000',
      notes: 'Setrika uap seluruh kemeja.',
      items: [
        (
          name: 'Setrika Saja',
          formula: '6 kg × Rp 5.000 / kg',
          price: 'Rp 30.000',
        ),
      ],
    ),
    TransactionDetailData(
      code: 'KW-2045',
      customerName: 'Hendra Wijaya',
      phone: '0878-5566-7788',
      dateIn: '1 Des 2026 • 08:20',
      estimatedDone: '3 Des 2026 • 16:00',
      status: 'Siap Diambil',
      statusBg: Color(0xFFEDE9FE),
      statusText: Color(0xFF5B21B6),
      paymentStatus: 'Lunas',
      paymentMethod: 'Tunai',
      totalFormatted: 'Rp 75.000',
      notes: 'Cek noda ringan pada ujung karpet.',
      items: [
        (
          name: 'Cuci Bedcover Besar',
          formula: '1 pcs × Rp 35.000 / pcs',
          price: 'Rp 35.000',
        ),
        (
          name: 'Cuci Karpet',
          formula: '1 pcs × Rp 40.000 / pcs',
          price: 'Rp 40.000',
        ),
      ],
    ),
  ];

  void _openTransaksiMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PegawaiTransaksiMenuScreen(),
      ),
    );
  }

  void _openScanBarcode() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PegawaiScanBarcodeScreen(),
      ),
    );
  }

  void _openKelolaMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PegawaiKelolaMenuScreen(),
      ),
    );
  }

  void _openTransactionDetail(TransactionDetailData item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PegawaiDetailTransaksiScreen(transaction: item),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Ringkasan Hari Ini',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        Text(
                          'Selasa, 1 Des',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildSummaryGrid(),
                    const SizedBox(height: 24),
                    const Text(
                      'Transaksi & Scan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildActionRow(),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Transaksi Terbaru',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Lihat Semua',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ..._transactions.map(_buildTransactionCard),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
      color: const Color(0xFFBFD9FF),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundColor: Color(0xFF9AC5FF),
            child: Text(
              'SW',
              style: TextStyle(
                color: Color(0xFF111827),
                fontWeight: FontWeight.w700,
                fontSize: 14,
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
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Text(
                      'Sari Wulandari',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Pegawai',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFF9AC5FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.notifications_none_rounded,
                color: Color(0xFF1F2937),
                size: 20,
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
          children: const [
            Expanded(
              child: _SummaryCard(
                bgColor: Color(0xFFCDE2FF),
                iconBg: Color(0xFFAECBFF),
                icon: Icons.receipt_long_rounded,
                value: '28',
                label: 'Total Transaksi',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _SummaryCard(
                bgColor: Color(0xFFD1FAE5),
                iconBg: Color(0xFFA7F3D0),
                icon: Icons.payments_outlined,
                value: 'Rp 1.485.000',
                label: 'Pendapatan Hari Ini',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: const [
            Expanded(
              child: _SummaryCard(
                bgColor: Color(0xFFFFEBD6),
                iconBg: Color(0xFFFED7AA),
                icon: Icons.local_laundry_service_outlined,
                value: '12',
                label: 'Cucian Diproses',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _SummaryCard(
                bgColor: Color(0xFFEDE9FE),
                iconBg: Color(0xFFDDD6FE),
                icon: Icons.check_circle_outline_rounded,
                value: '7',
                label: 'Siap Diambil',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionRow() {
    return Row(
      children: [
        Expanded(
          child: _ActionBox(
            bgColor: const Color(0xFFCDE2FF),
            iconBg: const Color(0xFFAECBFF),
            icon: Icons.add_circle_outline_rounded,
            label: 'Transaksi',
            onTap: _openTransaksiMenu,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ActionBox(
            bgColor: const Color(0xFFD1FAE5),
            iconBg: const Color(0xFFA7F3D0),
            icon: Icons.qr_code_scanner_rounded,
            label: 'Scan Barcode',
            onTap: _openScanBarcode,
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionCard(TransactionDetailData item) {
    final subtitle =
        '${item.items.first.name} • ${item.items.first.formula.split(' × ').first} • ${item.dateIn.split(' • ').last}';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        elevation: 0,
        child: InkWell(
          onTap: () => _openTransactionDetail(item),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            item.customerName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            item.code,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item.totalFormatted,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: item.statusBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item.status,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: item.statusText,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isSelected = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              if (index == 1) {
                _openTransaksiMenu();
              } else if (index == 2) {
                _openScanBarcode();
              } else if (index == 3) {
                _openKelolaMenu();
              } else {
                setState(() => _selectedIndex = index);
              }
            },
            behavior: HitTestBehavior.opaque,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  items[index]['icon'] as IconData,
                  size: 22,
                  color: isSelected
                      ? const Color(0xFF1F2937)
                      : const Color(0xFF6B7280),
                ),
                const SizedBox(height: 2),
                Text(
                  items[index]['label'] as String,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? const Color(0xFF1F2937)
                        : const Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final Color bgColor;
  final Color iconBg;
  final IconData icon;
  final String value;
  final String label;

  const _SummaryCard({
    required this.bgColor,
    required this.iconBg,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 18,
              color: const Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF4B5563),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionBox extends StatelessWidget {
  final Color bgColor;
  final Color iconBg;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionBox({
    required this.bgColor,
    required this.iconBg,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: const Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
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
