import 'dart:io';

class SanPham {
  String ten;
  double gia;
  int soLuong;

  SanPham(this.ten, this.gia, this.soLuong);
}

List<SanPham> danhSach = [];
void themSanPham() {
  stdout.write('Nhập tên sản phẩm: ');
  String ten = stdin.readLineSync()!;
  stdout.write('Nhập giá sản phẩm: ');
  double gia = double.parse(stdin.readLineSync()!);
  stdout.write('Nhập số lượng sản phẩm: ');
  int soLuong = int.parse(stdin.readLineSync()!);

  danhSach.add(SanPham(ten, gia, soLuong));
}

void hienThiDanhSach() {
  print('Danh sách sản phẩm:');
  for (var sp in danhSach) {
    print('Tên: ${sp.ten} - Giá: ${sp.gia} - Số lượng: ${sp.soLuong}');
  }
}

void timKiem() {
  stdout.write('Nhập tên sản phẩm cần tìm: ');
  String ten = stdin.readLineSync()!;
  var ketQua = danhSach
      .where((sp) => sp.ten.toLowerCase() == ten.toLowerCase())
      .toList();
  if (ketQua.isEmpty) {
    print('Không tìm thấy sản phẩm nào với tên "$ten".');
  } else {
    print('Kết quả tìm kiếm:');
    for (var sp in ketQua) {
      print('Tên: ${sp.ten} - Giá: ${sp.gia} - Số lượng: ${sp.soLuong}');
    }
  }
}

void banSanPham() {
  stdout.write('Nhập tên sản phẩm cần bán: ');
  String ten = stdin.readLineSync()!;
  stdout.write('Nhập số lượng cần bán: ');
  int soLuongBan = int.parse(stdin.readLineSync()!);

  var sp = danhSach.firstWhere(
    (s) => s.ten.toLowerCase() == ten.toLowerCase(),
    orElse: () => SanPham('', 0, 0),
  );
  if (sp.ten == '') {
    print('Không tìm thấy sản phẩm "$ten".');
    return;
  }
  if (sp.soLuong >= soLuongBan) {
    sp.soLuong -= soLuongBan;
    print("Đã bán $soLuongBan ${sp.ten}. Số lượng còn lại: ${sp.soLuong}");
  } else {
    print("Không đủ hàng trong kho!");
  }
}

void main() {
  while (true) {
    print('\n--- MENU ---');
    print('1. Thêm sản phẩm');
    print('2. Hiển thị danh sách sản phẩm');
    print('3. Tìm kiếm sản phẩm');
    print('4. Bán sản phẩm');
    print('5. Thoát');
    stdout.write('Chọn chức năng: ');
    String? chon = stdin.readLineSync();

    switch (chon) {
      case '1':
        themSanPham();
        break;
      case '2':
        hienThiDanhSach();
        break;
      case '3':
        timKiem();
        break;
      case '4':
        banSanPham();
        break;
      case '5':
        print('Thoát chương trình. Tạm biệt!');
        return;
      default:
        print('Lựa chọn không hợp lệ. Vui lòng chọn lại.');
    }
  }
}
