import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Product {
  final String name;
  final String imageUrl;
  final double price;
  final double rating;
  final int reviews;

  Product({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.reviews,
  });
}

class MyApp extends StatelessWidget {

  final List<Product> products = [
    Product(
      name: "Aura Basic 105A6 Banyo Şofbeni",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty763/product/media/images/20230206/12/272368280/113891115/1/1_org_zoom.jpg",
      price: 2574.00,
      rating: 4.0,
      reviews: 2469,
    ),
    Product(
      name: "Dökümçelik Elektrikli Şofben 7500W",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty62/product/media/images/20210317/23/72728423/147532399/1/1_org_zoom.jpg",
      price: 1113.75,
      rating: 4.0,
      reviews: 833,
    ),
    Product(
      name: "Vestel Su Isıtıcı 4000",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty326/product/media/images/20220216/15/122801442/393460010/1/1_org_zoom.jpg",
      price: 950.50,
      rating: 4.5,
      reviews: 120,
    ),
    Product(
      name: "Arzum Ar 4079 Su Isıtıcı",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty397/product/media/images/20220401/21/86690224/400887754/1/1_org_zoom.jpg",
      price: 620.00,
      rating: 4.2,
      reviews: 540,
    ),
    Product(
      name: "Bosch Termostatlı Su Isıtıcı",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty326/product/media/images/20220216/15/122801442/393460010/1/1_org_zoom.jpg",
      price: 1499.90,
      rating: 4.8,
      reviews: 900,
    ),
    Product(
      name: "Fakir Termosifon Mini",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty62/product/media/images/20210317/23/72728423/147532399/1/1_org_zoom.jpg",
      price: 750.25,
      rating: 3.9,
      reviews: 320,
    ),
    Product(
      name: "Siemens Elektrikli Şofben",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty763/product/media/images/20230206/12/272368280/113891115/1/1_org_zoom.jpg",
      price: 1780.00,
      rating: 4.6,
      reviews: 678,
    ),
    Product(
      name: "Profilo Banyo Şofbeni",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty397/product/media/images/20220401/21/86690224/400887754/1/1_org_zoom.jpg",
      price: 1380.00,
      rating: 4.1,
      reviews: 290,
    ),
    Product(
      name: "Arçelik Termosifon 5000",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty326/product/media/images/20220216/15/122801442/393460010/1/1_org_zoom.jpg",
      price: 2100.00,
      rating: 4.7,
      reviews: 410,
    ),
    Product(
      name: "Samsung Su Isıtıcı",
      imageUrl: "https://cdn.dsmcdn.com/mnresize/415/622/ty62/product/media/images/20210317/23/72728423/147532399/1/1_org_zoom.jpg",
      price: 2999.00,
      rating: 4.9,
      reviews: 1220,
    ),
  ];

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ürün Listeleme',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Ürünler"),
          backgroundColor: Colors.deepOrange,
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // yan yana 2 ürün
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.65,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        product.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.orange, size: 16),
                          Text("${product.rating} (${product.reviews})"),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "${product.price.toStringAsFixed(2)} TL",
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepOrange),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}