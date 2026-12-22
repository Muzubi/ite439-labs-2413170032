// ============================================================
// L04 · แบบฝึกเสริม H1 — หน้าจองห้องประชุม (kScreen = 4)
// ชื่อ-สกุล: ______________________  รหัสนักศึกษา: ____________
// ============================================================
//
// สเปก ภาพเป้าหมาย และการทดสอบ 6 รายการ อยู่ใน HOMEWORK.md หัวข้อ H1
// และใบงาน ITE439_L04_Exercises หัวข้อ H1
//
// ไฟล์นี้ตั้งใจไม่มีโค้ดตัวอย่าง — เขียนเองทั้งหน้า ใช้สิ่งที่ทำมาแล้วในข้อ 1–5
// เปิดโค้ดของตัวเองในข้อ 2–5 ดูเป็นแนวทางได้ · AI ระดับ AI-1: ถามให้อธิบายได้ ห้ามให้เขียนแทน
// เส้นเหลือง Unused import หายเองเมื่อเริ่มใช้ Booking และ LabeledField

import 'package:material_ui/material_ui.dart';

import '../models/booking.dart';
import '../models/room.dart';
import '../widgets/labeled_field.dart';

// ห้องที่ใช้ในหน้านี้ (ให้มาแล้ว) — ใช้ kBookingRoom.capacity และ kBookingRoom.pricePerHour
// ห้ามพิมพ์ 12 หรือ 150 ลงในโค้ดตรงๆ
const kBookingRoom = Room(
  name: 'ห้องประชุมชั้น 3 (A301)',
  capacity: 12,
  pricePerHour: 150.0,
);

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  @override
  Widget build(BuildContext context) {
    // ลบ body ชั่วคราวนี้ แล้วเขียนหน้าจองห้องตามสเปกใน HOMEWORK.md
    return Scaffold(
      appBar: AppBar(title: const Text('จองห้องประชุม')),
      body: const Center(child: Text('ยังไม่ได้เริ่ม H1')),
    );
  }
}
