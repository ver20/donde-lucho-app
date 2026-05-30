import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../models/order_model.dart';
import '../../services/order_service.dart';

class TrackingScreen extends StatelessWidget {
  const TrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrderService>().currentOrder;
    final estados = [
      (OrderStatus.confirmed,  Icons.check_circle,       'Confirmado'),
      (OrderStatus.preparing,  Icons.soup_kitchen,       'En preparación'),
      (OrderStatus.packing,    Icons.inventory_2,        'Empaquetando'),
      (OrderStatus.onTheWay,   Icons.delivery_dining,    'En ruta'),
      (OrderStatus.nearYou,    Icons.location_on,        'Cerca de ti'),
      (OrderStatus.delivered,  Icons.home,               'Entregado'),
    ];
    final currentIdx = order != null ? OrderStatus.values.indexOf(order.status) : 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Seguimiento de pedido')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Icon(Icons.restaurant, size: 64, color: AppTheme.primary),
            const SizedBox(height: 8),
            Text(order?.statusLabel ?? 'Cargando...', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 32),
            ...estados.asMap().entries.map((e) {
              final idx = e.key;
              final (status, icon, label) = e.value;
              final done = idx <= currentIdx;
              return Row(
                children: [
                  Column(children: [
                    Container(width: 40, height: 40, decoration: BoxDecoration(color: done ? AppTheme.primary : Colors.grey.shade200, shape: BoxShape.circle), child: Icon(icon, color: done ? Colors.white : Colors.grey, size: 20)),
                    if (idx < estados.length - 1) Container(width: 2, height: 32, color: done && idx < currentIdx ? AppTheme.primary : Colors.grey.shade200),
                  ]),
                  const SizedBox(width: 16),
                  Padding(padding: const EdgeInsets.only(bottom: 32), child: Text(label, style: TextStyle(fontWeight: done ? FontWeight.bold : FontWeight.normal, color: done ? AppTheme.textPrimary : AppTheme.textSecondary))),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
