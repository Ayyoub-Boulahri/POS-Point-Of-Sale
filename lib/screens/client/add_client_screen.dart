import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/client_controller.dart';
import '../../model/client.dart';
import '../../model/payment_type.dart';
import '../../model/recompenses.dart';

class AddClientScreen extends StatelessWidget {
  AddClientScreen({super.key});

  final ClientController clientController = Get.put(ClientController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Controllers for form fields
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController address1Controller = TextEditingController();
  final TextEditingController address2Controller = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController zipController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController companyController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController taxIdentifierController = TextEditingController();
  final TextEditingController commentsController = TextEditingController();
  final TextEditingController discountController = TextEditingController();

  // Reactive state
  final Rx<PaymentType> selectedPaymentType = PaymentType.cash.obs;
  final Rx<Recompenses> selectedRecompense = Recompenses.aucun.obs;
  final RxBool isTaxable = false.obs;
  final RxBool isPercentageDiscount = false.obs;
  final RxBool agreement = false.obs;
  final RxString selectedGender = 'M'.obs;

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));
    return Scaffold(
      appBar: AppBar(
        title: Text('Ajouter un client',
            style: TextStyle(fontSize: 22.sp, color: Colors.white)),
        backgroundColor: AppColors.primaryLightColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              Icons.save,
              size: 24.sp,
              color: AppColors.secondaryColor,
            ),
            onPressed: () => saveClient(),
            tooltip: 'Save Client',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Form(
          key: formKey,
          child: Column(
            children: <Widget>[
              buildCheckboxListTile('Accord d\'enregistrement', agreement),
              SizedBox(height: 20.h),
              buildTextField(firstNameController, 'Prénom', true),
              SizedBox(height: 10.h),
              buildTextField(lastNameController, 'Nom', true),
              SizedBox(height: 10.h),
              buildGenderSelector(),
              SizedBox(height: 10.h),
              buildTextField(emailController, 'Email', true, isEmail: true),
              SizedBox(height: 10.h),
              buildTextField(phoneNumberController, 'Téléphone', false),
              SizedBox(height: 10.h),
              buildTextField(address1Controller, 'Adresse 1', false),
              SizedBox(height: 10.h),
              buildTextField(address2Controller, 'Adresse 2', false),
              SizedBox(height: 10.h),
              buildTextField(cityController, 'Ville', false),
              SizedBox(height: 10.h),
              buildTextField(stateController, 'État/Province', false),
              SizedBox(height: 10.h),
              buildTextField(zipController, 'Code postal', false),
              SizedBox(height: 10.h),
              buildTextField(countryController, 'Pays', false),
              SizedBox(height: 10.h),
              //buildDropdown<PaymentType>('Type de paiement', PaymentType.values),
              //Not available for client
              SizedBox(height: 10.h),
              buildTextField(companyController, 'Compagnie', false),
              SizedBox(height: 10.h),
              buildTextField(
                  accountNumberController, 'Numéro de compte', false),
              SizedBox(height: 10.h),
              buildTextField(
                  taxIdentifierController, 'Identifiant de taxe', false),
              SizedBox(height: 10.h),
              buildTextField(commentsController, 'Commentaires', false),
              SizedBox(height: 10.h),
              buildCheckboxListTile('Taxable', isTaxable),
              SizedBox(height: 10.h),
              //buildSwitchListTile('Type de rabais', isPercentageDiscount),
              //SizedBox(height: 10.h),
              buildDiscountField(discountController, 'Rabais'),
              SizedBox(height: 10.h),
              buildDropdown<Recompenses>('Récompense', Recompenses.values),
              SizedBox(height: 10.h),
              buildReadOnlyField('0', 'Points disponibles'),
              SizedBox(height: 10.h),
              buildReadOnlyField(DateTime.now().toString(), 'Date'),
              SizedBox(height: 10.h),
              buildReadOnlyField(
                  "${Get.find<AuthController>().currentUser.value!.firstName} ${Get.find<AuthController>().currentUser.value!.lastName}",
                  'Employé'),
              SizedBox(height: 20.h),
              buildSaveButton(),
            ],
          ),
        ),
      ),
    );
  }

  //updated
  Widget buildCheckboxListTile(String title, RxBool value) {
    return Obx(() => CheckboxListTile(
          title: Text(
            title,
            style: TextStyle(
              fontSize: 16.sp, // Scalable text size for consistency
              fontWeight:
                  FontWeight.w500, // Medium weight for clearer readability
              color: Colors.grey[
                  800], // Dark grey color for the text for better contrast
            ),
          ),
          value: value.value,
          onChanged: (bool? newValue) {
            if (newValue != null) {
              value.value = newValue;
            }
          },
          controlAffinity:
              ListTileControlAffinity.leading, // Checkbox on the left side
          activeColor:
              AppColors.primaryColor, // Color for the checkbox when active
          checkColor: Colors.white, // Color of the check icon
          contentPadding: EdgeInsets.symmetric(
              vertical: 4.h, horizontal: 8.w), // Padding for better touch area
          dense: true, // Makes the list tile a bit smaller
          tileColor: Colors.white
              .withOpacity(0.8), // Slightly transparent white background
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(10), // Rounded corners for the tile
            side: BorderSide(
                color: AppColors.primaryColor
                    .withOpacity(0.5)), // Subtle border color when not selected
          ),
          selectedTileColor: AppColors.primaryColor
              .withOpacity(0.2), // Background when selected
          selected: value.value, // Whether this tile is selected
        ));
  }

  //updated
  Widget buildTextField(
      TextEditingController controller, String label, bool isRequired,
      {bool isEmail = false}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label + (isRequired ? ' *' : ''),
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              BorderSide(color: AppColors.primaryColor.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: Colors.red),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      ),
      validator: (value) {
        if (isRequired && (value == null || value.isEmpty)) {
          return 'Ce champ est obligatoire';
        }
        if (isEmail && !value!.contains('@')) {
          return 'Veuillez entrer un email valide';
        }
        return null;
      },
      style: TextStyle(
        fontSize: 16.0,
        color: Colors.grey[800],
      ),
    );
  }

  //updated
  Widget buildGenderSelector() {
    return Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: RadioListTile<String>(
                title: Text(
                  'Homme',
                  style: TextStyle(
                    fontSize: 16.0.sp, // Use scalable size for responsiveness
                    fontWeight: FontWeight.bold,
                    color: selectedGender.value == 'M'
                        ? AppColors.primaryColor
                        : Colors.grey[600],
                  ),
                ),
                value: 'M',
                groupValue: selectedGender.value,
                onChanged: (value) => selectedGender.value = value!,
                controlAffinity: ListTileControlAffinity.trailing,
                activeColor:
                    AppColors.primaryColor, // Highlight color when selected
                toggleable:
                    true, // Allow tapping the entire list tile to change value
                selectedTileColor: AppColors.primaryColor.withOpacity(0.1),
                selected: selectedGender.value == 'M',
              ),
            ),
            Expanded(
              child: RadioListTile<String>(
                title: Text(
                  'Femme',
                  style: TextStyle(
                    fontSize: 16.0.sp,
                    fontWeight: FontWeight.bold,
                    color: selectedGender.value == 'F'
                        ? AppColors.accentColor
                        : Colors.grey[600],
                  ),
                ),
                value: 'F',
                groupValue: selectedGender.value,
                onChanged: (value) => selectedGender.value = value!,
                controlAffinity: ListTileControlAffinity.trailing,
                activeColor: AppColors.accentColor,
                toggleable: true,
                selectedTileColor: AppColors.accentColor.withOpacity(0.1),
                selected: selectedGender.value == 'F',
              ),
            ),
          ],
        ));
  }

  Widget buildDropdown<T>(String label, List<T> values) {
    return DropdownButtonFormField<T>(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      ),
      value: values.first,
      onChanged: (T? newValue) {
        if (newValue != null) {
          if (T == PaymentType) {
            selectedPaymentType.value = newValue as PaymentType;
          } else if (T == Recompenses) {
            selectedRecompense.value = newValue as Recompenses;
          }
        }
      },
      items: values.map<DropdownMenuItem<T>>((T value) {
        return DropdownMenuItem<T>(
          value: value,
          child: Text(
            value.toString().split('.').last,
            style: TextStyle(
              fontSize: 16.0,
              color: Colors.grey[800],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget buildDiscountField(TextEditingController controller, String label) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10.0), // Adds spacing below the row
      decoration: BoxDecoration(
        color:
            Colors.white, // Sets the background color of the entire container
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2), // Changes position of shadow
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              decoration: InputDecoration(
                labelText: label,
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide.none, // Hides the border
                ),
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 16.0, horizontal: 12.0),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value!.isEmpty) return 'Entrez un rabais';
                if (double.tryParse(value) == null) {
                  return 'Doit être un nombre';
                }
                return null;
              },
            ),
          ),
          InkWell(
            onTap: () {
              isPercentageDiscount.value =
                  !isPercentageDiscount.value; // Toggles the discount type
            },
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
              decoration: const BoxDecoration(
                color: AppColors.primaryColor, // Background color of the toggle
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10.0),
                  bottomRight: Radius.circular(10.0),
                ),
              ),
              child: Obx(
                () => Text(
                  isPercentageDiscount.value ? '%' : 'Fixe',
                  style: const TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  //updated
  Widget buildReadOnlyField(String value, String label) {
    return TextFormField(
      controller: TextEditingController(text: value),
      decoration: InputDecoration(
        labelText: label,
        fillColor: Colors.grey[200],
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide:
              BorderSide(color: AppColors.primaryColor.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: const BorderSide(color: AppColors.primaryColor),
        ),
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16.0, horizontal: 12.0),
      ),
      readOnly: true,
      style: TextStyle(
        fontSize: 16.0,
        color: Colors.grey[800],
      ),
    );
  }

  Widget buildSwitchListTile(String title, RxBool value) {
    return Obx(
      () => SwitchListTile(
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.w500,
            color: Colors.grey[800],
          ),
        ),
        value: value.value,
        activeColor: AppColors.primaryColor,
        onChanged: (newValue) => value.value = newValue,
        controlAffinity: ListTileControlAffinity.trailing,
      ),
    );
  }

  Widget buildSaveButton() {
    return ElevatedButton(
      onPressed: () => saveClient(),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
      ),
      child: Text('Enregistrer',
          style: TextStyle(fontSize: 18.sp, color: Colors.white)),
    );
  }

  void saveClient() {
    if (formKey.currentState!.validate()) {
      var newClient = Client(
        id: DateTime.now().millisecondsSinceEpoch,
        firstName: firstNameController.text,
        lastName: lastNameController.text,
        gender: selectedGender.value == 'M' ? 1 : 2,
        email: emailController.text,
        phoneNumber: phoneNumberController.text,
        address1: address1Controller.text,
        address2: address2Controller.text,
        city: cityController.text,
        state: stateController.text,
        zip: int.tryParse(zipController.text),
        country: countryController.text,
        totalPurchases: 0,
        outstandingBalance: 0,
        paymentType: selectedPaymentType.value,
        company: companyController.text,
        accountNumber: accountNumberController.text,
        taxIdentifier: taxIdentifierController.text,
        comments: commentsController.text,
        discount: double.tryParse(discountController.text),
        isPercentageDiscount: isPercentageDiscount.value,
        recompenses: selectedRecompense.value,
        point: 0,
        agreement: agreement.value,
        dateTime: DateTime.now(),
        taxable: isTaxable.value,
      );
      clientController.addClient(newClient);
      Get.back();
    }
  }
}
