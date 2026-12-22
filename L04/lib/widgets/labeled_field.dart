// L04 · widgets/labeled_field.dart — ป้าย + ช่องกรอก (ข้อ 1)
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

class LabeledField extends StatelessWidget {
  // TODO 1.4 พิมพ์ field label และ child ใต้บรรทัดนี้
  final String label;
  final Widget child;

  const LabeledField({super.key, required this.label, required this.child});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: AppText.label),
        const SizedBox(height: 8),
        child,
      ],
    ); // TODO 1.4 แทนด้วย Column
  }
}
