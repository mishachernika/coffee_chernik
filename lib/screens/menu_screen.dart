import 'package:material_ui/material_ui.dart';

import '../cart.dart';
import '../models/product.dart';
import 'cart_screen.dart';
import 'details_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  static const _categories = ['Усі', 'Кава', 'Десерти', 'Напої'];
  String _category = 'Усі';

  List<Product> get _visible => _category == 'Усі'
      ? products
      : products.where((product) => product.category == _category).toList();

  Future<void> _open(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final wide = MediaQuery.sizeOf(context).width >= 600;
    final landscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Кав’ярня «Зерно»'),
        actions: [
          Semantics(
            label: 'Кошик, товарів: ${cart.count}',
            button: true,
            child: IconButton(
              tooltip: 'Кошик',
              onPressed: () => _open(const CartScreen()),
              icon: Badge(
                isLabelVisible: cart.count > 0,
                label: Text('${cart.count}'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.all(landscape ? 12 : 16),
                  padding: EdgeInsets.all(landscape ? 12 : 20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6D4C41), Color(0xFFA66B49)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x336D4C41),
                        blurRadius: 18,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: landscape ? 22 : 28,
                        backgroundColor: Color(0x33FFFFFF),
                        child: Icon(
                          Icons.local_cafe_rounded,
                          color: Colors.white,
                          size: landscape ? 24 : 30,
                        ),
                      ),
                      SizedBox(width: landscape ? 10 : 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Доброго дня!',
                            style:
                                (landscape
                                        ? textTheme.titleMedium
                                        : textTheme.titleLarge)
                                    ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                          ),
                          SizedBox(height: landscape ? 2 : 4),
                          Text(
                            'Chernik М. · ІПЗ-41',
                            style: TextStyle(
                              color: const Color(0xFFFFEDE2),
                              fontSize: landscape ? 13 : null,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: landscape ? 12 : 16,
                  ),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final category in _categories)
                        ChoiceChip(
                          label: Text(category),
                          selected: _category == category,
                          onSelected: (_) =>
                              setState(() => _category = category),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.all(landscape ? 12 : 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ProductCard(
                  product: _visible[index],
                  onTap: () => _open(DetailsScreen(product: _visible[index])),
                ),
                childCount: _visible.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: wide ? 3 : 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                // A short landscape card leaves room for its title and price
                // above the bottom system bar while keeping three columns.
                childAspectRatio: landscape ? 1.9 : 0.8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onTap});

  final Product product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    label: '${product.name}, ${product.price} гривень',
    button: true,
    child: Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Hero(
                tag: 'product-${product.id}',
                child: Container(
                  width: double.infinity,
                  color: product.color,
                  padding: const EdgeInsets.all(10),
                  child: Image.asset(product.image, fit: BoxFit.contain),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(
                    '${product.price} грн',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
