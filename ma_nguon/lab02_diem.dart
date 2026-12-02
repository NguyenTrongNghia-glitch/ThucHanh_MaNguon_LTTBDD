// Trả về điểm hợp lệ, hoặc null nếu không hợp lệ
double? parseScore(String text) {
  final value = double.tryParse(text.trim()); // bỏ khoảng trắng rồi chuyển sang số
  if (value == null) return null;             // không phải số (vd: abc, chuỗi rỗng)
  if (!value.isFinite) return null;           // loại NaN và Infinity
  if (value < 0 || value > 10) return null;   // ngoài miền [0, 10]
  return value;
}

// Chỉ dùng cho điểm đã hợp lệ
String classify(double score) {
  if (score >= 8) return 'Giỏi';
  if (score >= 6.5) return 'Khá';
  if (score >= 5) return 'Đạt';
  return 'Chưa đạt';
}

/*void main() {
  const inputs = ['8.5', 'abc', '-1', '11', 'NaN', '0'];

  for (final text in inputs) {
    final score = parseScore(text);
    print('$text => $score');
  }
}*/
void main() {
  const inputs = ['', '   ', 'Infinity', '10', '6.5', '8', '5', '4.9'];

  for (final text in inputs) {
    final score = parseScore(text);
    if (score == null) {
      print('$text => null');
    } else {
      print('$text => $score (${classify(score)})');
    }
  }
}