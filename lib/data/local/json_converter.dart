import 'dart:convert';
import 'package:drift/drift.dart';

class ListConverter extends TypeConverter<List<dynamic>, String> {
  const ListConverter();

  @override
  List<dynamic> fromSql(String fromDb) {
    return jsonDecode(fromDb) as List<dynamic>;
  }

  @override
  String toSql(List<dynamic> value) {
    return jsonEncode(value);
  }
}
