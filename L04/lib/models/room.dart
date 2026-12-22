// ============================================================
// L04 · models/room.dart — ข้อมูลห้องประชุม 1 ห้อง (ให้มาแล้ว ไม่ต้องแก้)
// ============================================================
// สังเกตชนิดข้อมูล: capacity เป็น int · pricePerHour เป็น double
// สองชนิดนี้คือเหตุผลที่ validator ข้อ 4 ต้องใช้ int.tryParse กับ double.tryParse คนละตัว

class Room {
  final String name; // ชื่อห้อง เช่น 'ห้องประชุมชั้น 3 (A301)'
  final int capacity; // จำนวนที่นั่ง
  final double pricePerHour; // ค่าใช้ห้องต่อชั่วโมง (บาท)
  final String note; // หมายเหตุ ไม่บังคับ

  const Room({
    required this.name,
    required this.capacity,
    required this.pricePerHour,
    this.note = '',
  });
}
