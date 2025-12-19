class CartItem {
  final int id; 
  final String image;
  final String title;
  final String color;
  final String size;
  final double price;
  int quantity;

  CartItem({
    required this.id,
    required this.image,
    required this.title,
    required this.color,
    required this.size,
    required this.price,
    this.quantity = 1,
  });
}
