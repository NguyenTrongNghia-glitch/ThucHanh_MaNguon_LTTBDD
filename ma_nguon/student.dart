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

  factory Student.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final name = json['name'];
    final score = json['score'];
    final email = json['email'];

    if (id is! String) throw const FormatException('id phải là chuỗi');
    if (name is! String) throw const FormatException('name phải là chuỗi');
    if (score is! num) throw const FormatException('score phải là số');
    if (email != null && email is! String) {
      throw const FormatException('email phải là chuỗi hoặc null');
    }

    return Student(
      id: id,
      name: name,
      score: score.toDouble(),
      email: email as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'score': score,
        if (email != null) 'email': email,
      };

  bool get passed => score >= 5;
}