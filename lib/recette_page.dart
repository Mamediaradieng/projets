import 'package:flutter/material.dart';
import 'detail_page.dart';

class RecettePage extends StatefulWidget {
  const RecettePage({super.key});

  @override
  State<RecettePage> createState() => _RecettePageState();
}

class _RecettePageState extends State<RecettePage> {
  List recettes = [
    {
      "nom": "Tacos",
      "image": "assets/images/tacos.png",
      "prix": 1500,
      "composants": ["Poulet,Fromage", "Salade,Sauce"]
    },
    {
      "nom": "thieboudiene.png",
      "image": "assets/images/thieboudiene.png",
      "prix": 3000,
      "composants": ["Rig,l'huile, POISSON","LEGUMES"]
    },
    {
      "nom": "robe.png",
      "image": "assets/images/robe.png",
      "prix": 50000,
      "composants": ["soi paris,broder"]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🍔 Recettes"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: recettes.length,
        itemBuilder: (context, index) {
          final recette = recettes[index];

          return Card(
            elevation: 5,
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),

              // IMAGE
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  recette["image"],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),

              // NOM + PRIX
              title: Text(
                recette["nom"],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                "${recette["prix"]} FCFA",
                style: const TextStyle(color: Colors.grey),
              ),

              // ICON
              trailing: const Icon(Icons.arrow_forward_ios),

              // NAVIGATION DETAIL
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      nom: recette["nom"],
                      image: recette["image"],
                      prix: recette["prix"].toDouble(),
                      composants:
                      List<String>.from(recette["composants"]),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}