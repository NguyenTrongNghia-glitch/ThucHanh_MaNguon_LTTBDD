double average(double a, double b) => (a + b) / 2;

bool passed(double score) => score >= 5;

void main() {
  const id = 'SV01';
  const name = 'An';
  const score1 = 7.0;
  const score2 = 9.0;
  String? email;

  final avg = average(score1, score2);
  final status = passed(avg) ? 'Đạt' : 'Chưa đạt';

  print('$id - $name - ${avg.toStringAsFixed(1)} - $status');
  print(email ?? 'Chưa có email');
}