import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'detail_produit_page.dart';
class ProduitsPage extends StatefulWidget {
  const ProduitsPage({super.key});

  @override
  State<ProduitsPage> createState() => _ProduitsPageState();
}

class _ProduitsPageState extends State<ProduitsPage> {
  List<dynamic> produits = [];
  bool loading = true;
  String erreur = '';

  @override
  void initState() {
    super.initState();
    chargerProduits();
  }

  Future<void> chargerProduits() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products?limit=20'),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        setState(() {
          produits = data['products'];
          loading = false;
        });
      } else {
        setState(() {
          erreur = 'Erreur de chargement';
          loading = false;
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        erreur = 'Erreur de connexion';
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Liste des produits"),
        backgroundColor: Colors.green,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : erreur.isNotEmpty
              ? Center(child: Text(erreur))
              : ListView.builder(
                  itemCount: produits.length,
                  itemBuilder: (context, index) {
                    final produit = produits[index];

                    return Card(
                      margin: const EdgeInsets.all(8),
                      child: ListTile( onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DetailProduitPage(produit: produit),
      ),
    );
  },

                        leading: Image.network(
                          produit['thumbnail'],
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        title: Text(produit['title']),
                        subtitle: Text(
                          "${produit['price']} \$",
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}