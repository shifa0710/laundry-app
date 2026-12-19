import 'package:flutter/material.dart';

class AdminWaLogScreen extends StatefulWidget {
  final VoidCallback? onResentAll;

  const AdminWaLogScreen({
    super.key,
    this.onResentAll,
  });

  @override
  State<AdminWaLogScreen> createState() => _AdminWaLogScreenState();
}

class _AdminWaLogScreenState extends State<AdminWaLogScreen> {
  final List<_WaNotificationLog> _logs = [
    _WaNotificationLog(
      code: 'KW-2048',
      phone: '0812-3456-7890',
      customerName: 'Rina Kartika',
      timestamp: '1 Des • 10:22',
      message:
          'Halo Kak Rina, cucian KW-2048 (4,5 kg) saat ini sedang dalam tahap penyetrikaan di KilauWash.',
      isSent: true,
    ),
    _WaNotificationLog(
      code: 'KW-2047',
      phone: '0813-8821-4409',
      customerName: 'Budi Santoso',
      timestamp: '1 Des • 09:48',
      message:
          'Cucian KW-2047 sudah selesai dan Siap Diambil di KilauWash Outlet Pusat. Total Rp 39.000.',
      isSent: false,
    ),
    _WaNotificationLog(
      code: 'KW-2046',
      phone: '0856-9012-3345',
      customerName: 'Dewi Anggraini',
      timestamp: '1 Des • 09:10',
      message:
          'Terima kasih telah menggunakan KilauWash. Transaksi KW-2046 telah selesai.',
      isSent: true,
    ),
    _WaNotificationLog(
      code: 'KW-2045',
      phone: '0811-7745-2210',
      customerName: 'Hendra Wijaya',
      timestamp: '1 Des • 08:35',
      message:
          'Cucian Bedcover & Karpet KW-2045 sudah Siap Diambil. Silakan tunjukkan kode resi saat pengambilan.',
      isSent: false,
    ),
  ];

  int _selectedFilter = 0; // 0: Semua, 1: Terkirim, 2: Gagal
  final Set<String> _retryingCodes = {};

  int get _sentCount => _logs.where((item) => item.isSent).length;
  int get _failedCount => _logs.where((item) => !item.isSent).length;

  List<_WaNotificationLog> get _filteredLogs {
    if (_selectedFilter == 1) {
      return _logs.where((item) => item.isSent).toList();
    }
    if (_selectedFilter == 2) {
      return _logs.where((item) => !item.isSent).toList();
    }
    return _logs;
  }

  Future<void> _resendLog(_WaNotificationLog item) async {
    if (_retryingCodes.contains(item.code)) return;

    setState(() => _retryingCodes.add(item.code));
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;

    setState(() {
      item.isSent = true;
      _retryingCodes.remove(item.code);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Notifikasi WA ${item.code} berhasil dikirim ulang.'),
      ),
    );
    widget.onResentAll?.call();
  }

  @override
  Widget build(BuildContext context) {
    final visibleLogs = _filteredLogs;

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
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildFilterRow(),
                        const SizedBox(height: 20),
                        const Text(
                          'Riwayat Pesan',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 12),
                        if (visibleLogs.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                            ),
                            child: const Text(
                              'Belum ada riwayat pesan untuk filter ini.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                              ),
                            ),
                          )
                        else
                          ...visibleLogs.map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: _buildLogCard(item),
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
              width: 44,
              height: 44,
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
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Log Notifikasi WhatsApp',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Riwayat pengiriman pesan otomatis',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF374151),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow() {
    final filters = [
      'Semua (${_logs.length})',
      'Terkirim ($_sentCount)',
      'Gagal ($_failedCount)',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(filters.length, (index) {
          final isSelected = _selectedFilter == index;
          return Padding(
            padding: EdgeInsets.only(right: index == filters.length - 1 ? 0 : 10),
            child: InkWell(
              onTap: () => setState(() => _selectedFilter = index),
              borderRadius: BorderRadius.circular(22),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFCDE2FF)
                      : const Color(0xFFE9EEF5),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Text(
                  filters[index],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? const Color(0xFF111827)
                        : const Color(0xFF374151),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildLogCard(_WaNotificationLog item) {
    final isRetrying = _retryingCodes.contains(item.code);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE3EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                item.code,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF374151),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item.phone,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF111827),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: item.isSent
                      ? const Color(0xFFCFFAF1)
                      : const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  item.isSent ? 'Terkirim' : 'Gagal',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: item.isSent
                        ? const Color(0xFF065F46)
                        : const Color(0xFF991B1B),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.message,
            style: const TextStyle(
              fontSize: 15,
              height: 1.4,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${item.timestamp} • ${item.customerName}',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF4B5563),
                  ),
                ),
              ),
              if (!item.isSent)
                InkWell(
                  onTap: isRetrying ? null : () => _resendLog(item),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFCDE2FF),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isRetrying)
                          const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF1F2937),
                            ),
                          )
                        else
                          const Icon(
                            Icons.refresh_rounded,
                            size: 16,
                            color: Color(0xFF1F2937),
                          ),
                        const SizedBox(width: 6),
                        Text(
                          isRetrying ? 'Mengirim...' : 'Kirim Ulang',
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
        ],
      ),
    );
  }
}

class _WaNotificationLog {
  final String code;
  final String phone;
  final String customerName;
  final String timestamp;
  final String message;
  bool isSent;

  _WaNotificationLog({
    required this.code,
    required this.phone,
    required this.customerName,
    required this.timestamp,
    required this.message,
    required this.isSent,
  });
}