import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../constants/app_colors.dart';
import '../../model/encaissement.dart';
import '../auth_controller.dart';

class EncaissementsController extends GetxController {
  var encaissements = <Encaissement>[].obs;
  int nextId = 1;
  final AuthController authController = Get.find<AuthController>();
  var totalEncaissements = 0.0.obs;



  void updateTotal() {
    totalEncaissements.value =
        encaissements.fold(0.0, (sum, item) => sum + item.montant);
  }

  // Improved "Nouvel Encaissement" Dialog
  void nouvelEncaissement() {
    final currentUser = authController.currentUser.value;
    final montantOuvertureController = TextEditingController();
    final transferController = TextEditingController();
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text('Nouvel encaissement',
              style: TextStyle(color: AppColors.primaryColor)),
          content: SingleChildScrollView(
            child: Column(
              children: [
                CustomTextField(
                    label: 'Date d\'ouverture',
                    value:
                        DateFormat('dd/MM/yyyy HH:mm').format(DateTime.now())),
                SizedBox(height: 10.h),
                CustomTextField(
                    label: 'Ouvert par',
                    value: '${currentUser!.firstName} ${currentUser.lastName}'),
                SizedBox(height: 10.h),
                CustomEditableTextField(
                    controller: montantOuvertureController,
                    label: 'Montant d\'ouverture MAD'),
                SizedBox(height: 10.h),
                CustomEditableTextField(
                    controller: transferController, label: 'Transferts MAD'),
              ],
            ),
          ),
          actions: <Widget>[
            cancelButton(),
            confirmButton(() {
              if (double.tryParse(montantOuvertureController.text) != null &&
                  double.tryParse(transferController.text) != null) {
                ajouterEncaissement(
                    double.parse(montantOuvertureController.text),
                    double.parse(transferController.text),
                    '${currentUser.firstName} ${currentUser.lastName}');
                Get.back();
              }
            }, 'Valider'),
          ],
        );
      },
    );
  }

  // Ajouter un encaissement avec les détails supplémentaires
  void ajouterEncaissement(double montant, double transfer, String ouvertPar) {
    var nouveauEncaissement = Encaissement(
      id: nextId++,
      montant: montant,
      transfer: transfer,
      dateOuverture: DateTime.now(),
      ouvertPar: ouvertPar,
      estOuvert:
          true, // Supposons qu'un nouvel encaissement signifie une caisse ouverte
      notes: '',
    );
    encaissements.add(nouveauEncaissement);
    updateTotal();
  }

  // Improved "Fermer l'Encaissement" Dialog
  void showCloseDialog(Encaissement encaissement) {
    final currentUser = authController.currentUser.value;
    final especesController = TextEditingController();
    final cartesController = TextEditingController();
    final chequesController = TextEditingController();
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text("Fermer l'encaissement",
              style: TextStyle(color: AppColors.primaryColor)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                CustomEditableTextField(
                    controller: especesController,
                    label: "Espèces à la fermeture"),
                SizedBox(height: 10.h),
                CustomEditableTextField(
                    controller: cartesController, label: "Cartes"),
                SizedBox(height: 10.h),
                CustomEditableTextField(
                    controller: chequesController, label: "Chèques"),
              ],
            ),
          ),
          actions: <Widget>[
            cancelButton(),
            confirmButton(() {
              try {
                double especes = double.tryParse(especesController.text) ?? 0;
                double cartes = double.tryParse(cartesController.text) ?? 0;
                double cheques = double.tryParse(chequesController.text) ?? 0;
                double total = especes + cartes + cheques;
                fermerEncaissement(
                    encaissement.id,
                    '${currentUser!.firstName} ${currentUser.lastName}',
                    especes,
                    cartes,
                    cheques,
                    total);
                Get.back();
              } catch (e) {
                Get.snackbar(
                  'Erreur', // Titre du Snackbar
                  'Une erreur est survenue lors du traitement de votre demande. Veuillez vérifier vos entrées.', // Message du Snackbar
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            }, 'Valider'),
          ],
        );
      },
    );
  }

  // Fermer un encaissement
  void fermerEncaissement(int id, String fermePar, double especes,
      double cartes, double cheques, double total) {
    var encaissement = encaissements.firstWhere((e) => e.id == id);
    encaissement.estOuvert = false;
    encaissement.dateFermeture = DateTime.now();
    encaissement.fermePar = fermePar;
    encaissement.especes = especes;
    encaissement.carte = cartes;
    encaissement.cheque = cheques;
    encaissements.refresh(); // Mise à jour de la liste
    updateTotal();
  }

  // Supprimer un encaissement
  void supprimerEncaissement(int id) {
    encaissements.removeWhere((e) => e.id == id);
    updateTotal();
  }

  Widget buildTextField(
      {required String label, required String value, required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryColor),
          SizedBox(width: 10.w),
          Text(label,
              style: const TextStyle(
                  color: AppColors.primaryColor, fontWeight: FontWeight.bold)),
          Expanded(
              child: Text(value,
                  style: const TextStyle(fontSize: 16, color: Colors.black))),
        ],
      ),
    );
  }

  Widget buildEditableTextField(
      {required TextEditingController controller,
      required String label,
      IconData? icon}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        icon: Icon(icon, color: AppColors.secondaryColor),
        fillColor: Colors.white,
        filled: true,
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
    );
  }

  Widget CustomTextField({required String label, required String value}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
              child:
                  Text(label, style: TextStyle(fontWeight: FontWeight.bold))),
          SizedBox(width: 8.w),
          Expanded(
              child: Text(value,
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.normal,
                      color: AppColors.primaryColor))),
        ],
      ),
    );
  }

  Widget CustomEditableTextField(
      {required TextEditingController controller, required String label}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.black),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.primaryColor)),
      ),
      keyboardType: TextInputType.number,
    );
  }

  Widget cancelButton() {
    return TextButton(
      onPressed: () => Get.back(),
      child: const Text('Annuler',
          style: TextStyle(color: AppColors.primaryColor)),
    );
  }

  Widget confirmButton(VoidCallback onPressed, String text) {
    return TextButton(
      onPressed: onPressed,
      child:
          Text(text, style: const TextStyle(color: AppColors.secondaryColor)),
    );
  }
}
