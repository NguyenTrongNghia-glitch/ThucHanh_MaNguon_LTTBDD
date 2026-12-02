typedef Entry = ({String name, double score});

// Lọc người có điểm >= 5, sắp xếp giảm dần
List<Entry> passedSorted(List<Entry> items) {
  final result = items.where((e) => e.score >= 5).toList(); // toList tạo danh sách MỚI
  result.sort((a, b) => b.score.compareTo(a.score));        // b so với a => giảm dần
  return result;
}

// Chuỗi tên, ngăn cách bằng dấu phẩy
String namesText(List<Entry> items) {
  if (items.isEmpty) return 'Không có ai đạt';
  return items.map((e) => e.name).join(', ');
}

// Trung bình toàn danh sách, danh sách rỗng thì báo không có dữ liệu
String averageText(List<Entry> items) {
  if (items.isEmpty) return 'Chưa có dữ liệu';
  final total = items.fold<double>(0, (sum, e) => sum + e.score);
  final avg = total / items.length;
  return 'Điểm trung bình: ${avg.toStringAsFixed(2)}';
}

/*void main() {
  final students = <Entry>[
    (name: 'An', score: 8.0),
    (name: 'Bình', score: 4.5),
    (name: 'Chi', score: 6.5),
  ];

  print(namesText(passedSorted(students)));
  print(averageText(students));
}*/
void main() {
  final students = <Entry>[
    (name: 'An', score: 8.0),
    (name: 'Bình', score: 4.5),
    (name: 'Chi', score: 6.5),
  ];

  print('--- Ca chuẩn ---');
  print(namesText(passedSorted(students)));
  print(averageText(students));

  print('--- Danh sách rỗng ---');
  print(namesText(passedSorted([])));
  print(averageText([]));

  print('--- Một sinh viên ---');
  final one = <Entry>[(name: 'Dũng', score: 5.0)];
  print(namesText(passedSorted(one)));
  print(averageText(one));

  print('--- Tất cả dưới 5 ---');
  final low = <Entry>[(name: 'Em', score: 3.0), (name: 'Phúc', score: 4.9)];
  print(namesText(passedSorted(low)));
  print(averageText(low));

  print('--- Danh sách gốc có bị đổi không? ---');
  print(students.map((e) => e.name).join(', ')); // phải vẫn là An, Bình, Chi
}