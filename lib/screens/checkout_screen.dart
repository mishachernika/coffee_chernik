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
    final isValid = _formKey.currentState!.validate();
    setState(() => _done = isValid);
  }

  String? _phoneValidator(String? value) {
    final phone = (value ?? '').trim();
    if (RegExp(r'^\+380\d{9}$').hasMatch(phone)) {
      return null;
    }
    return 'Формат: +380XXXXXXXXX';
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Оформлення')),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Form(
          key: _formKey,
          onChanged: () {
            if (_done) setState(() => _done = false);
          },
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Ім’я',
                  prefixIcon: Icon(Icons.person_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Введіть ім’я'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Телефон',
                  hintText: '+380671234567',
                  prefixIcon: Icon(Icons.phone_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: _phoneValidator,
              ),
              const SizedBox(height: 8),
              Card(
                child: SwitchListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  secondary: const Icon(Icons.delivery_dining_outlined),
                  title: const Text('Доставка'),
                  subtitle: Text(
                    _delivery
                        ? 'Привеземо за вказаною адресою'
                        : 'Заберу сам у кав’ярні',
                  ),
                  value: _delivery,
                  onChanged: (value) => setState(() => _delivery = value),
                ),
              ),
              if (_delivery) ...[
                const SizedBox(height: 16),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Адреса доставки',
                    hintText: 'Вулиця, будинок',
                    prefixIcon: Icon(Icons.location_on_outlined),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Введіть адресу доставки'
                      : null,
                ),
              ],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _submit,
                child: Text('Підтвердити · ${cart.total} грн'),
              ),
              const SizedBox(height: 24),
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOut,
                height: _done ? 86 : 0,
                alignment: Alignment.center,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle_rounded, color: Colors.green),
                    SizedBox(width: 10),
                    Text(
                      'Замовлення прийнято!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
