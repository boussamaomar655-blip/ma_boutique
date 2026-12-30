import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'my_drawer.dart';
import 'produits_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<String> getNom() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('nom') ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ma Boutique"),
        backgroundColor: Colors.green,
      ),

      drawer: const MyDrawer(),

      body: Center(
        child: FutureBuilder<String>(
          future: getNom(),
          builder: (context, snapshot) {
            final nom = snapshot.data ?? '';

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Bonjour, $nom !",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                const Text("Découvrez nos produits"),

                const SizedBox(height: 20),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ProduitsPage(),
                      ),
                    );
                  },
                  child: const Text("Voir les produits"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}