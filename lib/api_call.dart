import 'package:http/http.dart' as http;
import 'dart:convert';

class Api_call {
  Future<double> Currency_val() async {
    var uri = Uri.parse(
        'https://api.currencyfreaks.com/v2.0/rates/latest?apikey=c047bf9d9976421b8d947780ea4700f7');
    var data = await http.get(uri);
    if (data.statusCode == 200) {
      return double.parse(jsonDecode(data.body)['rates']['INR']);
    } else {
      return 88.0;
    }
  }
}
