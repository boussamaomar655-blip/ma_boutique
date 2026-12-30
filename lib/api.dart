import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> chargerProduits() async {
  final response = await http.get(
    Uri.parse('https://dummyjson.com/products?limit=20'),
  );

  if (response.statusCode == 200) {
    final donnees = jsonDecode(response.body);
    return donnees['products'];
  } else {
    throw Exception('Erreur de chargement');
  }
}