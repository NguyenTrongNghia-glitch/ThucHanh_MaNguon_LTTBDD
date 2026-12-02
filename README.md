# Thực hành ngôn ngữ lập trình Dart

Học phần: Lập trình di động với Flutter

## 1. Môi trường

| Mục | Giá trị |
|---|---|
| Dart SDK | 3.14.0 (stable), windows_x64 |
| Flutter | 3.50.0 (stable) |
| Hệ điều hành | Windows 11 (25H2) |
| Trình soạn thảo | VS Code, extension Dart |
| Thư mục làm bài | `N:\LTTBDD\Thuchanh` |

Kiểm tra bằng terminal:

```
PS N:\LTTBDD\Thuchanh> dart --version
Dart SDK version: 3.14.0 (stable) (Wed Nov 4 16:28:39 2026 -0800) on "windows_x64"
```

`flutter doctor` báo Flutter, Windows, Android toolchain, Chrome, thiết bị và mạng đều `[√]`. Mục Visual Studio có `[!]` (thiếu thành phần "Desktop development with C++"). Mục này chỉ cần để build ứng dụng Windows desktop, không ảnh hưởng đến các bài Dart console trong tài liệu này.

Lần chạy `dart run` đầu tiên Dart in thông báo về telemetry. Đây là thông báo thông thường, không phải lỗi.

## 2. Cấu trúc thư mục

```
Thuchanh/
├── README.md
└── ma_nguon/
    ├── lab01_ho_so.dart
    ├── lab02_diem.dart
    ├── lab03_danh_sach.dart
    ├── lab04_student.dart
    ├── lab05_json.dart
    ├── lab06_async.dart
    ├── student.dart          (lớp Student dùng chung cho lab 05, 06)
    └── student_data.dart     (sampleJson và decodeStudents dùng chung cho lab 06)
```

`student.dart` và `student_data.dart` là file dùng chung, không chạy riêng.

## 3. Cách chạy

Mở terminal tại thư mục `Thuchanh` rồi chạy từng bài:

```
dart run ma_nguon/lab01_ho_so.dart
dart run ma_nguon/lab02_diem.dart
dart run ma_nguon/lab03_danh_sach.dart
dart run ma_nguon/lab04_student.dart
dart run ma_nguon/lab05_json.dart
dart run ma_nguon/lab06_async.dart
```

---

## Lab 01 - Hồ sơ sinh viên

Nội dung: biến, hàm `average` và `passed`, nội suy chuỗi, `String?` với toán tử `??`.

**Kết quả chạy (dữ liệu mẫu: điểm 7 và 9, email null):**

```
SV01 - An - 8.0 - Đạt
Chưa có email
```

Khớp với kết quả mong đợi của đề.

**Ca kiểm tra:**

| Ca | Kết quả |
|---|---|
| Điểm 7 và 9, email null | `SV01 - An - 8.0 - Đạt` và `Chưa có email` |
| Điểm 4 và 4 | `SV01 - An - 4.0 - Chưa đạt` |
| Điểm trung bình đúng bằng 5 (5 và 5) | `SV01 - An - 5.0 - Đạt` |
| Email có giá trị (`an@example.com`) | dòng thứ hai in `an@example.com` thay cho `Chưa có email` |

**Giải thích kết quả khi đổi điểm:** Khi đổi hai điểm thành 4 và 4, trung bình là 4.0, nhỏ hơn 5 nên điều kiện `score >= 5` trong hàm `passed` trả về false, vì vậy kết quả đổi từ Đạt thành Chưa đạt. Khi trung bình đúng bằng 5, điều kiện `>=` vẫn đúng nên kết quả là Đạt (ca biên).

**Lỗi cần tránh và cách sửa:** Nếu khai báo `String email;` (thiếu dấu `?`), trình biên dịch báo lỗi vì biến không-null phải được gán giá trị trước khi dùng. Email là thông tin có thể chưa có nên phải khai báo `String? email;`, rồi dùng `email ?? 'Chưa có email'` để hiển thị giá trị mặc định khi null.

---

## Lab 02 - Kiểm tra điểm nhập

Nội dung: `double.tryParse`, `trim`, kiểm tra `isFinite` và miền [0, 10], hàm `classify`.

**Kết quả chạy với 6 giá trị của đề:**

```
8.5 => 8.5
abc => null
-1 => null
11 => null
NaN => null
0 => 0.0
```

Khớp với kết quả mong đợi của đề.

**Kết quả khi thêm phân loại `classify` cho điểm hợp lệ:**

```
8.5 => 8.5 (Giỏi)
abc => null
-1 => null
11 => null
NaN => null
0 => 0.0 (Chưa đạt)
```

**Ca biên (chuỗi rỗng, khoảng trắng, Infinity, 10, 6.5, 8, 5, 4.9):**

```
 => null
    => null
Infinity => null
10 => 10.0 (Giỏi)
6.5 => 6.5 (Khá)
8 => 8.0 (Giỏi)
5 => 5.0 (Đạt)
4.9 => 4.9 (Chưa đạt)
```

Nhận xét: chuỗi rỗng và chuỗi toàn khoảng trắng đều trả về `null` (dòng đầu và dòng thứ hai). Các điểm biên 8, 6.5, 5 rơi đúng vào mức Giỏi, Khá, Đạt, còn 4.9 là Chưa đạt, đúng quy ước `>= 8`, `>= 6.5`, `>= 5`.

**Lỗi cần tránh và cách sửa:** Nếu bỏ kiểm tra `isFinite`, giá trị `NaN` lọt qua và hàm trả về `NaN` thay vì `null`, vì `NaN < 0` và `NaN > 10` đều là false nên các điều kiện kiểm tra miền không chặn được. Tương tự, `Infinity` được `tryParse` đọc thành số. Cách sửa: thêm `if (!value.isFinite) return null;` trước khi kiểm tra miền.

---

## Lab 03 - Danh sách điểm

Nội dung: `where`, `toList`, `sort`, `map`, `join`, `fold`. Danh sách mẫu: An 8.0, Bình 4.5, Chi 6.5.

**Kết quả chạy (nhiều ca):**

```
--- Ca chuẩn ---
An, Chi
Điểm trung bình: 6.33
--- Danh sách rỗng ---
Không có ai đạt
Chưa có dữ liệu
--- Một sinh viên ---
Dũng
Điểm trung bình: 5.00
--- Tất cả dưới 5 ---
Không có ai đạt
Điểm trung bình: 3.95
--- Danh sách gốc có bị đổi không? ---
An, Bình, Chi
```

Nhận xét:
- Ca chuẩn khớp kết quả mong đợi của đề (`An, Chi` và `Điểm trung bình: 6.33`).
- Danh sách rỗng in `Chưa có dữ liệu`, không chia cho 0.
- Danh sách gốc vẫn là `An, Bình, Chi` sau khi lọc và sắp xếp, vì chỉ sắp xếp trên danh sách mới tạo bởi `where(...).toList()`.

**Lỗi cần tránh và cách sửa:** Nếu gọi `sort` trực tiếp trên danh sách gốc, thứ tự của danh sách gốc bị thay đổi (vì `sort` sửa ngay danh sách được gọi), trái với yêu cầu giữ nguyên dữ liệu gốc. Cách sửa: chỉ sắp xếp danh sách đã lọc, là bản sao mới do `where(...).toList()` tạo ra.

---

## Lab 04 - Mô hình Student

Nội dung: lớp `Student` với thuộc tính `final`, constructor tham số tên (`required`), danh sách khởi tạo để trim và kiểm tra, getter `passed`, ném `ArgumentError`.

**Kết quả chạy (ca chính của đề):**

```
SV01 - An - true
Chưa có email
Từ chối điểm: -1.0
Từ chối điểm: 11.0
Từ chối điểm: NaN
```

Khớp với kết quả mong đợi của đề.

**Ca biên (tên chỉ có khoảng trắng, điểm 0, điểm 10):**

```
--- Ca biên ---
Từ chối tên rỗng
SV04 - Dũng - false
SV05 - Em - true
```

Nhận xét:
- Tên `'   '` bị từ chối.
- `id: ' SV04 '` và `name: ' Dũng '` được trim thành `SV04` và `Dũng`.
- Điểm 0 và điểm 10 đều hợp lệ: 0 cho `passed = false`, 10 cho `passed = true`.
- Việc kiểm tra dùng `ArgumentError` chứ không dùng `assert`, vì `assert` chỉ chạy ở chế độ debug.

**Lỗi cần tránh và cách sửa:** Nếu quên `trim()` khi chuẩn hóa, tên `' Dũng '` giữ nguyên khoảng trắng hai đầu và tên chỉ có khoảng trắng không bị coi là rỗng. Cách sửa: gọi `value.trim()` trong hàm `_cleanText` trước khi kiểm tra `isEmpty`.

---

## Lab 05 - Đọc và ghi JSON

Nội dung: `dart:convert`, `jsonDecode`, `jsonEncode`, `Student.fromJson`, `Student.toJson`, phân biệt `FormatException` (sai cấu trúc hoặc kiểu) và `ArgumentError` (điểm ngoài miền).

**Kết quả chạy:**

```
--- Dữ liệu mẫu ---
An, Chi
[{"id":"SV01","name":"An","score":8.0},{"id":"SV03","name":"Chi","score":6.5}]
--- JSON hỏng ---
Dữ liệu không hợp lệ
--- Thiếu name ---
Dữ liệu không hợp lệ
--- Score là chuỗi ---
Dữ liệu không hợp lệ
--- Mảng rỗng ---

[]
--- Score kiểu int và double ---
An, Bình
[{"id":"SV01","name":"An","score":9.0},{"id":"SV02","name":"Bình","score":7.5}]
--- Điểm ngoài miền ---
Từ chối dữ liệu: Điểm phải nằm trong [0, 10]
--- Gốc không phải mảng ---
Dữ liệu không hợp lệ
```

Nhận xét:
- Dữ liệu mẫu khớp đề: tên `An, Chi`, JSON đầu ra có 2 đối tượng SV01 và SV03 với score 8.0 và 6.5. Điểm `8` (kiểu int) trong JSON đầu vào được đổi thành `8.0` nhờ `toDouble()`.
- JSON hỏng, thiếu `name`, `score` là chuỗi và gốc không phải mảng đều in `Dữ liệu không hợp lệ` (`FormatException`).
- Mảng rỗng `[]` không gây lỗi: dòng tên trống và JSON đầu ra là `[]`.
- Điểm 11 bị từ chối bằng `ArgumentError` của lớp `Student`.
- `score` kiểu int (9) và double (7.5) đều đọc được.

**Lỗi đã sửa:** Khi tách lớp `Student` ra file `student.dart`, ban đầu hai phần `fromJson` và `toJson` được đặt ngoài lớp và file thiếu lớp `Student`, nên VS Code báo hơn 9 lỗi (gạch đỏ) ở `id`, `name`, `score`, `email`, `Student(...)`. Cách sửa: chép đầy đủ hai hàm `_cleanText`, `_checkScore` và lớp `Student`, đặt `fromJson`, `toJson` bên trong lớp, trước dấu `}` đóng lớp. Sau khi lưu file, các gạch đỏ biến mất.

---

## Lab 06 - Tải dữ liệu mô phỏng

Nội dung: `Future`, `async`, `await`, `Future.delayed` (1 giây), `try/catch/finally`. Đây chỉ là mô phỏng, không gọi máy chủ hay API thật.

**Kết quả chạy (3 ca của đề: bình thường, `fail: true`, `source: '[]'`):**

```
Đang tải
An, Bình, Chi
Kết thúc tải
Đang tải
Tải thất bại
Kết thúc tải
Đang tải
Chưa có dữ liệu
Kết thúc tải
```

Khớp với kết quả mong đợi của đề.

**Ca kiểm tra thêm (source hỏng, score ngoài miền):**

```
Đang tải
Dữ liệu không hợp lệ
Kết thúc tải
Đang tải
Từ chối dữ liệu: Điểm phải nằm trong [0, 10]
Kết thúc tải
```

Nhận xét: ở cả 5 ca đều có `Đang tải` ở đầu và `Kết thúc tải` ở cuối, vì khối `finally` luôn chạy dù thành công hay lỗi. Các nhánh `on FormatException` và `on ArgumentError` được đặt trước nhánh chung `catch (_)` để không bị nuốt mất.

**Lỗi cần tránh và cách sửa:** Nếu quên `await` trước các lệnh `show(...)` trong `main`, các lần tải chạy chồng lên nhau: các dòng `Đang tải` in dồn lên đầu rồi kết quả của các ca xen kẽ lộn xộn. Cách sửa: khai báo `main` là `async` và thêm `await` trước mỗi lệnh `show(...)` để mỗi ca chạy xong mới sang ca tiếp theo.

---

## Ghi chú chung

- Dữ liệu dùng trong bài chỉ là dữ liệu mẫu (An, Bình, Chi, Dũng, Em), không dùng tên, email hay điểm thật của sinh viên.
- Phân loại điểm (Giỏi, Khá, Đạt, Chưa đạt) là quy ước phục vụ lập trình trong bài tập, không thay thế quy chế học vụ.
