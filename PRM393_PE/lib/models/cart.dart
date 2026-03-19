class CartItem {
  final int? id;
  final String name;
  final double price;
  final int quantity;
  final double discount;
  final String image;

  CartItem({
    this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.discount,
    required this.image
  });

  double get subTotal => price * quantity;
  double get total => subTotal - (subTotal * discount);

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'price': price,
    'quantity': quantity,
    'discount': discount,
    'image' : image
  };

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      quantity: map['quantity'],
      discount: map['discount'],
      image: map['image'],
    );
  }
}