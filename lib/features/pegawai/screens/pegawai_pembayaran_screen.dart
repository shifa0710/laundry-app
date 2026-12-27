import 'package:flutter/material.dart';

class PegawaiPembayaranScreen extends StatefulWidget {
  const PegawaiPembayaranScreen({super.key});

  @override
  State<PegawaiPembayaranScreen> createState() =>
      _PegawaiPembayaranScreenState();
}

class _UnpaidBill {
  final String code;
  final String customerName;
  final String phone;
  final List<({String name, int amount})> items;
  bool isPaid = false;

  _UnpaidBill({
    required this.code,
    required this.customerName,
    required this.phone,
    required this.items,
  });

  int get totalAmount {
    var sum = 0;
    for (final item in items) {
      sum += item.amount;
    }
    return sum;
  }
}

class _PegawaiPembayaranScreenState extends State<PegawaiPembayaranScreen> {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  late final List<_UnpaidBill> _bills;
  late String _selectedCode;
  String _paymentMethod = 'Tunai';

  @override
  void initState() {
    super.initState();
    _bills = [
      _UnpaidBill(
        code: 'KW-2049',
        customerName: 'Rina Kartika',
        phone: '0812-3456-7890',
        items: [
          (name: 'Cuci Komplit Reguler (4,5 kg)', amount: 36000),
          (name: 'Cuci Bedcover Besar (1 pcs)', amount: 35000),
        ],
      ),
      _UnpaidBill(
        code: 'KW-2050',
        customerName: 'Budi Santoso',
        phone: '0813-9876-5432',
        items: [
          (name: 'Cuci Express (3 kg)', amount: 39000),
        ],
      ),
      _UnpaidBill(
        code: 'KW-2051',
        customerName: 'Dewi Anggraini',
        phone: '0856-1122-3344',
        items: [
          (name: 'Setrika Saja (6 kg)', amount: 30000),
        ],
      ),
    ];
    _selectedCode = _bills.first.code;
    _amountController.text = _bills.first.totalAmount.toString();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  List<_UnpaidBill> get _filteredBills {
    final query = _searchController.text.trim().toLowerCase();
    final unpaid = _bills.where((b) => !b.isPaid).toList();
    if (query.isEmpty) return unpaid;
    return unpaid.where((b) {
      return b.code.toLowerCase().contains(query) ||
          b.customerName.toLowerCase().contains(query);
    }).toList();
  }

  _UnpaidBill? get _activeBill {
    final list = _filteredBills;
    if (list.isEmpty) return null;
    for (final bill in list) {
      if (bill.code == _selectedCode) return bill;
    }
    return list.first;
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

  void _selectBill(_UnpaidBill bill) {
    setState(() {
      _selectedCode = bill.code;
      _amountController.text = bill.totalAmount.toString();
    });
  }

  void _confirmPayment() {
    final bill = _activeBill;
    if (bill == null) return;

    final paidNominal = int.tryParse(
          _amountController.text.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;

    if (paidNominal <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan nominal bayar yang valid.'),
        ),
      );
      return;
    }

    setState(() {
      bill.isPaid = true;
      final remaining = _filteredBills;
      if (remaining.isNotEmpty) {
        _selectedCode = remaining.first.code;
        _amountController.text = remaining.first.totalAmount.toString();
      } else {
        _amountController.text = '0';
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pembayaran ${bill.code} (${_formatRupiah(paidNominal)} • $_paymentMethod) dikonfirmasi.',
        ),
        backgroundColor: const Color(0xFF1F2937),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bill = _activeBill;
    final candidates = _filteredBills;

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
                    _buildSearchField(),
                    const SizedBox(height: 16),
                    _buildCustomerDropdown(candidates, bill),
                    const SizedBox(height: 22),
                    _buildBillDetailSection(bill),
                    const SizedBox(height: 22),
                    _buildPaymentFormSection(),
                  ],
                ),
              ),
            ),
            _buildBottomConfirmBar(bill),
          ],
        ),
      ),
    );
  }

  Widget _buildTopHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      color: const Color(0xFFBFD9FF),
      child: Row(
        children: [
          Material(
            color: const Color(0xFF9AC5FF),
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => Navigator.pop(context),
              child: const SizedBox(
                width: 40,
                height: 40,
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: Color(0xFF1F2937),
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pembayaran',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Pelunasan transaksi Belum Lunas',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF4B5563),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (_) {
        setState(() {
          final next = _activeBill;
          if (next != null) {
            _selectedCode = next.code;
            _amountController.text = next.totalAmount.toString();
          }
        });
      },
      style: const TextStyle(
        fontSize: 13,
        color: Color(0xFF1F2937),
      ),
      decoration: InputDecoration(
        hintText: 'Cari nama pelanggan atau no. nota (KW-...)',
        hintStyle: const TextStyle(
          fontSize: 13,
          color: Color(0xFF6B7280),
        ),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: Color(0xFF6B7280),
          size: 20,
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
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
    );
  }

  Widget _buildCustomerDropdown(
    List<_UnpaidBill> candidates,
    _UnpaidBill? activeBill,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Nama Pelanggan',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: activeBill?.code,
              isExpanded: true,
              hint: const Text(
                'Tidak ada tagihan belum lunas',
                style: TextStyle(fontSize: 13, color: Color(0xFF6B7280)),
              ),
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: Color(0xFF6B7280),
              ),
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF1F2937),
                fontWeight: FontWeight.w500,
              ),
              items: candidates.map((b) {
                return DropdownMenuItem<String>(
                  value: b.code,
                  child: Text(b.customerName),
                );
              }).toList(),
              onChanged: (code) {
                if (code == null) return;
                final found = candidates.firstWhere((b) => b.code == code);
                _selectBill(found);
              },
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'No. Telepon / WhatsApp',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Text(
            activeBill?.phone ?? '-',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF1F2937),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBillDetailSection(_UnpaidBill? bill) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Detail Tagihan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1F2937),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBD6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Belum Lunas',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFB45309),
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
          child: bill == null
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text(
                      'Semua tagihan sudah lunas.',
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
                              bill.customerName,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              bill.phone,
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
                            bill.code,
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
                    const SizedBox(height: 12),
                    ...bill.items.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                item.name,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF374151),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              _formatRupiah(item.amount),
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
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Tagihan',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        Text(
                          _formatRupiah(bill.totalAmount),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildPaymentFormSection() {
    final methods = ['Tunai', 'QRIS', 'Transfer'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pembayaran',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Metode Pembayaran',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(methods.length, (index) {
            final method = methods[index];
            final selected = _paymentMethod == method;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index < methods.length - 1 ? 8 : 0,
                ),
                child: InkWell(
                  onTap: () => setState(() => _paymentMethod = method),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFECE7FF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected
                            ? const Color(0xFFC4B5FD)
                            : const Color(0xFFE5E7EB),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      method,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w600,
                        color: const Color(0xFF1F2937),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
        const Text(
          'Nominal Bayar',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _amountController,
          keyboardType: TextInputType.number,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
          decoration: InputDecoration(
            prefixText: 'Rp  ',
            prefixStyle: const TextStyle(
              fontSize: 13,
              color: Color(0xFF6B7280),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 13,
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
      ],
    );
  }

  Widget _buildBottomConfirmBar(_UnpaidBill? bill) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: SizedBox(
        width: double.infinity,
        height: 46,
        child: ElevatedButton.icon(
          onPressed: bill == null ? null : _confirmPayment,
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
            Icons.check_circle_outline_rounded,
            size: 18,
          ),
          label: const Text(
            'Konfirmasi Pembayaran',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
