
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:pos/widget/app_drawer.dart';

import '../../controllers/client_controller.dart';
import '../../controllers/widget_controller/app_drawer_controller.dart';
import '../../model/client.dart';
import '../../model/payment_type.dart';
import '../../routes/routes_names.dart';

class ClientScreen extends StatelessWidget {
  ClientScreen({super.key});

  final drawerController = Get.find<AppDrawerController>();

  @override
  Widget build(BuildContext context) {
    final ClientController clientController = Get.put(ClientController());
    return PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if(!didPop){
            Get.offNamed(RoutesNames.home);
            drawerController.selectedScreen('Accueil');
          }
        },
        child: Scaffold(
      appBar: AppBar(
        title: Text('Clients', style: TextStyle(fontSize: 22.sp)),
        actions: [
          IconButton(
            icon: Icon(Icons.add, size: 24.sp),
            onPressed: () {
              Get.toNamed(RoutesNames.addClient);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8.w),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un client...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.r)),
              ),
              onChanged: (value) => clientController.searchClient(value),
            ),
          ),
          Expanded(
              child: Obx(() {
                if (clientController.clients.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                } else {
                  return ListView.builder(
                    itemCount: clientController.filteredClients.length,
                    itemBuilder: (context, index) {
                      final client = clientController.filteredClients[index];
                      return Slidable(
                        endActionPane: ActionPane(
                          motion: const DrawerMotion(),
                          extentRatio: 0.74.w,
                          children: [
                            SlidableAction(
                              onPressed: (_) => clientController.pinClient(client.id),
                              backgroundColor: Colors.grey.shade100,
                              foregroundColor: Colors.black,
                              icon: Icons.push_pin,
                              label: 'Pin',
                            ),
                            SlidableAction(
                              onPressed: (_) => clientController.editClient(client.id),
                              backgroundColor: Colors.grey.shade300,
                              foregroundColor: Colors.black,
                              icon: Icons.edit,
                              label: 'Edit',
                            ),
                            SlidableAction(
                              onPressed: (_) => clientController.deleteClient(client.id),
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              icon: Icons.delete,
                              label: 'Delete',
                            ),
                          ],
                        ),
                        child: _buildClientCard(context, client),
                      );
                    },
                  );
                }
              }
              )
          ),
        ],
      ),
      drawer: const  AppDrawer(),
    )
    );
  }

  Widget _buildClientCard(BuildContext context, Client client) {
    // Icône pour le type de paiement
    IconData paymentIcon = _getPaymentTypeIcon(client.paymentType);
    return InkWell(
      onTap: () {
        //Get.to(() => const ClientDetailScreen());
        Get.toNamed(RoutesNames.clientDetail, arguments: client);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[300]!, width: 1)),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 48.0,
                  height: 48.0,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage('assets/images/user_placeholder.jpeg'), // Image locale utilisée comme placeholder
                    ),
                  ),
                  child: ClipOval(
                    child: FadeInImage.assetNetwork(
                      placeholder: 'assets/images/user_placeholder.jpeg', // Image locale utilisée comme placeholder
                      image: "https://ui-avatars.com/api/?name=${client.firstName}+${client.lastName}&color=7F9CF5&background=EBF4FF",
                      fit: BoxFit.cover,
                      width: 48.0,
                      height: 48.0,
                      imageErrorBuilder: (context, error, stackTrace) {
                        // Retourner une image de remplacement en cas d'erreur
                        return Image.asset('assets/images/user_placeholder.jpeg', fit: BoxFit.cover);
                      },
                    ),
                  ),
                ),

                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      paymentIcon,
                      size: 16.sp,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 12.w),

            // Informations sur le client
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${client.firstName} ${client.lastName}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    client.email,
                    style: TextStyle(color: Colors.grey, fontSize: 14.sp),
                  ),
                  SizedBox(height: 8.h),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Dépenses: ',
                          style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                        ),
                        TextSpan(
                          text: '${client.totalPurchases.toStringAsFixed(2)} MAD',
                          style: TextStyle(
                            color: client.totalPurchases > 0 ? Colors.green : Colors.grey,
                            fontSize: 12.sp,
                          ),
                        ),
                        TextSpan(
                          text: ' - Impayé: ',
                          style: TextStyle(color: Colors.grey, fontSize: 12.sp),
                        ),
                        TextSpan(
                          text: '${client.outstandingBalance.toStringAsFixed(2)} MAD',
                          style: TextStyle(
                            color: client.outstandingBalance > 0 ? Colors.red : Colors.grey,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  IconData _getPaymentTypeIcon(PaymentType paymentType) {
    switch (paymentType) {
      case PaymentType.cash:
        return Icons.money;
      case PaymentType.creditCard:
        return Icons.credit_card;
      case PaymentType.debitCard:
        return Icons.credit_card;
      case PaymentType.cheque:
        return Icons.account_balance_wallet;
      default:
        return Icons.error_outline; // Icône par défaut si le type de paiement n'est pas reconnu
    }
  }

}
