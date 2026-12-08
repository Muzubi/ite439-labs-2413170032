// ============================================================
// L03 · รอบที่ 1 — หน้าฝึก พิมพ์ตามอาจารย์ (ไม่คิดคะแนน)
// ============================================================
// ไฟล์เดียวตลอดหน้าฝึก: ทำตามสไลด์ทีละขั้น (ขั้น 1–6 หน้า 11–30) โค้ดจะโตขึ้นเรื่อยๆ ในไฟล์นี้
// ทุกครั้งที่แก้: Ctrl + S แล้วพิมพ์ r ใน terminal ที่รันแอป (hot reload)
// ตามไม่ทัน: ก๊อปโค้ดจาก lib/practice/steps/step1.dart … step6.dart มาวางทับไฟล์นี้
import 'package:material_ui/material_ui.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 80,
                height: 80,
                color: Colors.red,
                padding: const EdgeInsets.all(16),
                //margin: const EdgeInsets.all(24),
                child: const Text('MR'),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Nonnathee Phromdum', textAlign: TextAlign.center),
            const Text('ITE 439 Sec 2', textAlign: TextAlign.center),
            Container(
              width: 300,
              color: Colors.black12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(width: 60, height: 60, color: Colors.teal),
                  Container(width: 60, height: 60, color: Colors.orange),
                  Container(width: 60, height: 60, color: Colors.green),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.meeting_room, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'ชื่อห้องที่ยาวมากๆ ' * 4,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ), // * 4 = ซ ้า 4 รอบ ให้ยาวจนล้น
                const Text('ว่าง'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
