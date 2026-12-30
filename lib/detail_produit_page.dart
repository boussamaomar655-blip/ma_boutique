import 'package:flutter/material.dart';

class DetailProduitPage extends StatefulWidget {
  final Map<String, dynamic> produit;

  const DetailProduitPage({
    super.key,
    required this.produit,
  });

  @override
  State<DetailProduitPage> createState() =>
      _DetailProduitPageState();
}

class _DetailProduitPageState
    extends State<DetailProduitPage> {

  int quantite = 1;

  @override
  Widget build(BuildContext context) {
    double prix = (widget.produit['price'] as num).toDouble();
    int stock = widget.produit['stock'];
    double total = prix * quantite;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Détail du produit"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(
              widget.produit['thumbnail'],
              height: 200,
              webHtmlElementStrategy:
                  WebHtmlElementStrategy.fallback,
            ),

            const SizedBox(height: 20),

            Text(
              widget.produit['title'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text("Prix : $prix USD"),

            Text("Stock : $stock"),

            const SizedBox(height: 20),

            const Text("Quantité"),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (quantite > 1) {
                      setState(() => quantite--);
                    }
                  },
                  icon: const Icon(
                    Icons.remove_circle,
                    color: Colors.orange,
                  ),
                ),

                Text(
                  "$quantite",
                  style: const TextStyle(fontSize: 24),
                ),

                IconButton(
                  onPressed: () {
                    if (quantite < stock) {
                      setState(() => quantite++);
                    }
                  },
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Text(
              "Total : ${total.toStringAsFixed(2)} USD",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "$quantite × ${widget.produit['title']} ajouté(s) au panier",
                    ),
                  ),
                );
              },
              child: const Text("Ajouter au panier"),
            ),
          ],
        ),
      ),
    );
  }
}