import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produk Chiki',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const ProductGridPage(),
    );
  }
}

class ProductGridPage extends StatelessWidget {
  const ProductGridPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Produk Chiki',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.orange[700],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemCount: chikiProducts.length,
          itemBuilder: (context, index) {
            return ProductCard(product: chikiProducts[index]);
          },
        ),
      ),
    );
  }
}

class ProductCard extends StatefulWidget {
  final Product product;

  const ProductCard({Key? key, required this.product}) : super(key: key);

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.product.name} dipilih!'),
            duration: const Duration(milliseconds: 800),
            backgroundColor: Colors.orange[700],
          ),
        );
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? Colors.orange.withOpacity(0.3)
                    : Colors.black.withOpacity(0.08),
                blurRadius: _isHovered ? 16 : 8,
                offset: Offset(0, _isHovered ? 6 : 4),
                spreadRadius: _isHovered ? 2 : 0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Gambar Produk
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.product.bgColor,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                  ),
                  child: Center(
                    child: widget.product.imagePath.isNotEmpty
                        ? Image.asset(
                            widget.product.imagePath,
                            fit: BoxFit.contain,
                          )
                        : Icon(
                            widget.product.icon,
                            size: 80,
                            color: Colors.white,
                          ),
                  ),
                ),
              ),
              // Informasi Produk
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Nama Produk
                      Text(
                        widget.product.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF212121),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      // Harga
                      Row(
                        children: [
                          Text(
                            widget.product.price,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange[700],
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green[50],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              widget.product.weight,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.green[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Model Produk
class Product {
  final String name;
  final String price;
  final String weight;
  final String imagePath;
  final Color bgColor;
  final IconData icon;

  Product({
    required this.name,
    required this.price,
    required this.weight,
    this.imagePath = '',
    required this.bgColor,
    required this.icon,
  });
}

// Data Produk Chiki
final List<Product> chikiProducts = [
  Product(
    name: 'Chiki Balls',
    price: 'Rp 2.500',
    weight: '10g',
    imagePath: 'assets/image/chiki_balls.jpg',
    icon: Icons.circle,
    bgColor: Colors.red[400]!,
  ),
  Product(
    name: 'Chiki Twist',
    price: 'Rp 3.000',
    weight: '15g',
    imagePath: 'assets/image/chiki_twist.jpg',
    icon: Icons.rotate_right,
    bgColor: Colors.orange[600]!,
  ),
  Product(
    name: 'Chiki Chocolatos',
    price: 'Rp 5.000',
    weight: '20g',
    imagePath: 'assets/image/chiki_chocolatos.jpg',
    icon: Icons.bakery_dining,
    bgColor: Colors.brown[600]!,
  ),
  Product(
    name: 'Chiki Netto',
    price: 'Rp 2.000',
    weight: '8g',
    imagePath: 'assets/image/chiki_netto.jpg',
    icon: Icons.gradient,
    bgColor: Colors.blue[400]!,
  ),
  Product(
    name: 'Chiki Cheese',
    price: 'Rp 2.500',
    weight: '10g',
    imagePath: 'assets/image/chiki_cheese.jpg',
    icon: Icons.pie_chart,
    bgColor: Colors.amber[600]!,
  ),
  Product(
    name: 'Chiki Happy',
    price: 'Rp 10.000',
    weight: '50g',
    imagePath: 'assets/image/chiki_happytos.jpg',
    icon: Icons.celebration,
    bgColor: Colors.purple[400]!,
  ),
  Product(
    name: 'Chiki Ring',
    price: 'Rp 3.500',
    weight: '12g',
    imagePath: 'assets/image/chiki_ring.jpg',
    icon: Icons.circle_outlined,
    bgColor: Colors.pink[400]!,
  ),
  Product(
    name: 'Chiki Chitato',
    price: 'Rp 2.000',
    weight: '5g',
    imagePath: 'assets/image/chiki_chitato.jpg',
    icon: Icons.fiber_manual_record,
    bgColor: Colors.teal[400]!,
  ),
];