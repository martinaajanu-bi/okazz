class CarModel {
  final String name;
  final String image;
  final double currentPrice;
  final double originalPrice;
  final String pourcentage;
  final String donne;
  int quantity;
  bool isSelected;

  static var length;
  

  CarModel({
    required this.name,
    required this.image,
    required this.currentPrice,
    required this.originalPrice,
    required this.pourcentage,
    required this.donne,
    required this.quantity,
    required this.isSelected,
  });
}

// Données des voitures
List<CarModel> carData = [
  CarModel(
    name: 'Hyundai',
    image: 'assets/images/j.png',
    currentPrice: 11000.00,
    originalPrice: 13500.00,
    pourcentage: '20 %',
    donne: 'oFF',
    quantity: 1,
    isSelected: false,
  ),
  CarModel(
    name: 'Toyota',
    image: 'assets/images/toyota.jpg',
    currentPrice: 33500.00,
    originalPrice: 38000.00,
    pourcentage: '20 %',
    donne: 'oFF',
    quantity: 1,
    isSelected: false,
  ),
  CarModel(
    name: 'Volkswagen',
    image: 'assets/images/cars.png',
    currentPrice: 71400.00,
    originalPrice: 81000.00,
    pourcentage: '20 %',
    donne: 'oFF',
    quantity: 1,
    isSelected: false,
  ),
  CarModel(
    name: 'MG Motor',
    image: 'assets/images/s8.jpg',
    currentPrice: 14800.00,
    originalPrice: 18000.00,
    pourcentage: '20 %',
    donne: 'oFF',
    quantity: 1,
    isSelected: false,
  ),
  CarModel(
    name: 'BMW',
    image: 'assets/images/feature-car4.png',
    currentPrice: 45000.00,
    originalPrice: 52000.00,
    pourcentage: '20 %',
    donne: 'oFF',
    quantity: 1,
    isSelected: false,
  ),
  CarModel(
    name: 'Mercedes',
    image: 'assets/images/mercedes.jpg',
    currentPrice: 67000.00,
    originalPrice: 75000.00,
    pourcentage: '20 %',
    donne: 'oFF',
    quantity: 1,
    isSelected: false,
  ),
];
