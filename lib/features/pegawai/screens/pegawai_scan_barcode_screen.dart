import 'package:flutter/material.dart';

import 'pegawai_transaksi_menu_screen.dart';

class PegawaiScanBarcodeScreen extends StatefulWidget {
  const PegawaiScanBarcodeScreen({super.key});

  @override
  State<PegawaiScanBarcodeScreen> createState() =>
      _PegawaiScanBarcodeScreenState();
}

class _LaundryOrderRecord {
  final String code;
  final String customerName;
  final String phone;
  final List<({String name, String qty})> items;
  String stage;

  _LaundryOrderRecord({
    required this.code,
    required this.customerName,
    required this.phone,
    required this.items,
    required this.stage,
  });
}

class _PegawaiScanBarcodeScreenState extends State<PegawaiScanBarcodeScreen> {
  final TextEditingController _codeController = TextEditingController();
  final List<String> _stages = const [
    'Diterima',
    'Dicuci',
    'Disetrika',
    'Siap Diambil',
    'Selesai',
  ];

  late final List<_LaundryOrderRecord> _orders;
  late _LaundryOrderRecord? _scannedOrder;
  bool _torchOn = false;
  int _selectedNavIndex = 2;

  @override
  void initState() {
    super.initState();
    _orders = [
      _LaundryOrderRecord(
        code: 'KW-2048',
        customerName: 'Rina Kartika',
        phone: '0812-3456-7890',
        items: [
          (name: 'Cuci Komplit Reguler', qty: '4,5 kg'),
          (name: 'Cuci Bedcover Besar', qty: '1 pcs'),
        ],
        stage: 'Disetrika',
      ),
      _LaundryOrderRecord(
        code: 'KW-2047',
        customerName: 'Budi Santoso',
        phone: '0813-9876-5432',
        items: [
          (name: 'Cuci Express', qty: '3 kg'),
        ],
        stage: 'Siap Diambil',
      ),
      _LaundryOrderRecord(
        code: 'KW-2046',
        customerName: 'Dewi Anggraini',
        phone: '0856-1122-3344',
        items: [
          (name: 'Setrika Saja', qty: '6 kg'),
        ],
        stage: 'Selesai',
      ),
    ];
    _codeController.text = 'KW-2048';
    _scannedOrder = _orders.first;
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _searchOrder() {
    final query = _codeController.text.trim().toUpperCase();
    if (query.isEmpty) {
      setState(() => _scannedOrder = null);
      return;
    }

    _LaundryOrderRecord? found;
    for (final order in _orders) {
      if (order.code.toUpperCase() == query ||
          order.customerName.toUpperCase().contains(query)) {
        found = order;
        break;
      }
    }

    setState(() => _scannedOrder = found);

    if (found == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Resi "$query" tidak ditemukan.'),
        ),
      );
    }
  }

  void _updateStatusAndNotify() {
    final order = _scannedOrder;
    if (order == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status ${order.code} diperbarui menjadi "${order.stage}" & notifikasi WA terkirim.',
        ),
        backgroundColor: const Color(0xFF1F2937),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildScannerPreview(),
                    const SizedBox(height: 14),
                    _buildSearchRow(),
                    const SizedBox(height: 20),
                    _buildScannedResultSection(),
                    const SizedBox(height: 20),
                    _buildStageSelectorSection(),
                  ],
                ),
              ),
            ),
            _buildBottomUpdateBar(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      color: const Color(0xFFBFD9FF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Scan Barcode',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Pindai resi untuk perbarui status cucian',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF4B5563),
                ),
              ),
            ],
          ),
          Material(
            color: _torchOn ? const Color(0xFF9AC5FF) : const Color(0xFFAECBFF),
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => setState(() => _torchOn = !_torchOn),
              child: SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  _torchOn
                      ? Icons.flashlight_on_rounded
                      : Icons.flashlight_off_rounded,
                  color: const Color(0xFF1F2937),
                  size: 19,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScannerPreview() {
    return Container(
      width: double.infinity,
      height: 176,
      decoration: BoxDecoration(
        color: const Color(0xFF1C2026),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 148,
            height: 98,
            child: CustomPaint(
              painter: _ScanReticlePainter(
                accentColor: _torchOn
                    ? const Color(0xFF6EE7B7)
                    : const Color(0xFF34D399),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Arahkan kamera ke barcode struk atau label pakaian',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.5,
              color: Color(0xFFD1D5DB),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchRow() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _codeController,
            onSubmitted: (_) => _searchOrder(),
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF1F2937),
            ),
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.qr_code_2_rounded,
                color: Color(0xFF6B7280),
                size: 20,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 12,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFF9AC5FF)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          height: 46,
          child: ElevatedButton(
            onPressed: _searchOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFCDE2FF),
              foregroundColor: const Color(0xFF1F2937),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Cari',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildScannedResultSection() {
    final order = _scannedOrder;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Hasil Terpindai',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: order != null
                    ? const Color(0xFFD1FAE5)
                    : const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                order != null ? 'Ditemukan' : 'Kosong',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: order != null
                      ? const Color(0xFF065F46)
                      : const Color(0xFF4B5563),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: order == null
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Center(
                    child: Text(
                      'Masukkan kode nota lalu tekan Cari.',
                      style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
                    ),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              order.customerName,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              order.phone,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F6FA),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFE5E7EB)),
                          ),
                          child: Text(
                            order.code,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF374151),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1, color: Color(0xFFE5E7EB)),
                    const SizedBox(height: 10),
                    const Text(
                      'Daftar Item',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...order.items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item.name,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF374151),
                              ),
                            ),
                            Text(
                              item.qty,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildStageSelectorSection() {
    final activeStage = _scannedOrder?.stage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih Tahap Status Cucian',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _stages.map((stage) {
            final isSelected = activeStage == stage;
            return InkWell(
              onTap: _scannedOrder == null
                  ? null
                  : () => setState(() => _scannedOrder!.stage = stage),
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFECE7FF)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFC4B5FD)
                        : const Color(0xFFE5E7EB),
                  ),
                ),
                child: Text(
                  stage,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: const Color(0xFF1F2937),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBottomUpdateBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 46,
        child: ElevatedButton.icon(
          onPressed: _scannedOrder == null ? null : _updateStatusAndNotify,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFBFD9FF),
            foregroundColor: const Color(0xFF1F2937),
            disabledBackgroundColor: const Color(0xFFE5E7EB),
            disabledForegroundColor: const Color(0xFF9CA3AF),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          icon: const Icon(
            Icons.send_rounded,
            size: 16,
          ),
          label: const Text(
            'Update Status & Kirim Notif WA',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    final items = const [
      {'icon': Icons.home_outlined, 'label': 'Beranda'},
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
          final isSelected = _selectedNavIndex == index;
          return GestureDetector(
            onTap: () {
              if (index == 0) {
                Navigator.pop(context);
              } else if (index == 1) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PegawaiTransaksiMenuScreen(),
                  ),
                );
              } else {
                setState(() => _selectedNavIndex = index);
              }
            },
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
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    items[index]['icon'] as IconData,
                    size: 20,
                    color: isSelected
                        ? const Color(0xFF1F2937)
                        : const Color(0xFF6B7280),
                  ),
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

class _ScanReticlePainter extends CustomPainter {
  final Color accentColor;

  _ScanReticlePainter({required this.accentColor});

  @override
  void paint(Canvas canvas, Size size) {
    final cornerPaint = Paint()
      ..color = accentColor
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const len = 18.0;
    final w = size.width;
    final h = size.height;

    // Pojok kiri atas
    canvas.drawLine(const Offset(0, len), const Offset(0, 0), cornerPaint);
    canvas.drawLine(const Offset(0, 0), const Offset(len, 0), cornerPaint);

    // Pojok kanan atas
    canvas.drawLine(Offset(w - len, 0), Offset(w, 0), cornerPaint);
    canvas.drawLine(Offset(w, 0), Offset(w, len), cornerPaint);

    // Pojok kiri bawah
    canvas.drawLine(Offset(0, h - len), Offset(0, h), cornerPaint);
    canvas.drawLine(Offset(0, h), Offset(len, h), cornerPaint);

    // Pojok kanan bawah
    canvas.drawLine(Offset(w - len, h), Offset(w, h), cornerPaint);
    canvas.drawLine(Offset(w, h - len), Offset(w, h), cornerPaint);

    // Garis pindai tengah
    final linePaint = Paint()
      ..color = accentColor
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(10, h / 2), Offset(w - 10, h / 2), linePaint);
  }

  @override
  bool shouldRepaint(covariant _ScanReticlePainter oldDelegate) {
    return oldDelegate.accentColor != accentColor;
  }
}
