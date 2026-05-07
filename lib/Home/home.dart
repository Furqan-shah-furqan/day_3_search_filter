import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class ProductModel {
  String name;
  String category;
  int price;

  ProductModel({
    required this.name,
    required this.category,
    required this.price,
  });
}

final List<ProductModel> allproducts = [
  ProductModel(name: 'Apple', category: 'Fruit', price: 100),
  ProductModel(name: 'Banana', category: 'Fruit', price: 80),
  ProductModel(name: 'Milk', category: 'Dairy', price: 200),
  ProductModel(name: 'Bread', category: 'Bakery', price: 150),
  ProductModel(name: 'Rice', category: 'Grocery', price: 300),
  ProductModel(name: 'Eggs', category: 'Dairy', price: 250),
  ProductModel(name: 'Juice', category: 'Drink', price: 120),
];

class _HomeState extends State<Home> {
  List<ProductModel> shownProducts = [];

  @override
  void initState() {
    super.initState();
    shownProducts = allproducts;
  }

  void searchProducts(String value) {
    setState(() {
      shownProducts = allproducts.where((product) {
        return product.name.toLowerCase().contains(value.toLowerCase());
      }).toList();
    });
  }

  void filterCategory(String category) {
    setState(() {
      shownProducts = allproducts.where((product) {
        return product.category == category;
      }).toList();
    });
  }

  void resetProducts() {
    setState(() {
      shownProducts = allproducts;
    });
  }

  void above200() {
    setState(() {
      shownProducts = allproducts.where((product) {
        return product.price > 200;
      }).toList();
    });
  }

  void below200() {
    setState(() {
      shownProducts = allproducts.where((product) {
        return product.price < 200;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Text(
              'SEARCH FILTER',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('Found:${shownProducts.length}'),
            TextField(
              onChanged: searchProducts,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            // Category buttons.
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: resetProducts,
                      child: Text('All'),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(
                      onPressed: above200,
                      child: Text('above 200'),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(
                      onPressed: below200,
                      child: Text('below 200'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        filterCategory('Fruit');
                      },
                      child: Text('Fruit'),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(
                      onPressed: () {
                        filterCategory('Dairy');
                      },
                      child: const Text('Dairy'),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(
                      onPressed: () {
                        filterCategory('Bakery');
                      },
                      child: const Text('Bakery'),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(
                      onPressed: () {
                        filterCategory('Grocery');
                      },
                      child: const Text('Grocery'),
                    ),
                    SizedBox(width: 5),
                    ElevatedButton(
                      onPressed: () {
                        filterCategory('Drink');
                      },
                      child: const Text('Drink'),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: shownProducts.length,
                itemBuilder: (context, index) {
                  final product = shownProducts[index];
                  return Card(
                    color: Colors.red.shade100,
                    child: ListTile(
                      leading: CircleAvatar(child: Text(product.name[0])),
                      title: Text(
                        product.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(product.category),
                      trailing: Text(
                        '${product.price}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
