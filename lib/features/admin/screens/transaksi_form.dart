import 'package:flutter/material.dart';

class AdminInputTransactionScreen extends StatefulWidget {
  final String notaCode;
  final String cashierName;
  final VoidCallback? onSaved;

  const AdminInputTransactionScreen({
    super.key,
    this.notaCode = 'KW-2049',
    this.cashierName = 'Sari W.',
    this.onSaved,
  });

  @override
  State<AdminInputTransactionScreen> createState() =>
      _AdminInputTransactionScreenState();
}

class _AdminInputTransactionScreenState
    extends State<AdminInputTransactionScreen> {
  final Map<String, String> _customers = const {
    'Rina Kartika': '0812-3456-7890',
    'Budi Santoso': '0813-9876-5432',
    'Dewi Lestari': '0856-1122-3344',
  };

  final Map<String, _ServiceCatalogItem> _services = const {
    'Cuci Komplit Reguler (kg)': _ServiceCatalogItem(
      name: 'Cuci Komplit Reguler (kg)',
      unit: 'kg',
      pricePerUnit: 8000,
    ),
    'Cuci Express (kg)': _ServiceCatalogItem(
      name: 'Cuci Express (kg)',
      unit: 'kg',
      pricePerUnit: 13000,
    ),
    'Cuci Bedcover Besar (pcs)': _ServiceCatalogItem(
      name: 'Cuci Bedcover Besar (pcs)',
      unit: 'pcs',
      pricePerUnit: 35000,
    ),
    'Setrika Saja (kg)': _ServiceCatalogItem(
      name: 'Setrika Saja (kg)',
      unit: 'kg',
      pricePerUnit: 6000,
    ),
  };

  late String _selectedCustomer;
  late final TextEditingController _phoneController;
  late final TextEditingController _noteController;

  final List<_TransactionItemRow> _items = [
    _TransactionItemRow(
      serviceName: 'Cuci Komplit Reguler (kg)',
      qtyText: '4.5',
    ),
    _TransactionItemRow(serviceName: 'Cuci Bedcover Besar (pcs)', qtyText: '1'),
  ];

  DateTime _estimatedFinish = DateTime(2026, 12, 4, 17, 0);
  String _paymentMethod = 'Tunai';
  bool _isPaid = true;

  @override
  void initState() {
    super.initState();
    _selectedCustomer = 'Rina Kartika';
    _phoneController = TextEditingController(
      text: _customers[_selectedCustomer] ?? '',
    );
    _noteController = TextEditingController();
  }

  @override
  void dispose() {
    for (final item in _items) {
      item.controller.dispose();
    }
    _phoneController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  int get _totalPrice {
    var total = 0;
    for (final item in _items) {
      final service = _services[item.serviceName];
      if (service == null) continue;
      final qty =
          double.tryParse(item.controller.text.replaceAll(',', '.')) ?? 0;
      total += (qty * service.pricePerUnit).round();
    }
    return total;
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

  String _formatEstimatedDate(DateTime dt) {
    const days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    final dayName = days[dt.weekday - 1];
    final monthName = months[dt.month - 1];
    final hour = dt.hour.toString().padLeft(2, '0');
    final minute = dt.minute.toString().padLeft(2, '0');
    return '$dayName, ${dt.day} $monthName • $hour:$minute';
  }

  void _addServiceItem() {
    setState(() {
      _items.add(
        _TransactionItemRow(
          serviceName: 'Cuci Komplit Reguler (kg)',
          qtyText: '1',
        ),
      );
    });
  }

  void _removeServiceItem(int index) {
    if (_items.length <= 1) return;
    setState(() {
      final removed = _items.removeAt(index);
      removed.controller.dispose();
    });
  }

  Future<void> _pickEstimatedDateTime() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _estimatedFinish,
      firstDate: DateTime(2026, 1, 1),
      lastDate: DateTime(2028, 12, 31),
    );
    if (pickedDate == null || !mounted) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_estimatedFinish),
    );
    if (pickedTime == null || !mounted) return;

    setState(() {
      _estimatedFinish = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  Future<void> _showAddCustomerDialog() async {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Pelanggan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Nama Pelanggan'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'No. Telepon / WhatsApp',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (created == true && nameCtrl.text.trim().isNotEmpty && mounted) {
      setState(() {
        _selectedCustomer = nameCtrl.text.trim();
        _phoneController.text = phoneCtrl.text.trim();
      });
    }

    nameCtrl.dispose();
    phoneCtrl.dispose();
  }

  void _saveTransaction() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Transaksi ${widget.notaCode} (${_formatRupiah(_totalPrice)}) disimpan lokal.',
        ),
      ),
    );
    widget.onSaved?.call();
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
                        _buildCustomerSection(),
                        const SizedBox(height: 22),
                        _buildServicesSection(),
                        const SizedBox(height: 22),
                        _buildEstimateAndNoteSection(),
                        const SizedBox(height: 22),
                        _buildPaymentSection(),
                      ],
                    ),
                  ),
                ),
                _buildBottomSubmitBar(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Input Transaksi',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Nota:${widget.notaCode} • Kasir: ${widget.cashierName}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF4B5563),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerSection() {
    final options = <String>{..._customers.keys, _selectedCustomer}.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Pelanggan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
            InkWell(
              onTap: _showAddCustomerDialog,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFCDE2FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.person_add_alt_1_outlined,
                      size: 15,
                      color: Color(0xFF1F2937),
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Tambah Baru',
                      style: TextStyle(
                        fontSize: 12,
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
        const SizedBox(height: 12),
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
              value: _selectedCustomer,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              items: options
                  .map(
                    (name) => DropdownMenuItem(
                      value: name,
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _selectedCustomer = value;
                  if (_customers.containsKey(value)) {
                    _phoneController.text = _customers[value]!;
                  }
                });
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'No. Telepon / WhatsApp',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            filled: true,
            fillColor: const Color(0xFFE9EEF5),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: Color(0xFFDDE3EC)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildServicesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Layanan Cucian',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
              ),
            ),
            InkWell(
              onTap: _addServiceItem,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFCDE2FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.add_rounded, size: 16, color: Color(0xFF1F2937)),
                    SizedBox(width: 4),
                    Text(
                      'Tambah Layanan',
                      style: TextStyle(
                        fontSize: 12,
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
        const SizedBox(height: 12),
        ...List.generate(_items.length, (index) {
          final item = _items[index];
          final service = _services[item.serviceName] ?? _services.values.first;
          final qty =
              double.tryParse(item.controller.text.replaceAll(',', '.')) ?? 0;
          final subtotal = (qty * service.pricePerUnit).round();

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Item #${index + 1}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF374151),
                      ),
                    ),
                    if (_items.length > 1)
                      InkWell(
                        onTap: () => _removeServiceItem(index),
                        child: const Text(
                          'Hapus',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFEF4444),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFDDE3EC)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: item.serviceName,
                      isExpanded: true,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded),
                      items: _services.keys
                          .map(
                            (key) => DropdownMenuItem(
                              value: key,
                              child: Text(
                                key,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF1F2937),
                                ),
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() => item.serviceName = value);
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Jumlah (${service.unit})',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF4B5563),
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: item.controller,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              suffixText: service.unit,
                              filled: true,
                              fillColor: const Color(0xFFF8FAFC),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(
                                  color: Color(0xFFDDE3EC),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(14),
                                borderSide: const BorderSide(
                                  color: Color(0xFFDDE3EC),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${_formatRupiah(service.pricePerUnit)} / ${service.unit}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF4B5563),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatRupiah(subtotal),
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
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildEstimateAndNoteSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Estimasi & Catatan',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF111827),
          ),
        ),
        const SizedBox(height: 12),
        InkWell(
          onTap: _pickEstimatedDateTime,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.event_available_outlined,
                  color: Color(0xFF374151),
                  size: 20,
                ),
                const SizedBox(width: 10),
                const Text(
                  'Estimasi Selesai',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const Spacer(),
                Text(
                  _formatEstimatedDate(_estimatedFinish),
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
        const SizedBox(height: 14),
        const Text(
          'Catatan Cucian',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _noteController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText:
                'Contoh: Pisahkan pakaian putih, gunakan pewangi lembut...',
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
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
            fontWeight: FontWeight.w600,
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
          'Status Pembayaran',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => setState(() => _isPaid = true),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    color: _isPaid ? const Color(0xFFCFFAF1) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _isPaid
                          ? const Color(0xFF6EE7B7)
                          : const Color(0xFFDDE3EC),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Lunas',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: _isPaid
                          ? const Color(0xFF065F46)
                          : const Color(0xFF374151),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: InkWell(
                onTap: () => setState(() => _isPaid = false),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(
                    color: !_isPaid ? const Color(0xFFFFEBD6) : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: !_isPaid
                          ? const Color(0xFFFDBA74)
                          : const Color(0xFFDDE3EC),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Belum Lunas',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: !_isPaid
                          ? const Color(0xFF9A3412)
                          : const Color(0xFF374151),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomSubmitBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Harga',
                style: TextStyle(fontSize: 14, color: Color(0xFF4B5563)),
              ),
              Text(
                _formatRupiah(_totalPrice),
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _saveTransaction,
              icon: const Icon(Icons.check_circle_outline_rounded),
              label: const Text(
                'Simpan Transaksi',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFCDE2FF),
                foregroundColor: const Color(0xFF1F2937),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCatalogItem {
  final String name;
  final String unit;
  final int pricePerUnit;

  const _ServiceCatalogItem({
    required this.name,
    required this.unit,
    required this.pricePerUnit,
  });
}

class _TransactionItemRow {
  String serviceName;
  final TextEditingController controller;

  _TransactionItemRow({required this.serviceName, required String qtyText})
    : controller = TextEditingController(text: qtyText);
}
