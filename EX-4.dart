enum DeliveryType { pickup, delivery }

class Product {
  final String name;
  final double price;
  int _stock;

  Product(this.name, this.price, this._stock) {
    if (_stock < 0) throw Exception('Stock cannot be negative');
  }

  int get stock => _stock;

  bool decreaseStock(int amount) {
    if (amount <= 0) return false;
    if (amount > _stock) return false;
    _stock -= amount;
    return true;
  }

  void increaseStock(int amount) {
    if (amount <= 0) return;
    _stock += amount;
  }

  @override
  String toString() => '$name (\$${price.toStringAsFixed(2)}, Stock: $_stock)';
}

class OrderItem {
  final Product product;
  final int quantity;

  OrderItem({required this.product, required this.quantity}) {
    if (quantity <= 0) {
      throw Exception('Quantity must be greater than 0');
    }
  }

  double get total => product.price * quantity;

  @override
  String toString() => '${product.name} x$quantity = \$${total.toStringAsFixed(2)}';
}

class Order {
  final int orderId;
  final List<OrderItem> items;
  final DeliveryType deliveryType;
  final String deliveryAddress;

  Order.pickup({required this.orderId, required List<OrderItem> items})
    : items = List.unmodifiable(items),
      deliveryType = DeliveryType.pickup,
      deliveryAddress = '' {
    if (this.items.isEmpty) {
      throw ArgumentError('Order must have at least one item');
    }
  }

  Order.delivery({
    required this.orderId,
    required List<OrderItem> items,
    required this.deliveryAddress,
  }) : items = List.unmodifiable(items),
      deliveryType = DeliveryType.delivery {
    if (this.items.isEmpty) {
      throw ArgumentError('Order must have at least one item');
    }
    if (deliveryAddress.isEmpty) {
      throw ArgumentError('Delivery address cannot be empty');
    }
  }

  double get totalAmount => items.fold(0, (sum, item) => sum + item.total);

  void printDetails() {
    print('--- Order #$orderId ---');
    for (var item in items) {
      print(item);
    }
    print('Delivery: ${deliveryType == DeliveryType.pickup ? 'Pickup at shop' : deliveryAddress}');
    print('Total Amount: \$${totalAmount.toStringAsFixed(2)}\n');
  }
}

class Shop {
  final String name;
  final List<Product> _products =[];
  final List<Order> _orders=[];

  Shop(this.name);

  void addProduct(Product product) => _products.add(product);

void placeOrder(Order order) {
  for (var item in order.items) {
    if (item.product.stock < item.quantity) {
      throw StateError('Not enough stock for ${item.product.name}');
    }
  }

  for (var item in order.items) {
    final ok = item.product.decreaseStock(item.quantity);
    if (!ok) {
      throw StateError('Failed to decrease stock for ${item.product.name}');
    }
  }

  _orders.add(order);
}

  void printProducts() {
    print('--- Products in $name ---');
    for (var p in _products) {
      print(p);
    }
    print('');
  }

  void printOrders() {
    print('--- Orders in $name ---');
    for (var o in _orders) {
      o.printDetails();
    }
  }
}

void main() {
  var shop = Shop('YB STORE');

  var ducati = Product('Ducati V4S', 15000, 1);
  var bmw = Product('BMW R1250', 16000, 1);
  var harley = Product('Harley Sportster', 12000, 1);
  var helmet = Product('Racing Helmet', 350, 5);
  var jacket = Product('Leather Jacket', 500, 3);
  var gloves = Product('Riding Gloves', 60, 10);

  for (var p in [ducati, bmw, harley, helmet, jacket, gloves]) {
    shop.addProduct(p);
  }

  shop.printProducts();

  shop.placeOrder(
    Order.pickup(
      orderId: 1,
      items: [
        OrderItem(product: ducati, quantity: 1),
        OrderItem(product: helmet, quantity: 1),
      ],
    ),
  );

  shop.placeOrder(
    Order.delivery(
      orderId: 2,
      items: [
        OrderItem(product: bmw, quantity: 1),
        OrderItem(product: gloves, quantity: 2),
      ],
      deliveryAddress: '123 Street, Phnom Penh',
    ),
  );

  shop.printOrders();
  shop.printProducts();

  ducati.increaseStock(2);
  shop.printProducts();
}