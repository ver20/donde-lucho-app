import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../services/cart_service.dart';
import '../../services/order_service.dart';
import '../tracking/tracking_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartService>();
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Carrito')),
      body: cart.isEmpty
          ? const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey), SizedBox(height: 16), Text('Tu carrito está vacío', style: TextStyle(color: AppTheme.textSecondary))]))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cart.items.length,
                    itemBuilder: (_, i) {
                      final item = cart.items[i];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(width: 56, height: 56, decoration: BoxDecoration(color: AppTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.restaurant, color: AppTheme.primary)),
                              const SizedBox(width: 12),
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(item.item.name, style: const TextStyle(fontWeight: FontWeight.bold)), Text('S/ ${item.subtotal.toStringAsFixed(2)}', style: const TextStyle(color: AppTheme.primary))])),
                              Row(children: [
                                IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => context.read<CartService>().decreaseItem(item.item.id)),
                                Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => context.read<CartService>().addItem(item.item)),
                              ]),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Resumen y botón
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 16, offset: const Offset(0, -4))]),
                  child: Column(
                    children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Total', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text('S/ ${cart.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primary))]),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => _confirmarPedido(context, cart),
                        child: const Text('Confirmar pedido'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  void _confirmarPedido(BuildContext context, CartService cart) {
    showModalBottomSheet(
      context: context,
      builder: (_) => _ConfirmacionSheet(cart: cart),
    );
  }
}

class _ConfirmacionSheet extends StatefulWidget {
  final CartService cart;
  const _ConfirmacionSheet({required this.cart});
  @override
  State<_ConfirmacionSheet> createState() => _ConfirmacionSheetState();
}

class _ConfirmacionSheetState extends State<_ConfirmacionSheet> {
  String _tipo = 'delivery';
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Tipo de entrega', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _TipoCard(icon: Icons.delivery_dining, label: 'Delivery', selected: _tipo == 'delivery', onTap: () => setState(() => _tipo = 'delivery'))),
            const SizedBox(width: 12),
            Expanded(child: _TipoCard(icon: Icons.store, label: 'Retiro', selected: _tipo == 'pickup', onTap: () => setState(() => _tipo = 'pickup'))),
          ]),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loading ? null : () async {
              setState(() => _loading = true);
              try {
                final items = widget.cart.items.map((i) => {'menu_item_id': i.item.id, 'name': i.item.name, 'quantity': i.quantity, 'price': i.item.price}).toList();
                await context.read<OrderService>().placeOrder(items: items, total: widget.cart.total, deliveryType: _tipo);
                widget.cart.clear();
                if (context.mounted) {
                  Navigator.pop(context);
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const TrackingScreen()));
                }
              } finally {
                if (mounted) setState(() => _loading = false);
              }
            },
            child: _loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Hacer pedido'),
          ),
        ],
      ),
    );
  }
}

class _TipoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _TipoCard({required this.icon, required this.label, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? AppTheme.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? AppTheme.primary : Colors.grey.shade300, width: 2),
        ),
        child: Column(children: [Icon(icon, color: selected ? Colors.white : AppTheme.textSecondary), const SizedBox(height: 8), Text(label, style: TextStyle(color: selected ? Colors.white : AppTheme.textSecondary, fontWeight: FontWeight.bold))]),
      ),
    );
  }
}
