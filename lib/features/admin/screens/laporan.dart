import 'package:flutter/material.dart';
import 'transaksi_detail.dart';

class ReportTransactionItem {
  final String code;
  final String customerName;
  final String phone;
  final String status; // Diproses, Siap Diambil, Selesai
  final String timeLabel;
  final int amount;
  final String paymentStatus; // Lunas, Belum Lunas
  final String paymentMethod;
  final String periodKey; // Hari Ini, Minggu Ini, Bulan Ini, Custom
  final String dateIn;
  final String estimatedDone;
  final String notes;
  final List<AdminTransactionServiceItem> items;

  const ReportTransactionItem({
    required this.code,
    required this.customerName,
    required this.phone,
    required this.status,
    required this.timeLabel,
    required this.amount,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.periodKey,
    required this.dateIn,
    required this.estimatedDone,
    required this.notes,
    required this.items,
  });

  AdminTransactionDetailData toDetailData() {
    return AdminTransactionDetailData(
      code: code,
      status: status,
      paymentStatus: paymentStatus,
      customerName: customerName,
      phone: phone,
      dateIn: dateIn,
      estimatedDone: estimatedDone,
      paymentMethod: paymentMethod,
      notes: notes,
      items: items,
    );
  }
}

class AdminReportScreen extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int>? onSelectNav;

  const AdminReportScreen({
    super.key,
    this.selectedIndex = 3,
    this.onSelectNav,
  });

  @override
  State<AdminReportScreen> createState() => _AdminReportScreenState();
}

class _AdminReportScreenState extends State<AdminReportScreen> {
  static const List<String> _periods = [
    'Hari Ini',
    'Minggu Ini',
    'Bulan Ini',
    'Custom',
  ];

  static const List<String> _statusOptions = [
    'Semua Status',
    'Diproses',
    'Siap Diambil',
    'Selesai',
  ];

  static const List<String> _paymentOptions = ['Semua', 'Lunas', 'Belum Lunas'];

  String _selectedPeriod = 'Hari Ini';
  String _selectedStatus = 'Semua Status';
  String _selectedPayment = 'Semua';
  String _customRangeLabel = '1 – 7 Des 2026';

  final List<ReportTransactionItem> _transactions = const [
    ReportTransactionItem(
      code: 'KW-2048',
      customerName: 'Rina Kartika',
      phone: '0812-3456-7890',
      status: 'Diproses',
      timeLabel: '10:15',
      amount: 36000,
      paymentStatus: 'Lunas',
      paymentMethod: 'Tunai',
      periodKey: 'Hari Ini',
      dateIn: '1 Des 2026 • 10:15',
      estimatedDone: '3 Des 2026 • 17:00',
      notes: 'Pisahkan pakaian putih, gunakan pewangi lembut.',
      items: [
        AdminTransactionServiceItem(
          name: 'Cuci Komplit Reguler',
          unitLabel: '4,5 kg × Rp 8.000 / kg',
          subtotal: 36000,
        ),
      ],
    ),
    ReportTransactionItem(
      code: 'KW-2047',
      customerName: 'Budi Santoso',
      phone: '0813-8821-4409',
      status: 'Siap Diambil',
      timeLabel: '09:40',
      amount: 39000,
      paymentStatus: 'Belum Lunas',
      paymentMethod: 'Bayar di Kasir',
      periodKey: 'Hari Ini',
      dateIn: '1 Des 2026 • 09:40',
      estimatedDone: '2 Des 2026 • 15:00',
      notes: 'Lipat rapi, konfirmasi WA sebelum ambil.',
      items: [
        AdminTransactionServiceItem(
          name: 'Cuci Express 6 Jam',
          unitLabel: '2,6 kg × Rp 15.000 / kg',
          subtotal: 39000,
        ),
      ],
    ),
    ReportTransactionItem(
      code: 'KW-2046',
      customerName: 'Dewi Anggraini',
      phone: '0856-9012-3345',
      status: 'Selesai',
      timeLabel: '08:55',
      amount: 30000,
      paymentStatus: 'Lunas',
      paymentMethod: 'QRIS',
      periodKey: 'Hari Ini',
      dateIn: '1 Des 2026 • 08:55',
      estimatedDone: '1 Des 2026 • 18:00',
      notes: 'Sudah diambil pelanggan.',
      items: [
        AdminTransactionServiceItem(
          name: 'Setrika Saja',
          unitLabel: '6 kg × Rp 5.000 / kg',
          subtotal: 30000,
        ),
      ],
    ),
    ReportTransactionItem(
      code: 'KW-2045',
      customerName: 'Hendra Wijaya',
      phone: '0811-7745-2210',
      status: 'Siap Diambil',
      timeLabel: '08:20',
      amount: 75000,
      paymentStatus: 'Belum Lunas',
      paymentMethod: 'Transfer',
      periodKey: 'Hari Ini',
      dateIn: '1 Des 2026 • 08:20',
      estimatedDone: '3 Des 2026 • 16:00',
      notes: '2 bedcover besar + setrika.',
      items: [
        AdminTransactionServiceItem(
          name: 'Cuci Bedcover Besar',
          unitLabel: '2 pcs × Rp 35.000 / pcs',
          subtotal: 70000,
        ),
        AdminTransactionServiceItem(
          name: 'Setrika Saja',
          unitLabel: '1 kg × Rp 5.000 / kg',
          subtotal: 5000,
        ),
      ],
    ),
    ReportTransactionItem(
      code: 'KW-2039',
      customerName: 'Nadia Maharani',
      phone: '0878-5510-9921',
      status: 'Selesai',
      timeLabel: 'Kemarin',
      amount: 120000,
      paymentStatus: 'Lunas',
      paymentMethod: 'QRIS',
      periodKey: 'Minggu Ini',
      dateIn: '30 Nov 2026 • 14:10',
      estimatedDone: '1 Des 2026 • 17:00',
      notes: 'Paket mingguan keluarga.',
      items: [
        AdminTransactionServiceItem(
          name: 'Cuci Komplit Reguler',
          unitLabel: '15 kg × Rp 8.000 / kg',
          subtotal: 120000,
        ),
      ],
    ),
    ReportTransactionItem(
      code: 'KW-2012',
      customerName: 'Rina Kartika',
      phone: '0812-3456-7890',
      status: 'Selesai',
      timeLabel: '20 Nov',
      amount: 245000,
      paymentStatus: 'Lunas',
      paymentMethod: 'Transfer',
      periodKey: 'Bulan Ini',
      dateIn: '20 Nov 2026 • 11:00',
      estimatedDone: '22 Nov 2026 • 17:00',
      notes: 'Rekap bulanan member.',
      items: [
        AdminTransactionServiceItem(
          name: 'Cuci Jas & Kebaya',
          unitLabel: '9,8 setara pcs',
          subtotal: 245000,
        ),
      ],
    ),
  ];

  List<ReportTransactionItem> get _filteredTransactions {
    return _transactions.where((item) {
      final matchesPeriod = switch (_selectedPeriod) {
        'Hari Ini' => item.periodKey == 'Hari Ini',
        'Minggu Ini' =>
          item.periodKey == 'Hari Ini' || item.periodKey == 'Minggu Ini',
        'Bulan Ini' || 'Custom' => true,
        _ => true,
      };

      final matchesStatus =
          _selectedStatus == 'Semua Status' || item.status == _selectedStatus;

      final matchesPayment =
          _selectedPayment == 'Semua' || item.paymentStatus == _selectedPayment;

      return matchesPeriod && matchesStatus && matchesPayment;
    }).toList();
  }

  int get _totalRevenue {
    final items = _filteredTransactions;
    if (_selectedPeriod == 'Hari Ini' &&
        _selectedStatus == 'Semua Status' &&
        _selectedPayment == 'Semua') {
      return 1485000;
    }
    return items.fold(0, (sum, item) => sum + item.amount);
  }

  int get _paidCount {
    final items = _filteredTransactions;
    if (_selectedPeriod == 'Hari Ini' &&
        _selectedStatus == 'Semua Status' &&
        _selectedPayment == 'Semua') {
      return 23;
    }
    return items.where((item) => item.paymentStatus == 'Lunas').length;
  }

  int get _unpaidCount {
    final items = _filteredTransactions;
    if (_selectedPeriod == 'Hari Ini' &&
        _selectedStatus == 'Semua Status' &&
        _selectedPayment == 'Semua') {
      return 5;
    }
    return items.where((item) => item.paymentStatus == 'Belum Lunas').length;
  }

  String get _periodSubtitle {
    switch (_selectedPeriod) {
      case 'Hari Ini':
        return 'Periode: Hari Ini (1 Des 2026)';
      case 'Minggu Ini':
        return 'Periode: Minggu Ini (25 Nov – 1 Des 2026)';
      case 'Bulan Ini':
        return 'Periode: Bulan Ini (Desember 2026)';
      case 'Custom':
        return 'Periode: Custom ($_customRangeLabel)';
      default:
        return 'Periode: Hari Ini (1 Des 2026)';
    }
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

  Future<void> _onPeriodTap(String period) async {
    if (period == 'Custom') {
      final picked = await showDateRangePicker(
        context: context,
        firstDate: DateTime(2025, 1, 1),
        lastDate: DateTime(2027, 12, 31),
        initialDateRange: DateTimeRange(
          start: DateTime(2026, 12, 1),
          end: DateTime(2026, 12, 7),
        ),
      );
      if (!mounted) return;
      if (picked != null) {
        setState(() {
          _selectedPeriod = 'Custom';
          _customRangeLabel =
              '${picked.start.day}/${picked.start.month} – ${picked.end.day}/${picked.end.month}/${picked.end.year}';
        });
      }
      return;
    }

    setState(() => _selectedPeriod = period);
  }

  void _openExportSheet() {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Cetak / Ekspor Laporan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$_periodSubtitle • ${_formatRupiah(_totalRevenue)}',
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF4B5563),
                ),
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFCDE2FF),
                  child: Icon(
                    Icons.picture_as_pdf_outlined,
                    color: Color(0xFF1E3A8A),
                  ),
                ),
                title: const Text('Ekspor PDF'),
                subtitle: const Text('Siap cetak ringkasan transaksi & kas'),
                onTap: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Laporan PDF disiapkan.')),
                  );
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFCFFAF1),
                  child: Icon(
                    Icons.table_chart_outlined,
                    color: Color(0xFF065F46),
                  ),
                ),
                title: const Text('Ekspor CSV / Excel'),
                subtitle: const Text('Unduh rincian baris transaksi'),
                onTap: () {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('File CSV siap diunduh.')),
                  );
                },
              ),
            ],
          ),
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
    final filtered = _filteredTransactions;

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
                        _buildPeriodChips(),
                        const SizedBox(height: 16),
                        _buildFilterDropdowns(),
                        const SizedBox(height: 16),
                        _buildTotalRevenueCard(),
                        const SizedBox(height: 14),
                        _buildPaymentSummaryRow(),
                        const SizedBox(height: 16),
                        _buildExportButton(),
                        const SizedBox(height: 22),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Ringkasan Transaksi',
                              style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF111827),
                              ),
                            ),
                            Text(
                              '${filtered.length} ditampilkan',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF4B5563),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (filtered.isEmpty)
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
                              'Tidak ada transaksi yang sesuai filter.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF6B7280)),
                            ),
                          )
                        else
                          ...filtered.map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _ReportTransactionCard(
                                item: item,
                                formattedAmount: _formatRupiah(item.amount),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          AdminTransactionDetailScreen(
                                            data: item.toDetailData(),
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
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(color: Color(0xFFCDE2FF)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Laporan Transaksi & Pendapatan',
            style: TextStyle(
              fontSize: 19.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _periodSubtitle,
            style: const TextStyle(fontSize: 13, color: Color(0xFF374151)),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _periods.map((period) {
          final isSelected = _selectedPeriod == period;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => _onPeriodTap(period),
              borderRadius: BorderRadius.circular(24),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFCDE2FF)
                      : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF9AC5FF)
                        : const Color(0xFFDDE3EC),
                  ),
                ),
                child: Text(
                  period,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: const Color(0xFF111827),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFilterDropdowns() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Status Cucian',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 6),
              _DropdownBox(
                value: _selectedStatus,
                items: _statusOptions,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedStatus = val);
                },
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pembayaran',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 6),
              _DropdownBox(
                value: _selectedPayment,
                items: _paymentOptions,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedPayment = val);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTotalRevenueCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFEDE9FE).withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFDDD6FE)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Pendapatan',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF374151),
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    _formatRupiah(_totalRevenue),
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF111827),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.account_balance_wallet_outlined,
              color: Color(0xFF1F2937),
              size: 26,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSummaryRow() {
    return Row(
      children: [
        Expanded(
          child: Container(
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Transaksi Lunas',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF374151),
                      ),
                    ),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Color(0xFFCFFAF1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 18,
                        color: Color(0xFF065F46),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '$_paidCount',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Belum Lunas',
                      style: TextStyle(
                        fontSize: 13.5,
                        color: Color(0xFF374151),
                      ),
                    ),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFEBD6),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.schedule_rounded,
                        size: 18,
                        color: Color(0xFF9A3412),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '$_unpaidCount',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF111827),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExportButton() {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        onPressed: _openExportSheet,
        icon: const Icon(Icons.print_outlined, size: 20),
        label: const Text(
          'Cetak / Ekspor Laporan',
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

class _DropdownBox extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownBox({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDDE3EC)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
          items: items
              .map(
                (entry) => DropdownMenuItem<String>(
                  value: entry,
                  child: Text(entry, overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _ReportTransactionCard extends StatelessWidget {
  final ReportTransactionItem item;
  final String formattedAmount;
  final VoidCallback onTap;

  const _ReportTransactionCard({
    required this.item,
    required this.formattedAmount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPaid = item.paymentStatus == 'Lunas';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFDDE3EC)),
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
                      Flexible(
                        child: Text(
                          item.customerName,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.code,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${item.status} • ${item.timeLabel}',
                    style: const TextStyle(
                      fontSize: 13.5,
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
                  formattedAmount,
                  style: const TextStyle(
                    fontSize: 15.5,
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
                    color: isPaid
                        ? const Color(0xFFCFFAF1)
                        : const Color(0xFFFFEBD6),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    item.paymentStatus,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: isPaid
                          ? const Color(0xFF065F46)
                          : const Color(0xFF9A3412),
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
