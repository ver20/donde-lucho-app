import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/menu_item_model.dart';
import '../../services/cart_service.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});
  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _selectedCategory = 'Todos';
  final List<String> _categories = ['Todos', 'Mariscos', 'Pescados', 'Arroces', 'Guisos', 'Entradas', 'Bebidas'];

  // Mock data - reemplazar con API
  final List<MenuItemModel> _items = [
    MenuItemModel(id: '1', name: 'Arroz con mariscos', description: 'Arroz con mix de mariscos frescos al ajillo', price: 35.0, category: 'Mariscos', imageUrl: '', available: true),
    MenuItemModel(id: '2', name: 'Ceviche de pescado', description: 'Ceviche clásico con leche de tigre y choclo', price: 30.0, category: 'Pescados', imageUrl: '', available: true),
    MenuItemModel(id: '3', name: 'Chicharrón de pescado', description: 'Pescado frito crocante con salsa criolla', price: 28.0, category: 'Pescados', imageUrl: '', available: true),
    MenuItemModel(id: '4', name: 'Jalea mixta', description: 'Mix de mariscos y pescado frito con yuca', price: 40.0, category: 'Mariscos', imageUrl: '', available: true),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'Todos' ? _items : _items.where((i) => i.category == _selectedCategory).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Nuestro Menú')),
      body: Column(
        children: [
          // Categorías
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _categories.length,
              itemBuilder: (_, i) {
                final selected = _categories[i] == _selectedCategory;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = _categories[i]),
                  child: Container(
                    margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: selected ? AppTheme.primary : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: selected ? AppTheme.primary : Colors.grey.shade300),
                    ),
                    child: Center(child: Text(_categories[i], style: TextStyle(color: selected ? Colors.white : AppTheme.textPrimary, fontWeight: selected ? FontWeight.bold : FontWeight.normal))),
                  ),
                );
              },
            ),
          ),
          // Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              itemBuilder: (_, i) => _MenuItemCard(item: filtered[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItemCard extends StatelessWidget {
  final MenuItemModel item;
  const _MenuItemCard({required this.item});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(width: 80, height: 80, decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.restaurant, color: AppTheme.primary, size: 40)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(item.description, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 12), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('S/ ${item.price.toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.primary)),
                      GestureDetector(
                        onTap: () {
                          context.read<CartService>().addItem(item);
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item.name} agregado al carrito'), duration: const Duration(seconds: 1)));
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(color: AppTheme.primary, shape: BoxShape.circle),
                          child: const Icon(Icons.add, color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
