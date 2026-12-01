class Product {
  final String name;
  final String category;
  final int price;
  final String imageUrl;

  const Product({
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
  });
}

const String _cdn = 'https://cdn.dummyjson.com/product-images';

const List<Product> products = [
  Product(
    name: 'Наушники',
    category: 'Беспроводные',
    price: 3500,
    imageUrl:
        '$_cdn/mobile-accessories/apple-airpods-max-silver/thumbnail.webp',
  ),
  Product(
    name: 'Смарт-часы',
    category: 'Электроника',
    price: 5900,
    imageUrl:
        '$_cdn/mobile-accessories/apple-watch-series-4-gold/thumbnail.webp',
  ),
  Product(
    name: 'Смартфон',
    category: 'Электроника',
    price: 45000,
    imageUrl: '$_cdn/smartphones/iphone-13-pro/thumbnail.webp',
  ),
  Product(
    name: 'Ноутбук',
    category: 'Компьютеры',
    price: 89000,
    imageUrl:
        '$_cdn/laptops/apple-macbook-pro-14-inch-space-grey/thumbnail.webp',
  ),
  Product(
    name: 'Планшет',
    category: 'Электроника',
    price: 32000,
    imageUrl: '$_cdn/tablets/ipad-mini-2021-starlight/thumbnail.webp',
  ),
  Product(
    name: 'Вкладыши',
    category: 'Беспроводные',
    price: 2900,
    imageUrl: '$_cdn/mobile-accessories/apple-airpods/thumbnail.webp',
  ),
  Product(
    name: 'Умная колонка',
    category: 'Аудио',
    price: 4500,
    imageUrl:
        '$_cdn/mobile-accessories/apple-homepod-mini-cosmic-grey/thumbnail.webp',
  ),
  Product(
    name: 'Повербанк',
    category: 'Аксессуары',
    price: 1800,
    imageUrl:
        '$_cdn/mobile-accessories/apple-magsafe-battery-pack/thumbnail.webp',
  ),
  Product(
    name: 'Ультрабук',
    category: 'Компьютеры',
    price: 64000,
    imageUrl: '$_cdn/laptops/lenovo-yoga-920/thumbnail.webp',
  ),
  Product(
    name: 'Спортивные наушники',
    category: 'Беспроводные',
    price: 1500,
    imageUrl:
        '$_cdn/mobile-accessories/beats-flex-wireless-earphones/thumbnail.webp',
  ),
  Product(
    name: 'Зарядная станция',
    category: 'Аксессуары',
    price: 2200,
    imageUrl:
        '$_cdn/mobile-accessories/apple-airpower-wireless-charger/thumbnail.webp',
  ),
  Product(
    name: 'Смартфон Galaxy',
    category: 'Электроника',
    price: 38000,
    imageUrl: '$_cdn/smartphones/samsung-galaxy-s8/thumbnail.webp',
  ),
];
