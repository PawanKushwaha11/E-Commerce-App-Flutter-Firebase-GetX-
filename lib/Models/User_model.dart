class UserModel {
  final String name;
  final int price;
  final int qty;
  final String img;

  UserModel({
    required this.name,
    required this.price,
    required this.qty,
    required this.img,
  });
  Map<String, dynamic> tomap() {
    return {
      "uId": name,
      "username": price,
      "email": qty,
      "phone": img,
    };
  }
}
