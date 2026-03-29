import 'dart:io';

class SinhVien {
  String name;
  double diemToan;
  double diemLy;
  double diemHoa;
  double diemTB = 0;
  String hocLuc = '';

  SinhVien(this.name, this.diemToan, this.diemLy, this.diemHoa) {
    diemTB = (diemToan + diemLy + diemHoa) / 3;
    hocLuc = xepLoai(diemTB);
  }

  static String xepLoai(double dtb) {
    if (dtb < 5) return "Kém";
    if (dtb < 7) return "Khá";
    if (dtb < 9) return "Giỏi";
    return "Xuất sắc";
  }
}

List<SinhVien> danhSach = [];

void themSinhVien() {
  stdout.write("Nhập họ tên: ");
  String ten = stdin.readLineSync()!;
  stdout.write("Điểm Toán: ");
  double toan = double.parse(stdin.readLineSync()!);
  stdout.write("Điểm Lý: ");
  double ly = double.parse(stdin.readLineSync()!);
  stdout.write("Điểm Hóa: ");
  double hoa = double.parse(stdin.readLineSync()!);

  danhSach.add(SinhVien(ten, toan, ly, hoa));
}

void hienThi() {
  print("\nDanh sách sinh viên:");
  for (var sv in danhSach) {
    print(
      "${sv.name} - ĐTB: ${sv.diemTB.toStringAsFixed(2)} - Học lực: ${sv.hocLuc}",
    );
  }
}

void timMax() {
  if (danhSach.isEmpty) {
    print("Danh sách trống!");
    return;
  }
  var svMax = danhSach.reduce((a, b) => a.diemTB > b.diemTB ? a : b);
  print(
    "\nSinh viên có ĐTB cao nhất: ${svMax.name} (${svMax.diemTB.toStringAsFixed(2)})",
  );
}

void main() {
  while (true) {
    print("\n--- MENU ---");
    print("1. Thêm sinh viên");
    print("2. Hiển thị danh sách");
    print("3. Tìm sinh viên có ĐTB cao nhất");
    print("4. Thoát");
    stdout.write("Chọn chức năng: ");
    String? chon = stdin.readLineSync();

    switch (chon) {
      case "1":
        themSinhVien();
        break;
      case "2":
        hienThi();
        break;
      case "3":
        timMax();
        break;
      case "4":
        print("Thoát chương trình.");
        return;
      default:
        print("Lựa chọn không hợp lệ!");
    }
  }
}
