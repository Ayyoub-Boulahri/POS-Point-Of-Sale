import 'package:flutter/material.dart';
import 'package:pos/model/payment_type.dart';

class PaymentCard extends StatelessWidget {
  final PaymentType type;
  final double somme;
  final VoidCallback onDelete;

  const PaymentCard({
    super.key,
    required this.type,
    required this.somme,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 4,
      child: ListTile(
        leading: const Icon(Icons.payment),
        title: Text(
          type.value,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("$somme Dhs"),
        trailing: IconButton(
          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
