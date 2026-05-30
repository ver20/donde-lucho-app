import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../services/order_service.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});
  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OrderService>().fetchOrders();
  }
  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrderService>().orders;
    return Scaffold(
      appBar: AppBar(title: const Text('Mis Pedidos')),
      body: orders.isEmpty
          ? const Center(child: Text('Aún no tienes pedidos', style: TextStyle(color: AppTheme.textSecondary)))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (_, i) {
                final o = orders[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const CircleAvatar(backgroundColor: AppTheme.primary, child: Icon(Icons.receipt, color: Colors.white)),
                    title: Text('Pedido #${o.id.substring(0, 8)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('S/ ${o.total.toStringAsFixed(2)} · ${o.statusLabel}'),
                    trailing: const Icon(Icons.chevron_right),
                  ),
                );
              },
            ),
    );
  }
}
