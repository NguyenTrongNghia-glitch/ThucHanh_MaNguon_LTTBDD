// Các hàm kiểm tra dữ liệu, ném ArgumentError khi sai
String _cleanText(String value, String field) {
  final text = value.trim();
  if (text.isEmpty) {
    throw ArgumentError.value(value, field, 'Không được rỗng');
  }
  return text;
}

double _checkScore(double score) {
  if (!score.isFinite || score < 0 || score > 10) {
    throw ArgumentError.value(score, 'score', 'Điểm phải nằm trong [0, 10]');
  }
  return score;
}

class Student {
  final String id;
  final String name;
  final double score;
  final String? email;

  Student({
    required String id,
    required String name,
    required double score,
    this.email,
  })  : id = _cleanText(id, 'id'),
        name = _cleanText(name, 'name'),
        score = _checkScore(score);

  bool get passed => score >= 5;
}

void main() {
  final an = Student(id: 'SV01', name: 'An', score: 8);
  print('${an.id} - ${an.name} - ${an.passed}');
  print(an.email ?? 'Chưa có email');

  for (final s in [-1.0, 11.0, double.nan]) {
    try {
      Student(id: 'SV02', name: 'Bình', score: s);
    } on ArgumentError {
      print('Từ chối điểm: $s');
    }
  }
    print('--- Ca biên ---');
  try {
    Student(id: 'SV03', name: '   ', score: 7);
  } on ArgumentError {
    print('Từ chối tên rỗng');
  }

  final low = Student(id: ' SV04 ', name: ' Dũng ', score: 0);
  print('${low.id} - ${low.name} - ${low.passed}');   // SV04 - Dũng - false

  final top = Student(id: 'SV05', name: 'Em', score: 10);
  print('${top.id} - ${top.name} - ${top.passed}');   // SV05 - Em - true
}