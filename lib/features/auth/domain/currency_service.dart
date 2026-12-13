import 'dart:convert';
import 'package:http/http.dart' as http;

class CurrencyService {
  Future<double> getUsdToEgp() async {
    final response = await http.get(
      Uri.parse('https://open.er-api.com/v6/latest/USD'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load exchange rate');
    }

    final data = jsonDecode(response.body);
    return (data['rates']['EGP'] as num).toDouble();
  }
}