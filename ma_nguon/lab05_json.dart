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
  final data = jsonDecode(source); // JSON hỏng thì tự ném FormatException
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

void run(String label, String source) {
  print('--- $label ---');
  try {
    final students = decodeStudents(source);
    final passed = students.where((s) => s.passed).toList();
    print(passed.map((s) => s.name).join(', '));
    print(jsonEncode(passed.map((s) => s.toJson()).toList()));
  } on FormatException {
    print('Dữ liệu không hợp lệ');
  } on ArgumentError catch (e) {
    print('Từ chối dữ liệu: ${e.message}');
  }
}

/*void main() {
  run('Dữ liệu mẫu', sampleJson);
}*/
void main() {
  run('Dữ liệu mẫu', sampleJson);
  run('JSON hỏng', '[{"id": "SV01", "name": "An"');
  run('Thiếu name', '[{"id": "SV01", "score": 8}]');
  run('Score là chuỗi', '[{"id": "SV01", "name": "An", "score": "8"}]');
  run('Mảng rỗng', '[]');
  run('Score kiểu int và double',
      '[{"id": "SV01", "name": "An", "score": 9}, {"id": "SV02", "name": "Bình", "score": 7.5}]');
  run('Điểm ngoài miền', '[{"id": "SV01", "name": "An", "score": 11}]');
  run('Gốc không phải mảng', '{"id": "SV01"}');
}