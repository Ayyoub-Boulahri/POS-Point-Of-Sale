import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pos/constants/app_colors.dart';
import '../../controllers/encaissements_controllers/encaissements_controller.dart';
import '../../model/encaissement.dart';

class EncaissementDetailScreen extends StatelessWidget {
  final Encaissement encaissement;

  const EncaissementDetailScreen({super.key, required this.encaissement});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Détails Encaissement', style: Theme.of(context).textTheme.titleLarge),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () =>  showDeleteConfirmation(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                DetailItem(label: "Montant:", value: "${encaissement.montant.toStringAsFixed(2)} MAD"),
                DetailItem(label: "Transfert:", value: "${encaissement.transfer} MAD"),
                DetailItem(label: "Date d'ouverture:", value: encaissement.formattedDateOuverture),
                DetailItem(label: "Ouvert par:", value: encaissement.ouvertPar),
                if (encaissement.estOuvert == false)
                  DetailItem(label: "Date de fermeture:", value: encaissement.formattedDateFermeture),
                if (encaissement.estOuvert == false && encaissement.especes != null)
                  DetailItem(label: "Espèces:", value: '${encaissement.especes} MAD'),
                if (encaissement.estOuvert == false && encaissement.carte != null)
                  DetailItem(label: "Cartes:", value: '${encaissement.carte} MAD'),
                if (encaissement.estOuvert == false && encaissement.cheque != null)
                  DetailItem(label: "Chèques:", value: '${encaissement.cheque} MAD'),
                if (encaissement.estOuvert == false)
                  DetailItem(label: "Fermé par:", value: encaissement.fermePar ?? ""),
                DetailItem(label: "Notes:", value: encaissement.notes),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmation'),
          content: const Text('Êtes-vous sûr de vouloir supprimer cet encaissement ?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Get.find<EncaissementsController>().supprimerEncaissement(encaissement.id);
                Get.back(); // Close the dialog
                Get.back(); // Exit the details screen
              },
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }
}

class DetailItem extends StatelessWidget {
  final String label;
  final String value;

  const DetailItem({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: const TextStyle(color: AppColors.primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
