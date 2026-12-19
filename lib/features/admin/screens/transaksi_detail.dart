import 'package:flutter/material.dart';
import 'package:laundry_app/features/admin/screens/wa_log.dart';

class AdminTransactionDetailData {
  final String code;
  final String status;
  final String paymentStatus;
  final String customerName;
  final String phone;
  final String dateIn;
  final String estimatedDone;
  final String paymentMethod;
  final String notes;
  final List<AdminTransactionServiceItem> items;

  const AdminTransactionDetailData({
    required this.code,
    required this.status,
    required this.paymentStatus,
    required this.customerName,
    required this.phone,
    required this.dateIn,
    required this.estimatedDone,
    required this.paymentMethod,
    required this.notes,
    required this.items,
  });

  int get totalPrice => items.fold(0, (sum, item) => sum + item.subtotal);

  static const AdminTransactionDetailData sample = AdminTransactionDetailData(
    code: 'KW-2048',
    status: 'Diproses',
    paymentStatus: 'Lunas',
    customerName: 'Rina Kartika',
    phone: '0812-3456-7890',
    dateIn: '1 Des 2026 • 10:15',
    estimatedDone: '3 Des 2026 • 17:00',
    paymentMethod: 'Tunai',
    notes:
        'Pisahkan pakaian putih, gunakan pewangi lembut. Bedcover mohon dikemas terpisah.',
    items: [
      AdminTransactionServiceItem(
        name: 'Cuci Komplit Reguler',
        unitLabel: '4,5 kg × Rp 8.000 / kg',
        subtotal: 36000,
      ),
      AdminTransactionServiceItem(
        name: 'Cuci Bedcover Besar',
        unitLabel: '1 pcs × Rp 35.000 / pcs',
        subtotal: 35000,
      ),
    ],
  );
}

class AdminTransactionServiceItem {
  final String name;
  final String unitLabel;
  final int subtotal;

  const AdminTransactionServiceItem({
    required this.name,
    required this.unitLabel,
    required this.subtotal,
  });
}

class AdminTransactionDetailScreen extends StatelessWidget {
  final AdminTransactionDetailData data;
  final VoidCallback? onPrintReceipt;
  final VoidCallback? onSendWa;

  const AdminTransactionDetailScreen({
    super.key,
    AdminTransactionDetailData? data,
    this.onPrintReceipt,
    this.onSendWa,
  }) : data = data ?? _defaultData;

  static const AdminTransactionDetailData _defaultData =
      AdminTransactionDetailData.sample;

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

  void _handlePrint(BuildContext context) {
    if (onPrintReceipt != null) {
      onPrintReceipt!();
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Struk Rangkap Dua • ${data.code}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
                const Icon(Icons.print_rounded, color: Color(0xFF1F2937)),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Salinan 1: Lembar Pelanggan\nSalinan 2: Arsip Outlet / Label Cucian',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF4B5563),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Struk rangkap dua ${data.code} siap dicetak.',
                      ),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFCDE2FF),
                  foregroundColor: const Color(0xFF1F2937),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Cetak Sekarang',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSendWa(BuildContext context) {
    if (onSendWa != null) {
      onSendWa!();
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Notifikasi WA ${data.code} dikirim ke ${data.phone}.',
        ),
        action: SnackBarAction(
          label: 'Lihat Log',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminWaLogScreen()),
            );
          },
        ),
      ),
    );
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
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                    child: Column(
                      children: [
                        _buildBarcodeCard(),
                        const SizedBox(height: 14),
                        _buildCustomerInfoCard(),
                        const SizedBox(height: 14),
                        _buildServiceDetailCard(),
                        const SizedBox(height: 14),
                        _buildNotesCard(),
                        const SizedBox(height: 20),
                        _buildPrimaryActionButton(
                          icon: Icons.print_outlined,
                          label: 'Cetak Struk Rangkap Dua',
                          onTap: () => _handlePrint(context),
                        ),
                        const SizedBox(height: 10),
                        _buildPrimaryActionButton(
                          icon: Icons.chat_bubble_outline_rounded,
                          label: 'Kirim Notifikasi WA',
                          onTap: () => _handleSendWa(context),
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
    );
  }

  Widget _buildHeader(BuildContext context) {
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
                  'Detail Transaksi',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  data.code,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
          _StatusBadge(
            text: data.status,
            bgColor: const Color(0xFFFFEBD6),
            textColor: const Color(0xFF9A3412),
          ),
          const SizedBox(width: 8),
          _StatusBadge(
            text: data.paymentStatus,
            bgColor: const Color(0xFFCFFAF1),
            textColor: const Color(0xFF065F46),
          ),
        ],
      ),
    );
  }

  Widget _buildBarcodeCard() {
    return _SectionCard(
      child: Column(
        children: [
          const Text(
            'Pindai barcode ini untuk memperbarui status cucian',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF4B5563),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 68,
                  width: double.infinity,
                  child: CustomPaint(
                    painter: _Code128LikePainter(seedText: data.code),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data.code,
                  style: const TextStyle(
                    fontSize: 13,
                    letterSpacing: 2.2,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerInfoCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informasi Pelanggan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InfoPair(
                  label: 'Nama Pelanggan',
                  value: data.customerName,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoPair(
                  label: 'No. WhatsApp',
                  value: data.phone,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _InfoPair(
                  label: 'Tanggal Masuk',
                  value: data.dateIn,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoPair(
                  label: 'Estimasi Selesai',
                  value: data.estimatedDone,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildServiceDetailCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rincian Layanan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF111827),
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(data.items.length, (index) {
            final item = data.items[index];
            return Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            item.unitLabel,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      _formatRupiah(item.subtotal),
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: Color(0xFFE5E7EB)),
                if (index < data.items.length - 1) const SizedBox(height: 12),
              ],
            );
          }),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Harga',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Metode: ${data.paymentMethod}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                _formatRupiah(data.totalPrice),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotesCard() {
    return _SectionCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.description_outlined,
                size: 18,
                color: Color(0xFF1F2937),
              ),
              SizedBox(width: 8),
              Text(
                'Catatan Cucian',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            data.notes.isEmpty ? 'Tidak ada catatan khusus.' : data.notes,
            style: const TextStyle(
              fontSize: 14,
              height: 1.45,
              color: Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 20),
        label: Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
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
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE3EC)),
      ),
      child: child,
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String text;
  final Color bgColor;
  final Color textColor;

  const _StatusBadge({
    required this.text,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}

class _InfoPair extends StatelessWidget {
  final String label;
  final String value;

  const _InfoPair({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
      ],
    );
  }
}

class _Code128LikePainter extends CustomPainter {
  final String seedText;

  const _Code128LikePainter({required this.seedText});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF181C1E);
    var seed = 0;
    for (final codeUnit in seedText.codeUnits) {
      seed = (seed * 31 + codeUnit) & 0x7fffffff;
    }

    var x = 8.0;
    var i = 0;
    while (x < size.width - 8) {
      seed = (seed * 1103515245 + 12345) & 0x7fffffff;
      final barWidth = ((seed % 3) + 1) * 2.2;
      final gapWidth = (((seed >> 3) % 2) + 1) * 2.0;

      if (i % 2 == 0) {
        canvas.drawRect(
          Rect.fromLTWH(x, 0, barWidth, size.height),
          paint,
        );
      }
      x += barWidth + gapWidth;
      i++;
    }
  }

  @override
  bool shouldRepaint(covariant _Code128LikePainter oldDelegate) {
    return oldDelegate.seedText != seedText;
  }
}