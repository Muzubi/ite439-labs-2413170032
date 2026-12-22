// ============================================================
// L04 · main.dart — จุดเริ่มของแอป
// ============================================================
// ไฟล์นี้แก้แค่บรรทัด kScreen บรรทัดเดียว ส่วนอื่นให้มาแล้ว ไม่ต้องแก้
import 'package:material_ui/material_ui.dart';

import 'demo/lifecycle_demo.dart';
import 'practice/buggy_repair.dart';
import 'screens/add_room_screen.dart';
import 'screens/booking_screen.dart';
import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

// เลือกหน้าที่จะแสดง — เปลี่ยนเลข › Ctrl + S › กด R (ตัวใหญ่) ใน terminal ที่รันแอปอยู่ (hot restart)
//   1 = หน้า Login ของสัปดาห์ที่แล้ว (ข้อ 1 · 2 · 4) — screens/login_screen.dart
//   2 = หน้าเพิ่มห้องประชุม (ข้อ 3 · 4 · 5) — screens/add_room_screen.dart
//   3 = Lifecycle Demo ใช้ดูพร้อมกันในคาบ (ไม่ต้องแก้) — demo/lifecycle_demo.dart
//   4 = แบบฝึกเสริม H1 หน้าจองห้อง (เขียนเองทั้งหน้า) — screens/booking_screen.dart
//   5 = แบบฝึกเสริม H2 หน้าแจ้งซ่อม (หาบั๊ก 5 จุด) — practice/buggy_repair.dart
const int kScreen = 1;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Theme ของทั้งแอป — ข้อ 1 ให้ไปเติมใน lib/theme/app_theme.dart
      theme: buildAppTheme(),
      // ให้หน้าจอกว้างไม่เกินมือถือ แม้เปิดใน Chrome จอใหญ่ (ไม่ต้องแก้)
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFE9EDF3),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: child,
          ),
        ),
      ),
      home: switch (kScreen) {
        2 => const AddRoomScreen(),
        3 => const LifecycleDemo(),
        4 => const BookingScreen(),
        5 => const BuggyRepairScreen(),
        _ => const LoginScreen(),
      },
    );
  }
}
