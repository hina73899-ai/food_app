import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: AppColors.yellowBase,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _OrderCard(
            id: '#YQ-1048',
            status: 'Delivered',
            item: 'Classic Burger',
            date: '10 Dec 2026',
          ),
          _OrderCard(
            id: '#YQ-1052',
            status: 'Preparing',
            item: 'Creamy Pasta',
            date: '11 Dec 2026',
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.id,
    required this.status,
    required this.item,
    required this.date,
  });

  final String id;
  final String status;
  final String item;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: AppColors.primaryYellow,
          child: Icon(Icons.receipt_long, color: AppColors.orangeBase),
        ),
        title: Text('$id · $item'),
        subtitle: Text('$date · $status'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
