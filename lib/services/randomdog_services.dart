import 'package:flutter_api/models/randomdog_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RandomdogService {
  static const String urlBase =
      "https://dog.ceo/api/breeds/image/random";

  Future<RandomDogModel> getRandomDog() async {
    final response = await http.get(Uri.parse(urlBase));
    print('Response body: ${response.body}'); 

    if (response.statusCode == 200) {
      return RandomDogModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load time info");
    }
  }
}

