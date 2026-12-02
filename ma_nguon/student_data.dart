import 'dart:convert';
import 'student.dart';

const sampleJson = '''
[
  {"id": "SV01", "name": "An",   "score": 8},
  {"id": "SV02", "name": "Bình", "score": 4.5},
  {"id": "SV03", "name": "Chi",  "score": 6.5}
]
''';

List<Student> decodeStudents(String source) {
  final data = jsonDecode(source);
  if (data is! List) {
    throw const FormatException('Gốc JSON phải là một mảng');
  }
  return data.map((item) {
    if (item is! Map<String, dynamic>) {
      throw const FormatException('Mỗi phần tử phải là một đối tượng');
    }
    return Student.fromJson(item);
  }).toList();
}