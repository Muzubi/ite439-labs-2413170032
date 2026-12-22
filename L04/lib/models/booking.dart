// L04 · ข้อมูลการจอง 1 รายการ (แบบฝึกเสริม H1) — ให้มาแล้ว ไม่ต้องแก้
class Booking {
  final String name; // ชื่อผู้จอง
  final int people; // จำนวนผู้เข้าร่วม
  final int hours; // จำนวนชั่วโมง
  final bool online; // ขออุปกรณ์ประชุมออนไลน์หรือไม่
  final double total; // ยอดรวม (บาท)

  const Booking({
    required this.name,
    required this.people,
    required this.hours,
    required this.online,
    required this.total,
  });
}
