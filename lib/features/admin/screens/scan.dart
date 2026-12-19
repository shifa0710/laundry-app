import 'package:flutter/material.dart';

class AdminScanScreen extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int>? onSelectNav;
  final void Function(String code, String status)? onStatusUpdated;

  const AdminScanScreen({
    super.key,
    this.selectedIndex = 2,
    this.onSelectNav,
    this.onStatusUpdated,
  });

  @override
  State<AdminScanScreen> createState() => _AdminScanScreenState();
}

class _AdminScanScreenState extends State<AdminScanScreen> {
  static const List<String> _stages = [
    'Diterima',
    'Dicuci',
    'Disetrika',
    'Siap Diambil',
    'Selesai',
  ];

  final Map<String, _ScannedOrder> _orders = {
    'KW-2048': _ScannedOrder(
      code: 'KW-2048',
      customerName: 'Rina Kartika',
      phone: '0812-3456-7890',
      stage: 'Disetrika',
      items: [
        _OrderItem(name: 'Cuci Komplit Reguler', qty: '4,5 kg'),
        _OrderItem(name: 'Cuci Bedcover Besar', qty: '1 pcs'),
      ],
    ),
    'KW-2047': _ScannedOrder(
      code: 'KW-2047',
      customerName: 'Budi Santoso',
      phone: '0813-9876-5432',
      stage: 'Siap Diambil',
      items: [
        _OrderItem(name: 'Cuci Express', qty: '3 kg'),
      ],
    ),
    'KW-2049': _ScannedOrder(
      code: 'KW-2049',
      customerName: 'Dewi Lestari',
      phone: '0856-1122-3344',
      stage: 'Diterima',
      items: [
        _OrderItem(name: 'Setrika Saja', qty: '5 kg'),
      ],
    ),
  };

  final TextEditingController _codeController =
      TextEditingController(text: 'KW-2048');

  bool _torchOn = false;
  _ScannedOrder? _currentOrder;
  String _selectedStage = 'Disetrika';

  @override
  void initState() {
    super.initState();
    _lookupCode('KW-2048');
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _lookupCode(String rawCode) {
    final normalized = rawCode.trim().toUpperCase();
    final found = _orders[normalized];
    setState(() {
      _currentOrder = found;
      if (found != null) {
        _selectedStage = found.stage;
      }
    });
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

  void _updateStatusAndNotify() {
    final order = _currentOrder;
    if (order == null) return;

    setState(() {
      order.stage = _selectedStage;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${order.code} diupdate ke "$_selectedStage" & notif WA disiapkan.',
        ),
      ),
    );
    widget.onStatusUpdated?.call(order.code, _selectedStage);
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
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildScannerBox(),
                        const SizedBox(height: 16),
                        _buildCodeSearchRow(),
                        const SizedBox(height: 22),
                        _buildResultSection(),
                        const SizedBox(height: 22),
                        _buildStageSection(),
                        const SizedBox(height: 22),
                        _buildSubmitButton(),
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
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Scan Barcode',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Pindai resi untuk perbarui status cucian',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => setState(() => _torchOn = !_torchOn),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _torchOn
                    ? const Color(0xFF99F6E4)
                    : const Color(0xFF9AC5FF).withValues(alpha: 0.75),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _torchOn ? Icons.flashlight_on_rounded : Icons.flashlight_off_outlined,
                color: const Color(0xFF1F2937),
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScannerBox() {
    return Container(
      width: double.infinity,
      height: 210,
      decoration: BoxDecoration(
        color: const Color(0xFF181C1E),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: 220,
            height: 112,
            child: CustomPaint(
              painter: _ScanFramePainter(
                color: _torchOn
                    ? const Color(0xFF5EEAD4)
                    : const Color(0xFF2DD4BF),
              ),
            ),
          ),
          Container(
            width: 212,
            height: 2.5,
            decoration: BoxDecoration(
              color: const Color(0xFF2DD4BF),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const Positioned(
            bottom: 20,
            child: Text(
              'Arahkan kamera ke barcode struk atau label pakaian',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFFE5E7EB),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeSearchRow() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _codeController,
            textCapitalization: TextCapitalization.characters,
            onSubmitted: _lookupCode,
            decoration: InputDecoration(
              prefixIcon: const Icon(
                Icons.qr_code_2_rounded,
                color: Color(0xFF374151),
              ),
              hintText: 'KW-2048',
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          height: 50,
          child: FilledButton(
            onPressed: () => _lookupCode(_codeController.text),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFCDE2FF),
              foregroundColor: const Color(0xFF1F2937),
              padding: const EdgeInsets.symmetric(horizontal: 22),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text(
              'Cari',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultSection() {
    final order = _currentOrder;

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
                color: Color(0xFF111827),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: order != null
                    ? const Color(0xFFCFFAF1)
                    : const Color(0xFFFFEBD6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                order != null ? 'Ditemukan' : 'Tidak Ditemukan',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: order != null
                      ? const Color(0xFF065F46)
                      : const Color(0xFF9A3412),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFFDDE3EC)),
          ),
          child: order == null
              ? const Text(
                  'Nota tidak ditemukan. Coba KW-2048, KW-2047, atau KW-2049.',
                  style: TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.customerName,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF111827),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                order.phone,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF4B5563),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFCBD5E1)),
                          ),
                          child: Text(
                            order.code,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Divider(height: 1, color: Color(0xFFE2E8F0)),
                    const SizedBox(height: 12),
                    const Text(
                      'Daftar Item',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF374151),
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...order.items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item.name,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF374151),
                                ),
                              ),
                            ),
                            Text(
                              item.qty,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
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

  Widget _buildStageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pilih Tahap Status Cucian',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: _stages.map((stage) {
            final selected = _selectedStage == stage;
            return InkWell(
              onTap: () => setState(() => _selectedStage = stage),
              borderRadius: BorderRadius.circular(24),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFFEDE9FE) : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: selected
                        ? const Color(0xFFC4B5FD)
                        : const Color(0xFFDDE3EC),
                  ),
                ),
                child: Text(
                  stage,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: selected
                        ? const Color(0xFF1F2937)
                        : const Color(0xFF374151),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: _currentOrder == null ? null : _updateStatusAndNotify,
        icon: const Icon(Icons.send_rounded, size: 19),
        label: const Text(
          'Update Status & Kirim Notif WA',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFCDE2FF),
          foregroundColor: const Color(0xFF1F2937),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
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
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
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

class _ScanFramePainter extends CustomPainter {
  final Color color;

  const _ScanFramePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const len = 24.0;

    // Kiri atas
    canvas.drawLine(const Offset(0, len), Offset.zero, paint);
    canvas.drawLine(Offset.zero, const Offset(len, 0), paint);

    // Kanan atas
    canvas.drawLine(Offset(size.width - len, 0), Offset(size.width, 0), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(size.width, len), paint);

    // Kiri bawah
    canvas.drawLine(Offset(0, size.height - len), Offset(0, size.height), paint);
    canvas.drawLine(Offset(0, size.height), Offset(len, size.height), paint);

    // Kanan bawah
    canvas.drawLine(
      Offset(size.width - len, size.height),
      Offset(size.width, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height - len),
      Offset(size.width, size.height),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ScanFramePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _OrderItem {
  final String name;
  final String qty;

  const _OrderItem({required this.name, required this.qty});
}

class _ScannedOrder {
  final String code;
  final String customerName;
  final String phone;
  final List<_OrderItem> items;
  String stage;

  _ScannedOrder({
    required this.code,
    required this.customerName,
    required this.phone,
    required this.items,
    required this.stage,
  });
}