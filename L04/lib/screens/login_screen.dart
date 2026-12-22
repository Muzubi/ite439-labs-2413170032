// L04 · screens/login_screen.dart — หน้า Login (ข้อ 1 · 2 · 4)
// ชื่อ-สกุล: ______________________  รหัสนักศึกษา: ____________
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

// TODO 1.6 พิมพ์ import labeled_field และ or_divider ใต้บรรทัดนี้
import '../widgets/labeled_field.dart';
import '../widgets/or_divider.dart';
// TODO 2.1 คลิก StatelessWidget → Ctrl + . → Convert to StatefulWidget
class LoginScreen extends StatefulWidget {
const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obsure = true;
  bool _remember = false;
  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 72),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('MR', style: AppText.logo),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'MeetRoom',
                style: AppText.title,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                'จองห้องประชุมของคณะ',
                style: AppText.subtitle,
                textAlign: TextAlign.center,
              ),

              // ช่องอีเมล: 1.6 ครอบ LabeledField · 2.3 TextFormField · 4.5 validator
              const SizedBox(height: 40),

              LabeledField(
              label: 'อีเมล',
              child: TextFormField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: 'you@tni.ac.th',
                    prefixIcon: Icon(Icons.email_outlined, size: 18),
                  ),
                ),
              ),
              // ช่องรหัสผ่าน: 1.6 ครอบ LabeledField · 2.4 TextFormField + ปุ่มตา · 4.5 validator
              const SizedBox(height: 16),
              LabeledField(
                label: 'รหัสผ่าน',
                child: TextFormField(
                  controller: _passCtrl,
                  obscureText: _obsure,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    hintText: '******',
                    prefixIcon: const Icon(Icons.lock_outline, size: 18),
                    suffixIcon: IconButton(
                      icon: Icon(_obsure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                      onPressed: () {
                        setState(() {_obsure = !_obsure;});
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
              children:[
                Checkbox(
                  value: _remember,
                  onChanged: (value) {
                      setState(() {
                        _remember = value ?? false;});
                  },
                ),
              const Text('จดจำฉันไว้'),
                const Spacer(),
              const Text('ลืมรหัสผ่าน?',style: AppText.link),
              ],
              ),

              const SizedBox(height: 24),
              // TODO 1.6 ลบ style: ของปุ่ม (ใช้ Theme) · 4.6 onPressed: _login
              ElevatedButton(
                onPressed: () {},
                child: const Text('เข้าสู่ระบบ'),
              ),

              const SizedBox(height: 16),
              // TODO 1.6 แทน Row แถบ หรือ ด้วย const OrDivider()
              const OrDivider(text: 'หรือเข้าสู่ระบบด้วย'),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {},
                child: const Text('เข้าสู่ระบบด้วยบัญชีคณะ'),
              ),

              const Spacer(),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('ยังไม่มีบัญชี? ', style: AppText.subtitle),
                  Text('สมัครสมาชิก', style: AppText.link),
                ],
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}