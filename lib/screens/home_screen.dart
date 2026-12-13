import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';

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
                SliverToBoxAdapter(child: _buildHeader()),
                SliverToBoxAdapter(child: _buildSearch()),
                SliverToBoxAdapter(child: _buildBanner()),
                SliverToBoxAdapter(child: _buildCategories()),
                if (products.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text(
                        'Aramana uygun ürün bulunamadı.',
                        style: TextStyle(color: AppTheme.textGrey),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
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
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Keşfet',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 2),
                Text(
                  'Sana en uygun cihazı bul',
                  style: TextStyle(fontSize: 14, color: AppTheme.textGrey),
                ),
              ],
            ),
          ),
          const CartButton(),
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
}
