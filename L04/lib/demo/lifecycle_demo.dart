// ============================================================
// L04 · demo/lifecycle_demo.dart — ดูวงจรชีวิตของ State ด้วยตาตัวเอง
// ============================================================
// ไฟล์นี้สมบูรณ์แล้ว ไม่ต้องแก้ · ใช้ดูพร้อมกันในคาบ (รอบที่ 2)
//
// วิธีใช้: lib/main.dart ตั้ง  const int kScreen = 3;  › กด R (hot restart)
//          แล้ว "เปิด Debug Console ไว้ข้างๆ" — พระเอกของหน้านี้อยู่ใน console
//
// สิ่งที่ให้ลองทำตามในคาบ (ตามสไลด์):
//   1) กด +1 หลายๆ ครั้ง   → console ขึ้น build ซ้ำ แต่ initState "ไม่ถูกเรียกซ้ำ"
//   2) กดซ่อนนาฬิกา        → console ขึ้น dispose ของนาฬิกา — ของที่หายจากจอจะถูกเก็บกวาด
//   3) กดแสดงนาฬิกาอีกรอบ → initState ของนาฬิกาเริ่มใหม่ เวลานับจากศูนย์
//   4) ถามตัวเอง: ถ้านาฬิกา "ไม่หยุด timer ใน dispose" จะเกิดอะไรขึ้นเมื่อซ่อนมัน

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

class LifecycleDemo extends StatefulWidget {
  const LifecycleDemo({super.key});

  @override
  State<LifecycleDemo> createState() => _LifecycleDemoState();
}

class _LifecycleDemoState extends State<LifecycleDemo> {
  int _count = 0;
  bool _showClock = true;

  @override
  void initState() {
    super.initState();
    debugPrint('[หน้า Demo] initState — ถูกเรียกครั้งเดียวตอนหน้าเกิด');
  }

  @override
  void dispose() {
    debugPrint('[หน้า Demo] dispose — หน้ากำลังถูกถอดทิ้ง');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('[หน้า Demo] build — วาดหน้าจอ (ครั้งที่เปลี่ยนตาม setState)');

    return Scaffold(
      appBar: AppBar(title: const Text('Lifecycle Demo')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'เปิด Debug Console แล้วกดปุ่มข้างล่างทีละปุ่ม',
              style: AppText.subtitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              'กดไปแล้ว $_count ครั้ง',
              style: AppText.title,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => setState(() => _count++),
              child: const Text('+1 (เรียก setState)'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () {
                // ตั้งใจเขียนผิดให้ดู: แก้ค่าแต่ "ไม่เรียก setState"
                _count++;
                debugPrint('เพิ่มค่าเป็น $_count แล้วนะ แต่จอไม่รู้เรื่องด้วย');
              },
              child: const Text('+1 แบบไม่เรียก setState (จอไม่เปลี่ยน)'),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => setState(() => _showClock = !_showClock),
              child: Text(_showClock ? 'ซ่อนนาฬิกา (ดู dispose)' : 'แสดงนาฬิกา (ดู initState)'),
            ),
            const SizedBox(height: 16),
            if (_showClock) const _TickingClock(),
          ],
        ),
      ),
    );
  }
}

// นาฬิกาเดินทุกวินาที — ตัวอย่างของ State ที่ "ต้องเก็บกวาดตัวเองใน dispose"
class _TickingClock extends StatefulWidget {
  const _TickingClock();

  @override
  State<_TickingClock> createState() => _TickingClockState();
}

class _TickingClockState extends State<_TickingClock> {
  Timer? _timer;
  int _seconds = 0;

  @override
  void initState() {
    super.initState();
    debugPrint('  [นาฬิกา] initState — เริ่มจับเวลา');
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      // ถ้า widget ถูกถอดไปแล้ว ห้ามเรียก setState — บรรทัดนี้จะได้เจออีกครั้งตอน showDialog
      if (!mounted) return;
      setState(() => _seconds++);
    });
  }

  @override
  void dispose() {
    debugPrint('  [นาฬิกา] dispose — หยุด timer ก่อนถูกถอดทิ้ง');
    _timer?.cancel(); // ลืมบรรทัดนี้ = timer เดินต่อทั้งที่จอไม่อยู่แล้ว (memory leak)
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'นาฬิกาเดินมาแล้ว $_seconds วินาที',
        style: AppText.label,
        textAlign: TextAlign.center,
      ),
    );
  }
}
