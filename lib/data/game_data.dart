import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

/// Lee un archivo JSON y devuelve su lista de opciones.
/// Por ejemplo, loadOptions('razas') lee assets/data/razas.json.
Future<List<dynamic>> loadOptions(String fileName) async {
  final text = await rootBundle.loadString('assets/data/$fileName.json');
  return jsonDecode(text) as List<dynamic>;
}
