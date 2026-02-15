import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../model/client.dart';
import '../../constants/app_colors.dart';

class ClientDetailScreen extends StatelessWidget {
  final Client client;

  const ClientDetailScreen({super.key, required this.client});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));

    return Scaffold(
      appBar: AppBar(
        title: Text('${client.firstName} ${client.lastName}', style: TextStyle(fontSize: 20.sp, color: Colors.white)),
        backgroundColor: AppColors.primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: AppColors.secondaryColor),
            onPressed: () {
              // Edit Logic if we need it
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailSection('Contact Information', [
              _buildDetailItem('Email', client.email, Icons.email),
              _buildDetailItem('Téléphone', client.phoneNumber, Icons.phone),
            ]),
            _buildDetailSection('Location Information', [
              _buildDetailItem('Adresse', client.address1, Icons.home),
              _buildDetailItem('Ville', client.city, Icons.location_city),
              _buildDetailItem('Code Postal', client.zip?.toString(), Icons.local_post_office),
              _buildDetailItem('Pays', client.country, Icons.flag),
            ]),
            _buildDetailSection('Financial Information', [
              _buildDetailItem('Compagnie', client.company, Icons.business),
              _buildDetailItem('Numéro de compte', client.accountNumber, Icons.account_balance_wallet),
              _buildDetailItem('Identifiant fiscal', client.taxIdentifier, Icons.description),
              _buildDetailItem('Total des achats', '${client.totalPurchases.toStringAsFixed(2)} MAD', Icons.shopping_cart),
              _buildDetailItem('Solde impayé', '${client.outstandingBalance.toStringAsFixed(2)} MAD', Icons.money_off),
            ]),
            _buildSwitchTile('Accord d\'enregistrement', client.agreement),
            _buildSwitchTile('Taxable', client.taxable),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Text(title, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primaryColor)),
        ),
        ...children,
      ],
    );
  }

  Widget _buildDetailItem(String label, String? value, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryColor),
      title: Text(label, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500)),
      subtitle: Text(value ?? 'Non disponible', style: TextStyle(fontSize: 14.sp, color: Colors.grey[600])),
      contentPadding: EdgeInsets.symmetric(vertical: 4.h),
    );
  }

  Widget _buildSwitchTile(String title, bool isActive) {
    return ListTile(
      leading: Icon(isActive ? Icons.check_circle : Icons.remove_circle, color: isActive ? Colors.green : Colors.red),
      title: Text(title),
      subtitle: Text(isActive ? 'Active' : 'Inactive', style: TextStyle(color: isActive ? Colors.green : Colors.red)),
    );
  }
}
