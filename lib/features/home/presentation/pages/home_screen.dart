import 'package:flutter/material.dart';
import 'package:genkart/core/models/product.dart';
import 'package:genkart/core/services/google_auth_service.dart';
import 'package:genkart/core/widgets/auth_wrapper.dart';
import 'package:genkart/features/product/presentation/pages/product_detail_screen.dart';
import 'package:genkart/features/product/presentation/pages/category_products_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GoogleAuthService _authService = GoogleAuthService();

  final List<BannerData> _banners = [
    BannerData(
      title: 'Latest Collection',
      subtitle: 'Discover trending styles',
      color: const Color(0xFFFF6B6B), // coral
      icon: Icons.star,
    ),
    BannerData(
      title: 'Custom Designs',
      subtitle: 'Create your unique look',
      color: const Color(0xFF00C9A7), // jade
      icon: Icons.palette,
    ),
    BannerData(
      title: 'Special Offers',
      subtitle: 'Up to 50% off',
      color: const Color(0xFFB784F7), // orchid
      icon: Icons.local_offer,
    ),
  ];

  final List<Category> _categories = [
    Category(
      name: 'T-Shirts',
      icon: Icons.checkroom,
      color: const Color(0xFFFF6B6B), // coral
    ),
    Category(
      name: 'Jerseys',
      icon: Icons.sports_cricket,
      color: const Color(0xFF00C9A7), // jade
    ),
    Category(
      name: 'Mobile Cases',
      icon: Icons.phone_android,
      color: const Color(0xFFFFB347), // apricot
    ),
    Category(
      name: 'Shoes',
      icon: Icons.water_drop,
      color: const Color(0xFFB784F7), // orchid
    ),
    Category(
      name: 'Watches',
      icon: Icons.watch,
      color: const Color(0xFF6C63FF), // periwinkle
    ),
  ];

  void _showUserProfile() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),

            // User info
            UserInfoWidget(),

            const SizedBox(height: 20),

            // Close button
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),

            SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('Genkart'),
            const Spacer(),
            if (_authService.isSignedIn) ...[
              Text(
                'Hi, ${_authService.userDisplayName?.split(' ').first ?? 'User'}!',
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.normal),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _showUserProfile,
                child: CircleAvatar(
                  radius: 16,
                  backgroundImage: _authService.userPhotoUrl != null
                      ? NetworkImage(_authService.userPhotoUrl!)
                      : null,
                  child: _authService.userPhotoUrl == null
                      ? const Icon(Icons.person, size: 18)
                      : null,
                ),
              ),
            ] else ...[
              const Text(
                'Hi, Guest!',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: _showUserProfile,
                child: const CircleAvatar(
                  radius: 16,
                  child: Icon(Icons.person, size: 18),
                ),
              ),
            ],
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {
              // TODO: Navigate to wishlist
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // TODO: Navigate to cart
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // TODO: Implement refresh
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero banners with consistent spacing
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: SizedBox(
                  height: 200,
                  child: PageView.builder(
                    itemCount: _banners.length,
                    itemBuilder: (context, index) {
                      final banner = _banners[index];
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              banner.color,
                              banner.color.withOpacity(0.7),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: banner.color.withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      banner.title,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      banner.subtitle,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                banner.icon,
                                size: 80,
                                color: Colors.white.withOpacity(0.8),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Categories',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    return _buildCategoryCard(_categories[index]);
                  },
                ),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Best Sellers',
                products: _getDummyProducts(), // TODO: Replace with real data
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'New Arrivals',
                products: _getDummyProducts(), // TODO: Replace with real data
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(Category category) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryProductsScreen(
              categoryName: category.name,
              categoryColor: category.color,
            ),
          ),
        );
      },
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: category.color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                category.icon,
                color: category.color,
                size: 32,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              category.name,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Product> products,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              TextButton(
                onPressed: () {
                  // TODO: Navigate to see all products
                },
                child: const Text('See All'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          // Increased to avoid 'BOTTOM OVERFLOWED' in product cards and give
          // enough space for image + text content consistently.
          height: 320,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {
              return _buildProductCard(products[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProductCard(Product product) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 16),
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: product.imageUrl.startsWith('assets/')
                    ? Image.asset(
                        product.imageUrl,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 180,
                            color: Colors.grey[200],
                            child: const Icon(
                              Icons.image_not_supported,
                              size: 50,
                              color: Colors.grey,
                            ),
                          );
                        },
                      )
                    : Image.network(
                        product.imageUrl,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 180,
                            color: Colors.grey[200],
                            child: const Icon(
                              Icons.image_not_supported,
                              size: 50,
                              color: Colors.grey,
                            ),
                          );
                        },
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const SizedBox(
                            height: 180,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        },
                      ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.7),
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Text(
                        '₹${product.price}',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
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

  List<Product> _getDummyProducts() {
    // DREAM T-Shirt Collection with actual images from assets
    return [
      Product(
        id: '1',
        name: 'DREAM T-Shirt - White',
        description:
            'Premium white t-shirt featuring bold "DREAM" artwork with motivational quotes: "THE REALITY IS THAT ON THIS SIDE, ACTION IS THE BRIDGE". Made from 100% premium cotton for maximum comfort and breathability. Perfect for casual wear and gym sessions.',
        price: 799.00,
        imageUrl: 'assets/images/tshirt1.jpg',
        category: 'T-Shirts',
        sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      ),
      Product(
        id: '2',
        name: 'DREAM T-Shirt - Purple',
        description:
            'Vibrant purple t-shirt with artistic "DREAM" design and inspiring brush stroke graphics. Features motivational text encouraging action as the bridge between dreams and reality. Soft cotton blend fabric ensures all-day comfort.',
        price: 799.00,
        imageUrl: 'assets/images/tshirt2.jpg',
        category: 'T-Shirts',
        sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      ),
      Product(
        id: '3',
        name: 'DREAM T-Shirt Combo - Navy & Purple',
        description:
            'Special combo pack of two premium DREAM t-shirts in navy blue and purple. Both feature the iconic "DREAM" design with motivational quotes. Perfect matching set for sharing with friends or building your collection. High-quality cotton construction.',
        price: 1499.00,
        imageUrl: 'assets/images/tshirt3.jpg',
        category: 'T-Shirts',
        sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      ),
      Product(
        id: '4',
        name: 'DREAM T-Shirt - Beige',
        description:
            'Elegant beige colored t-shirt with stylish "DREAM" typography and artistic brush strokes. Contemporary design perfect for casual outings and streetwear fashion. Made with premium quality fabric that maintains its shape and color wash after wash.',
        price: 799.00,
        imageUrl: 'assets/images/tshirt4.jpg',
        category: 'T-Shirts',
        sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      ),
      Product(
        id: '5',
        name: 'DREAM T-Shirt Combo - Beige & Navy',
        description:
            'Exclusive combo set featuring beige and navy blue DREAM t-shirts. Both showcase the inspiring "DREAM" artwork and motivational messages about bridging dreams with action. Premium cotton blend for superior comfort and durability. Great value pack!',
        price: 1499.00,
        imageUrl: 'assets/images/tshirt5.jpg',
        category: 'T-Shirts',
        sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      ),
      Product(
        id: '6',
        name: 'DREAM T-Shirt - Navy Blue',
        description:
            'Classic navy blue t-shirt with bold "DREAM" graphics and artistic elements. Features inspirational text about reality, dreams, and action. Perfect for everyday wear with excellent fit and premium cotton material. Available in all standard sizes.',
        price: 799.00,
        imageUrl: 'assets/images/tshirt6.jpg',
        category: 'T-Shirts',
        sizes: ['S', 'M', 'L', 'XL', 'XXL'],
      ),
      Product(
        id: '7',
        name: 'Sports Jersey',
        description:
            'Professional grade sports jersey with moisture-wicking technology',
        price: 999.00,
        imageUrl:
            'https://images.unsplash.com/photo-1544966503-7cc5ac882d5c?w=400&h=400&fit=crop',
        category: 'Jerseys',
        sizes: ['S', 'M', 'L', 'XL'],
      ),
      Product(
        id: '8',
        name: 'Premium Phone Case',
        description: 'Protective phone case with elegant design',
        price: 299.00,
        imageUrl:
            'https://images.unsplash.com/photo-1556656793-08538906a9f8?w=400&h=400&fit=crop',
        category: 'Mobile Cases',
        sizes: [],
      ),
    ];
  }
}

class Category {
  final String name;
  final IconData icon;
  final Color color;

  Category({
    required this.name,
    required this.icon,
    required this.color,
  });
}

// Using the Product model from core/models/product.dart

class BannerData {
  final String title;
  final String subtitle;
  final Color color;
  final IconData icon;

  BannerData({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.icon,
  });
}
