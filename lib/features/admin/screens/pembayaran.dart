import 'package:flutter/material.dart';

class AdminPaymentScreen extends StatefulWidget {
  final VoidCallback? onPaymentConfirmed;

  const AdminPaymentScreen({super.key, this.onPaymentConfirmed});

  @override
  State<AdminPaymentScreen> createState() => _AdminPaymentScreenState();
}

class _AdminPaymentScreenState extends State<AdminPaymentScreen> {
  final List<_UnpaidTransaction> _transactions = [
    _UnpaidTransaction(
      code: 'KW-2049',
      customerName: 'Rina Kartika',
      phone: '0812-3456-7890',
      items: [
        _TagihanItem(label: 'Cuci Komplit Reguler (4,5 kg)', amount: 36000),
        _TagihanItem(label: 'Cuci Bedcover Besar (1 pcs)', amount: 35000),
      ],
      isPaid: false,
    ),
    _UnpaidTransaction(
      code: 'KW-2050',
      customerName: 'Budi Santoso',
      phone: '0813-9876-5432',
      items: [_TagihanItem(label: 'Cuci Express (3 kg)', amount: 39000)],
      isPaid: false,
    ),
    _UnpaidTransaction(
      code: 'KW-2051',
      customerName: 'Dewi Lestari',
      phone: '0856-1122-3344',
      items: [_TagihanItem(label: 'Setrika Saja (5 kg)', amount: 30000)],
      isPaid: false,
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  late final TextEditingController _phoneController;
  late final TextEditingController _nominalController;

  String _selectedCode = 'KW-2049';
  String _paymentMethod = 'Tunai';

  @override
  void initState() {
    super.initState();
    final initial = _currentTransaction;
    _phoneController = TextEditingController(text: initial.phone);
    _nominalController = TextEditingController(text: initial.total.toString());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _phoneController.dispose();
    _nominalController.dispose();
    super.dispose();
  }

  _UnpaidTransaction get _currentTransaction {
    return _transactions.firstWhere(
      (t) => t.code == _selectedCode,
      orElse: () => _transactions.first,
    );
  }

  List<_UnpaidTransaction> get _filteredTransactions {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) return _transactions;
    final matches = _transactions.where((t) {
      return t.customerName.toLowerCase().contains(q) ||
          t.code.toLowerCase().contains(q);
    }).toList();
    return matches.isEmpty ? _transactions : matches;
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

  void _selectTransaction(String code) {
    final target = _transactions.firstWhere(
      (t) => t.code == code,
      orElse: () => _transactions.first,
    );
    setState(() {
      _selectedCode = target.code;
      _phoneController.text = target.phone;
      _nominalController.text = target.total.toString();
    });
  }

  void _handleSearchChanged(String value) {
    final q = value.trim().toLowerCase();
    if (q.isEmpty) {
      setState(() {});
      return;
    }
    final match = _transactions.where((t) {
      return t.customerName.toLowerCase().contains(q) ||
          t.code.toLowerCase().contains(q);
    }).toList();
    if (match.isNotEmpty && match.first.code != _selectedCode) {
      _selectTransaction(match.first.code);
    } else {
      setState(() {});
    }
  }

  void _confirmPayment() {
    final tx = _currentTransaction;
    final paidAmount =
        int.tryParse(
          _nominalController.text.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;

    if (paidAmount < tx.total) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Nominal bayar kurang dari total tagihan (${_formatRupiah(tx.total)}).',
          ),
        ),
      );
      return;
    }

    final change = paidAmount - tx.total;
    setState(() {
      tx.isPaid = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          change > 0
              ? 'Pembayaran ${tx.code} ($_paymentMethod) lunas. Kembalian: ${_formatRupiah(change)}.'
              : 'Pembayaran ${tx.code} ($_paymentMethod) lunas.',
        ),
      ),
    );
    widget.onPaymentConfirmed?.call();
  }

  @override
  Widget build(BuildContext context) {
    final tx = _currentTransaction;
    final dropdownItems = _filteredTransactions;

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
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSearchField(),
                        const SizedBox(height: 18),
                        _buildCustomerDropdown(dropdownItems),
                        const SizedBox(height: 14),
                        _buildPhoneField(),
                        const SizedBox(height: 22),
                        _buildInvoiceCard(tx),
                        const SizedBox(height: 22),
                        _buildPaymentSection(),
                      ],
                    ),
                  ),
                ),
                _buildBottomConfirmBar(tx),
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
                color: const Color(0xFF9AC5FF).withValues(alpha: 0.7),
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
                  'Pembayaran',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Pelunasan transaksi Belum Lunas',
                  style: TextStyle(fontSize: 12, color: Color(0xFF4B5563)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: _handleSearchChanged,
      decoration: InputDecoration(
        hintText: 'Cari nama pelanggan atau no. nota (KW-...)',
        hintStyle: const TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
        prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFF374151)),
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
    );
  }

  Widget _buildCustomerDropdown(List<_UnpaidTransaction> items) {
    final safeValue = items.any((e) => e.code == _selectedCode)
        ? _selectedCode
        : items.first.code;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Nama Pelanggan',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFDDE3EC)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: safeValue,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              items: items
                  .map(
                    (t) => DropdownMenuItem(
                      value: t.code,
                      child: Text(
                        t.customerName,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) _selectTransaction(value);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'No. Telepon / WhatsApp',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1F2937),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _phoneController,
          readOnly: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFE9EEF5),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInvoiceCard(_UnpaidTransaction tx) {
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
                color: Color(0xFF111827),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: tx.isPaid
                    ? const Color(0xFFCFFAF1)
                    : const Color(0xFFFFEBD6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                tx.isPaid ? 'Lunas' : 'Belum Lunas',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: tx.isPaid
                      ? const Color(0xFF065F46)
                      : const Color(0xFF9A3412),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tx.customerName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF111827),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tx.phone,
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
                      tx.code,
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
              const SizedBox(height: 14),
              ...tx.items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.label,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF374151),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _formatRupiah(item.amount),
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
              const SizedBox(height: 6),
              const Divider(height: 1, color: Color(0xFFE2E8F0)),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Tagihan',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF111827),
                    ),
                  ),
                  Text(
                    _formatRupiah(tx.total),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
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

  Widget _buildPaymentSection() {
    const methods = ['Tunai', 'QRIS', 'Transfer'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pembayaran',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Metode Pembayaran',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: methods.map((method) {
            final selected = _paymentMethod == method;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: method == methods.last ? 0 : 8),
                child: InkWell(
                  onTap: () => setState(() => _paymentMethod = method),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(
                      color: selected ? const Color(0xFFEDE9FE) : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected
                            ? const Color(0xFFC4B5FD)
                            : const Color(0xFFDDE3EC),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      method,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: selected
                            ? const Color(0xFF1F2937)
                            : const Color(0xFF374151),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 14),
        const Text(
          'Nominal Bayar',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _nominalController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            prefixText: 'Rp  ',
            prefixStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF374151),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomConfirmBar(_UnpaidTransaction tx) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: SizedBox(
        width: double.infinity,
        child: FilledButton.icon(
          onPressed: tx.isPaid ? null : _confirmPayment,
          icon: const Icon(Icons.check_circle_outline_rounded),
          label: Text(
            tx.isPaid ? 'Sudah Lunas' : 'Konfirmasi Pembayaran',
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFCDE2FF),
            foregroundColor: const Color(0xFF1F2937),
            disabledBackgroundColor: const Color(0xFFCFFAF1),
            disabledForegroundColor: const Color(0xFF065F46),
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
    );
  }
}

class _TagihanItem {
  final String label;
  final int amount;

  const _TagihanItem({required this.label, required this.amount});
}

class _UnpaidTransaction {
  final String code;
  final String customerName;
  final String phone;
  final List<_TagihanItem> items;
  bool isPaid;

  _UnpaidTransaction({
    required this.code,
    required this.customerName,
    required this.phone,
    required this.items,
    this.isPaid = false,
  });

  int get total => items.fold(0, (sum, item) => sum + item.amount);
}
