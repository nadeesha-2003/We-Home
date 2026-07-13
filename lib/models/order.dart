class Order {
  final String productName;
  final String price;
  final String image;
  final String customerName;
  final String phone;
  final String address;
  final String paymentMethod;

  const Order({
    required this.productName,
    required this.price,
    required this.image,
    required this.customerName,
    required this.phone,
    required this.address,
    required this.paymentMethod,
  });
}