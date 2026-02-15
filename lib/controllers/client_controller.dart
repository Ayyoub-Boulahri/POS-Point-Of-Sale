
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../model/client.dart';

class ClientController extends GetxController {
  // Liste observable des clients
  var clients = <Client>[].obs;
  // Client(s) épinglé(s)
  var pinnedClients = <int>[].obs; // IDs des clients épinglés
  // Pour la recherche
  var searchQuery = ''.obs;


  @override
  void onInit() {
    super.onInit();
    loadClientsFromJson();
  }

  void loadClientsFromJson() async {
    final String response = await rootBundle.loadString('assets/data/clients.json');
    final data = await json.decode(response);
    final List<Client> clientList = (data as List).map((i) => Client.fromMap(i)).toList();
    clients.assignAll(clientList);
  }

  void addClient(Client client) {
    clients.add(client);
  }

  void searchClient(String query) {
    searchQuery.value = query;
  }

  void pinClient(int clientId) {
    // Ajoutez ou retirez le client de la liste des épinglés
    if (pinnedClients.contains(clientId)) {
      pinnedClients.remove(clientId);
    } else {
      pinnedClients.add(clientId);
    }
    update();
  }

  void editClient(int clientId) {
    // Logique pour éditer le client
    // Peut-être montrer un dialogue pour éditer les informations du client et mettre à jour la liste
    // Cette fonction dépend de votre UI et de la manière dont vous voulez éditer les informations
    if (kDebugMode) {
      print("Edit client with ID: $clientId");
    }
    // Assurez-vous de mettre à jour la liste des clients après modification
  }

  Future<void> deleteClient(int id) async {
    clients.removeWhere((client) => client.id == id);
    await saveClientsToJson();
    update();
  }


  List<Client> get filteredClients {
    if (searchQuery.isEmpty) {
      return clients;
    } else {
      return clients.where((client) {
        return client.firstName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
            client.lastName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
            client.email.toLowerCase().contains(searchQuery.value.toLowerCase());
        // autres critères de recherche
      }).toList();
    }
  }

  Future<void> saveClientsToJson() async {
    final directory = await getApplicationDocumentsDirectory(); // Obtient le répertoire des documents
    final file = File('${directory.path}/clients.json'); // Utilisez ce chemin
    final String data = json.encode(clients.map((client) => client.toMap()).toList());
    await file.writeAsString(data);
  }

}
