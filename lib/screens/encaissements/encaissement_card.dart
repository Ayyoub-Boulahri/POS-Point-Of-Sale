import 'package:flutter/material.dart';
import 'package:pos/constants/app_colors.dart';
import '../../model/encaissement.dart';

class EncaissementCard extends StatelessWidget {
  final Encaissement encaissement;
  final VoidCallback onCardTap;
  final VoidCallback onCloseTap;

  const EncaissementCard({
    super.key,
    required this.encaissement,
    required this.onCardTap,
    required this.onCloseTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onCardTap,
      child: Card(
        elevation: 6,
        shadowColor: Colors.blueGrey.withOpacity(0.5),
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${encaissement.montant.toStringAsFixed(2)} MAD - Transfert: ${encaissement.transfer} MAD',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Ouvert par: ${encaissement.ouvertPar}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          'le ${encaissement.formattedDateOuverture}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      encaissement.estOuvert ? Icons.lock_open : Icons.lock,
                      color: encaissement.estOuvert ? Colors.green : Colors.red,
                      size: 30,
                    ),
                    onPressed: encaissement.estOuvert ? onCloseTap : null,
                  ),
                ],
              ),
              if (!encaissement.estOuvert)
                Text(
                  'Fermé le ${encaissement.formattedDateFermeture}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.red[300],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
