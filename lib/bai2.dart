import 'dart:io';

void main() {
  List<Product> products = [];
  while(true) {
    print("1. Thêm sản phẩm");
    print("2. Hiển thị danh sách sản phẩm");
    print("3. Tìm sản phẩm theo tên");
    print("4. Bán hàng");
    print("5. Thoát");
    print("Nhập lựa chọn: ");
    var option = stdin.readLineSync();

    if(option == "1") {
      print("Nhập tên sản phẩm:");
      String name = stdin.readLineSync()!;
      print("Nhập giá sản phẩm:");
      double price = double.tryParse(stdin.readLineSync()!) ?? 0;
      print("Nhập số lượng:");
      int quantity = int.tryParse(stdin.readLineSync()!) ?? 0;
      Product product = Product(name, price, quantity);
      products.add(product);
    } 
    if(option == "2") {
      if (products.isEmpty) {
        print("Chưa có sản phẩm nào.");
        continue;
      }
      for (var product in products) {
        print("Tên: ${product.name}, Giá: ${product.price}, Số lượng: ${product.quantity}");
      }
    } 
    if(option == "3") {
      print("Nhập tên sản phẩm cần tìm:");
      String searchName = stdin.readLineSync()!;
      for (var product in products) {
        if ((product.name ?? "").trim() == (searchName ?? "").trim()) {
          print("Tên: ${product.name}, Giá: ${product.price}, Số lượng: ${product.quantity}");
        }
      }
    }  
    if(option == "4") {
      print("Nhập tên sản phẩm cần bán:");
      String sellName = stdin.readLineSync()!;
      print("Nhập số lượng cần bán:");
      int quantity = int.tryParse(stdin.readLineSync()!) ?? 0;
      for (var product in products) {
        if ((product.name ?? "").trim() == (sellName ?? "").trim()) {
          if (product.quantity > 0) {
            product.quantity -= quantity;
            print("Bán thành công $quantity sản phẩm ${product.name}, Số lượng còn lại: ${product.quantity}");
          } else {
            print("Số lượng không đủ để bán.");
          }
        }  else {
          print("Không tìm thấy sản phẩm.");
        }
      }
    } 
    if(option == "5") {
      print("Đã thoát chương trình.");
      break;
    }
  } 
}


class Product {
  final String name;
  final double price;
  int quantity;

  Product(this.name, this.price, this.quantity);
}