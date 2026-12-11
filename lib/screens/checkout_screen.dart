import 'package:material_ui/material_ui.dart';

import '../cart.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _delivery = false;
  bool _done = false;

  void _submit() {
    if (_formKey.currentState!.validate()) setState(() => _done = true);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Оформлення')),
    body: Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextFormField(
            decoration: const InputDecoration(
              labelText: 'Ім’я',
              border: OutlineInputBorder(),
            ),
            validator: (value) =>
                value == null || value.trim().isEmpty ? 'Введіть ім’я' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Телефон',
              hintText: '+380XXXXXXXXX',
              border: OutlineInputBorder(),
            ),
            validator: (value) =>
                value != null && RegExp(r'^\+380\d{9}$').hasMatch(value)
                ? null
                : 'Формат: +380XXXXXXXXX',
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Доставка'),
            value: _delivery,
            onChanged: (value) => setState(() => _delivery = value),
          ),
          FilledButton(
            onPressed: _submit,
            child: Text('Підтвердити · ${cart.total} грн'),
          ),
          const SizedBox(height: 24),
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            height: _done ? 64 : 0,
            alignment: Alignment.center,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Замовлення прийнято!',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    ),
  );
}
