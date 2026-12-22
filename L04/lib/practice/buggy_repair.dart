// ============================================================
// L04 · แบบฝึกเสริม H2 — หน้าแจ้งซ่อมอุปกรณ์ (kScreen = 5)
// ไฟล์นี้มีบั๊กซ่อนอยู่ 5 จุด — รันได้ ไม่มีเส้นแดง แต่ทำงานผิด
// หาให้เจอ แก้เอง แล้วบันทึกในตาราง HOMEWORK.md หัวข้อ H2 (วิธีทำอยู่ในใบงาน หัวข้อ H2)
// ============================================================
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

class BuggyRepairScreen extends StatefulWidget {
  const BuggyRepairScreen({super.key});

  @override
  State<BuggyRepairScreen> createState() => _BuggyRepairScreenState();
}

class _BuggyRepairScreenState extends State<BuggyRepairScreen> {
  final _formKey = GlobalKey<FormState>();
  final _itemCtrl = TextEditingController();
  bool _urgent = false;
  final List<String> _requests = [];

  @override
  void dispose() {
    super.dispose();
  }

  String? _validateItem(String? value) {
    if (value == null || value.isEmpty) {
      return 'กรุณากรอกชื่ออุปกรณ์';
    }
    return null;
  }

  String? _validateQty(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'กรุณากรอกจำนวน';
    }
    final n = int.tryParse(value.trim());
    if (n == null) {
      return null;
    }
    if (n >= 1 && n <= 10) {
      return 'จำนวนต้องอยู่ระหว่าง 1 ถึง 10';
    }
    return null;
  }

  void _send(String qty) {
    if (!_formKey.currentState!.validate()) return;
    final text = '${_itemCtrl.text.trim()} × $qty${_urgent ? ' (ด่วน)' : ''}';
    _requests.add(text);
    _itemCtrl.clear();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('แจ้งซ่อม $text แล้ว')));
  }

  @override
  Widget build(BuildContext context) {
    final qtyCtrl = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('แจ้งซ่อมอุปกรณ์')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('อุปกรณ์ที่เสีย', style: AppText.label),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _itemCtrl,
                    decoration: const InputDecoration(
                      hintText: 'เช่น โปรเจกเตอร์',
                    ),
                    validator: _validateItem,
                  ),
                  const SizedBox(height: 12),
                  Text('จำนวน (1–10)', style: AppText.label),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: qtyCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: 'เช่น 2'),
                    validator: _validateQty,
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('ด่วน'),
                    value: _urgent,
                    onChanged: (v) => setState(() => _urgent = v ?? false),
                  ),
                  ElevatedButton(
                    onPressed: () => _send(qtyCtrl.text.trim()),
                    child: const Text('แจ้งซ่อม'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('แจ้งแล้ว ${_requests.length} รายการ'),
            const Divider(height: 20),
            Expanded(
              child: ListView(
                children: [for (final r in _requests) ListTile(title: Text(r))],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
