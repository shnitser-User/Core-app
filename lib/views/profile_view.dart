import 'package:flutter/material.dart';
import '../controllers/shnit_controller.dart';

/// 5. Профіль і онбординг (Profile): антибот-верифікація телефону (+1 SNT) та Ad Boost.
class ProfileView extends StatefulWidget {
  final ShnitController controller;

  const ProfileView({super.key, required this.controller});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final _phoneCtrl = TextEditingController();
  final _codeCtrl = TextEditingController();

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.isPhoneVerified
                      ? 'Телефон верифіковано ✓'
                      : 'Антибот-верифікація (бонус +1 SNT)',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                if (!controller.isPhoneVerified) ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: _phoneCtrl,
                    decoration: const InputDecoration(labelText: 'Номер телефону'),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _codeCtrl,
                    decoration: const InputDecoration(labelText: 'Код підтвердження'),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () =>
                        controller.verifyPhone(_phoneCtrl.text, _codeCtrl.text),
                    child: const Text('Підтвердити та отримати 1 SNT'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
