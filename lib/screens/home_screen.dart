import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';
import '../widgets/theme_toggle_button.dart';

/// Ana sayfa (Keşfet): arama, banner, kategori filtresi ve ürün listesi.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _allLabel = 'Tümü';
  static const _categories = [
    _allLabel,
    'iPhone',
    'Mac',
    'iPad',
    'Watch',
    'Aksesuar',
  ];

  final _repository = ProductRepository();
  late final Future<List<Product>> _future = _repository.fetchProducts();

  String _query = '';
  String _selectedCategory = _allLabel;

  /// Arama metnine ve seçili kategoriye göre ürünleri filtreler.
  List<Product> _filter(List<Product> products) {
    final query = _query.trim().toLowerCase();
    return products.where((p) {
      final matchesCategory =
          _selectedCategory == _allLabel || p.category == _selectedCategory;
      final matchesQuery =
          query.isEmpty ||
          p.name.toLowerCase().contains(query) ||
          p.tagline.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: FutureBuilder<List<Product>>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Hata: ${snapshot.error}'));
            }
            final products = _filter(snapshot.data!);

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _buildTopBar()),
                SliverToBoxAdapter(child: _buildHeader(cs)),
                SliverToBoxAdapter(child: _buildSearch()),
                SliverToBoxAdapter(child: _buildBanner()),
                SliverToBoxAdapter(child: _buildCategories()),
                if (products.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 60),
                      child: Center(
                        child: Text(
                          'Aramana uygun ürün bulunamadı.',
                          style: TextStyle(color: cs.onSurfaceVariant),
                        ),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                    sliver: SliverGrid.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 20,
                            crossAxisSpacing: 14,
                            mainAxisExtent: 250,
                          ),
                      itemCount: products.length,
                      itemBuilder: (context, index) =>
                          ProductCard(product: products[index]),
                    ),
                  ),
                SliverToBoxAdapter(child: _buildFooter(cs)),
              ],
            );
          },
        ),
      ),
    );
  }

  /// Mağaza adı, tema butonu ve sepet.
  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
      child: Row(
        children: [
          Text(
            StoreInfo.name.toLowerCase(),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
          const Spacer(),
          const ThemeToggleButton(),
          const CartButton(),
        ],
      ),
    );
  }

  Widget _buildHeader(ColorScheme cs) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Keşfet',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 2),
          Text(
            'Sana en uygun cihazı bul',
            style: TextStyle(fontSize: 14, color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: TextField(
        onChanged: (value) => setState(() => _query = value),
        decoration: const InputDecoration(
          hintText: 'Ürün ara',
          prefixIcon: Icon(Icons.search, size: 20),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: AspectRatio(
          aspectRatio: 2118 / 474, // banner görselinin en-boy oranı
          child: Image.asset(ProductRepository.bannerAsset, fit: BoxFit.cover),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 60,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          return ChoiceChip(
            label: Text(category),
            selected: category == _selectedCategory,
            onSelected: (_) => setState(() => _selectedCategory = category),
          );
        },
      ),
    );
  }

  /// Sayfa sonundaki mağaza ve iletişim bilgisi.
  Widget _buildFooter(ColorScheme cs) {
    final grey = TextStyle(fontSize: 12, color: cs.onSurfaceVariant);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        children: [
          const Divider(height: 32),
          Text(
            StoreInfo.name.toLowerCase(),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.mail_outline, size: 14, color: cs.onSurfaceVariant),
              const SizedBox(width: 6),
              Text(StoreInfo.email, style: grey),
            ],
          ),
          const SizedBox(height: 4),
          Text('© 2026 ${StoreInfo.name} · Eğitim amaçlı demo', style: grey),
        ],
      ),
    );
  }
}
