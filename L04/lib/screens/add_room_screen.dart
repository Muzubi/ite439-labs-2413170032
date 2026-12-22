// L04 · screens/add_room_screen.dart — หน้าเพิ่มห้องประชุม (ข้อ 3 · 4 · 5)
// ก่อนเริ่ม: main.dart แก้ kScreen = 2 → Ctrl + S → R
import 'package:material_ui/material_ui.dart';

import '../models/room.dart';
import '../widgets/labeled_field.dart';

class AddRoomScreen extends StatefulWidget {
  const AddRoomScreen({super.key});

  @override
  State<AddRoomScreen> createState() => _AddRoomScreenState();
}

class _AddRoomScreenState extends State<AddRoomScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<Room> _rooms = [];

  // TODO 3.1 controller 3 ตัว · 3.5 dispose — พิมพ์ใต้บรรทัดนี้

  // TODO 4.1–4.3 validator ชื่อห้อง · ที่นั่ง · ราคา — พิมพ์ใต้บรรทัดนี้

  // TODO 5.1–5.4 เมธอด _save · 5.6 getter _totalSeats — พิมพ์ใต้บรรทัดนี้

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มห้องประชุม')),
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
                  // TODO 3.2–3.4 ช่องชื่อห้อง · ที่นั่ง · ราคา — พิมพ์ใต้บรรทัดนี้

                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {}, // TODO 5.5
                    child: const Text('บันทึกห้องประชุม'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // TODO 5.6 หัวรายการ: จำนวนห้อง · ที่นั่งรวม — พิมพ์ใต้บรรทัดนี้

            const Divider(height: 20),
            // TODO 5.6 รายการห้อง: แทน Expanded 3 บรรทัดใต้นี้ด้วยการ์ดห้อง
            const Expanded(
              child: Center(child: Text('ยังไม่มีห้อง ลองเพิ่มห้องแรกดู')),
            ),
          ],
        ),
      ),
    );
  }
}
