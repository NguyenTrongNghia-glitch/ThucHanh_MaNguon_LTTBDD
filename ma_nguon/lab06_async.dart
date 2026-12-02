import 'student.dart';
import 'student_data.dart';

Future<List<Student>> fetchStudents({
  bool fail = false,
  String source = sampleJson,
}) async {
  await Future.delayed(const Duration(seconds: 1)); // giả lập chờ mạng
  if (fail) {
    throw Exception('Tải thất bại');
  }
  return decodeStudents(source);
}

Future<void> show({bool fail = false, String source = sampleJson}) async {
  print('Đang tải');
  try {
    final students = await fetchStudents(fail: fail, source: source);
    if (students.isEmpty) {
      print('Chưa có dữ liệu');
    } else {
      print(students.map((s) => s.name).join(', '));
    }
  } on FormatException {
    print('Dữ liệu không hợp lệ');
  } on ArgumentError catch (e) {
    print('Từ chối dữ liệu: ${e.message}');
  } catch (_) {
    print('Tải thất bại');
  } finally {
    print('Kết thúc tải');
  }
}

Future<void> main() async {
  await show();               // bình thường
  await show(fail: true);     // lỗi chủ động
  await show(source: '[]');   // danh sách rỗng

  await show(source: '[{"id": "SV01", "name": "An"');                          // JSON hỏng
  await show(source: '[{"id": "SV01", "name": "An", "score": 11}]');           // điểm ngoài miền
}