// ทดสอบว่าแอปเปิดได้ (ไม่ต้องแก้ไฟล์นี้)
// ฟอนต์ที่ flutter test ใช้กว้างกว่าฟอนต์จริง จึงย่อขนาดตัวอักษรลงเพื่อไม่ให้ขึ้นแถบล้นปลอม
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:week04_forms/main.dart';

void main() {
  testWidgets('แอปเปิดได้', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 0.7;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    expect(tester.takeException(), isNull);
  });
}
