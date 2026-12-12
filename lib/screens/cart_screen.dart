import 'package:material_ui/material_ui.dart';

import '../cart.dart';
import 'checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Кошик')),
      body: cart.items.isEmpty
          ? const Center(
              child: Text('Кошик порожній', style: TextStyle(fontSize: 18)),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: cart.items.length + 1,
                  itemBuilder: (context, index) {
                    if (index == cart.items.length) {
                      return const Padding(
                        padding: EdgeInsets.only(top: 4),
                        child: Text(
                          '← Свайп ліворуч видаляє товар',
                          textAlign: TextAlign.center,
                        ),
                      );
                    }
                    final item = cart.items[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Dismissible(
                        key: ValueKey(item.product.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 24),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.delete),
                        ),
                        onDismissed: (_) => setState(() => cart.remove(item)),
                        child: Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: item.product.color,
                              child: Image.asset(
                                item.product.image,
                                excludeFromSemantics: true,
                              ),
                            ),
                            title: Text(item.product.name),
                            subtitle: Text(
                              '${item.quantity} × ${item.product.price} грн',
                            ),
                            trailing: Text(
                              '${item.sum} грн',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : SafeArea(
              child: Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: RichText(
                            text: TextSpan(
                              style: textTheme.titleLarge,
                              children: [
                                const TextSpan(text: 'Разом: '),
                                TextSpan(
                                  text: '${cart.total} грн',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        FilledButton(
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const CheckoutScreen(),
                              ),
                            );
                            if (mounted) setState(() {});
                          },
                          child: const Text('Оформити'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
