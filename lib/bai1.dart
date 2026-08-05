import 'dart:io';
void main() {
  List<Student> students = [];

  while (true) {
    print("1. Thêm học sinh");
    print("2. Hiển thị danh sách học sinh");
    print("3. Tìm học sinh có điểm trung bình cao nhất");
    print("4. Thoát");
    stdout.write("Nhập lựa chọn: ");
    var option = stdin.readLineSync();
    if(option == "1") {
      print("Nhập tên học sinh:");
      String name = stdin.readLineSync()!;
      print("Nhập điểm Toán:");
      double diemToan = double.tryParse(stdin.readLineSync()!) ?? 0;
      print("Nhập điểm Lý:");
      double diemLy = double.tryParse(stdin.readLineSync()!) ?? 0;
      print("Nhập điểm Hóa:");
      double diemHoa = double.tryParse(stdin.readLineSync()!) ?? 0;

      Student student = Student(name, diemToan, diemLy, diemHoa);
      students.add(student);
    } else if(option == "2") {
      if (students.isEmpty) {
        print("Chưa có học sinh nào.");
      }
      for (var student in students) {
        print("tên: $student.name");
        print("Điểm Toán: ${student.diemToan}");
        print("Điểm Lý: ${student.diemLy}");
        print("Điểm Hóa: ${student.diemHoa}");
        print("Điểm trung bình: ${student.getDiemTrungBinh()}");
        print("Học lực: ${student.getHocLuc()}");
        print("---");
      }
    } else if (option == "3") {
      if (students.isEmpty) {
        print("Chưa có học sinh nào.");
      } else {
        if(students.isEmpty) {
          print("Chưa có học sinh nào.");
          continue;
        } 
        var student = students.reduce((a, b) => a.getDiemTrungBinh() > b.getDiemTrungBinh() ? a : b);
        print("Học sinh có điểm trung bình cao nhất:");
        print("Tên: ${student.name}");
        print("Điểm trung bình: ${student.getDiemTrungBinh()}");
        print("Học lực: ${student.getHocLuc()}");
      }
    } else if (option == "4") {
      print("Đã thoát chương trình.");
      break;
    } else {
      print("Lựa chọn không hợp lệ. Vui lòng thử lại.");
    }
  }
}

class Student {
    String name;
    double diemToan;
    double diemLy; 
    double diemHoa;

    Student(this.name, this.diemToan, this.diemLy, this.diemHoa);

    double getDiemTrungBinh() {
        return (diemToan + diemLy + diemHoa) / 3;
    }
    String getHocLuc() {
        double diemTB = getDiemTrungBinh();
        if (diemTB >= 8) {
            return "Giỏi";
        } else if (diemTB >= 6.5) {
            return "Khá";
        } else if (diemTB >= 5) {
            return "Trung bình";
        } else {
            return "Yếu";
        }
    }
}
