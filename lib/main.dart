import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

void main() {
  runApp(CreoLabDemoApp());
}

class CreoLabDemoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final emerald = Color(0xFF10B981);
    final sky = Color(0xFF60A5FA);
    final darkGray = Color(0xFF1F2937);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CreoLab Demo UI',
      theme: ThemeData(
        primaryColor: emerald,
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: sky),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: darkGray,
          elevation: 0,
          centerTitle: true,
        ),
      ),
      home: HomePage(emerald: emerald, sky: sky, darkGray: darkGray),
    );
  }
}

class HomePage extends StatefulWidget {
  final Color emerald;
  final Color sky;
  final Color darkGray;
  HomePage({required this.emerald, required this.sky, required this.darkGray});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<String> carouselImages = [
    'https://picsum.photos/800/400?image=1050',
    'https://picsum.photos/800/400?image=1027',
    'https://picsum.photos/800/400?image=1011',
  ];

  final List<Product> products = List.generate(
    6,
    (i) => Product(
      title: 'Produit ${i + 1}',
      price: 49.0 + i * 10,
      image: 'https://picsum.photos/400/400?image=${1000 + i}',
      colors: ['#10B981', '#60A5FA', '#F59E0B'],
    ),
  );

  void _openLoginModal() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Login',
      barrierColor: Colors.black.withOpacity(0.4),
      transitionDuration: Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 6 * anim1.value, sigmaY: 6 * anim1.value),
          child: Center(
            child: LoginDialog(
              emerald: widget.emerald,
              sky: widget.sky,
              darkGray: widget.darkGray,
            ),
          ),
        );
      },
      transitionBuilder: (context, anim, secAnim, child) {
        final curved = Curves.easeOut.transform(anim.value);
        return Opacity(
          opacity: curved,
          child: Transform.scale(scale: 0.95 + 0.05 * curved, child: child),
        );
      },
    );
  }

  void _openRightDrawer() {
    Scaffold.of(context).openEndDrawer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawerEnableOpenDragGesture: false,
      endDrawer: RightDrawer(emerald: widget.emerald, darkGray: widget.darkGray),
      appBar: AppBar(
        title: Text('CreoLab UI', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            tooltip: 'Se connecter',
            icon: Icon(Icons.login_outlined),
            onPressed: _openLoginModal,
          ),
          Builder(builder: (context) {
            return IconButton(
              icon: Icon(Icons.menu),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            );
          }),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome card
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.emerald.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: widget.emerald,
                      child: Icon(Icons.design_services, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Salut Aziz 👋', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          SizedBox(height: 4),
                          Text('Bienvenue dans ton interface mobile demo — explore les produits ci-dessous.'),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: widget.sky,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: _openLoginModal,
                      child: Text('Connexion'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18),

              // Carousel
              CarouselSlider(
                items: carouselImages
                    .map((url) => ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network(url, fit: BoxFit.cover),
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [Colors.black26, Colors.transparent],
                                    begin: Alignment.bottomCenter,
                                    end: Alignment.center,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ))
                    .toList(),
                options: CarouselOptions(
                  height: 180,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  viewportFraction: 0.92,
                  aspectRatio: 16 / 9,
                ),
              ),
              SizedBox(height: 18),

              // Section header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Produits populaires', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Voir tout'))),
                    child: Text('Voir tout'),
                  ),
                ],
              ),
              SizedBox(height: 10),

              // Products grid
              GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 240,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final p = products[index];
                  return ProductCard(product: p, emerald: widget.emerald, sky: widget.sky);
                },
              ),
              SizedBox(height: 20),

              // Promo / CTA
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.sky.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(Icons.local_offer_outlined, size: 32),
                    SizedBox(width: 12),
                    Expanded(child: Text('Profite d\'une remise de bienvenue de 10% sur ta première commande !')),
                    ElevatedButton(
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Coupon appliqué'))),
                      child: Text('Appliquer'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: widget.emerald,
        unselectedItemColor: Colors.grey.shade600,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search_outlined), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Commande'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: widget.emerald,
        child: Icon(Icons.add_shopping_cart),
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ajout au panier'))),
      ),
    );
  }
}

class Product {
  final String title;
  final double price;
  final String image;
  final List<String> colors;
  Product({required this.title, required this.price, required this.image, required this.colors});
}

class ProductCard extends StatelessWidget {
  final Product product;
  final Color emerald;
  final Color sky;
  ProductCard({required this.product, required this.emerald, required this.sky});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(product.image, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 8),
            Text(product.title, style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height: 4),
            Row(
              children: product.colors
                  .map((hex) => Container(
                        margin: EdgeInsets.only(right: 6),
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: _hexToColor(hex),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                      ))
                  .toList(),
            ),
            Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${product.price.toStringAsFixed(0)} Dhs', style: TextStyle(fontWeight: FontWeight.bold)),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: emerald, elevation: 0),
                  onPressed: () => _showProductDetail(context, product),
                  child: Icon(Icons.shopping_cart_outlined, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _hexToColor(String hex) {
    final hexStr = hex.replaceAll('#', '');
    return Color(int.parse('FF$hexStr', radix: 16));
  }

  void _showProductDetail(BuildContext context, Product p) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
      builder: (ctx) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(4))),
            SizedBox(height: 12),
            Row(
              children: [
                ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.network(p.image, width: 100, height: 100, fit: BoxFit.cover)),
                SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text('${p.price.toStringAsFixed(0)} Dhs', style: TextStyle(color: Colors.grey[700])),
                ])),
              ],
            ),
            SizedBox(height: 14),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: sky, minimumSize: Size.fromHeight(48)),
              onPressed: () {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${p.title} ajouté au panier')));
              },
              child: Text('Commander maintenant'),
            ),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class LoginDialog extends StatefulWidget {
  final Color emerald;
  final Color sky;
  final Color darkGray;
  LoginDialog({required this.emerald, required this.sky, required this.darkGray});
  @override
  _LoginDialogState createState() => _LoginDialogState();
}

class _LoginDialogState extends State<LoginDialog> {
  bool _obscure = true;
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 24),
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.98),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Se connecter', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(prefixIcon: Icon(Icons.email_outlined), hintText: 'Email'),
          ),
          SizedBox(height: 8),
          TextField(
            controller: _passController,
            obscureText: _obscure,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.lock_outline),
              hintText: 'Mot de passe',
              suffixIcon: IconButton(
                icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
            ),
          ),
          SizedBox(height: 12),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: widget.emerald, minimumSize: Size.fromHeight(46)),
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Connecté en tant que ${_emailController.text}')));
            },
            child: Text('Connexion'),
          ),
          SizedBox(height: 8),
          TextButton(onPressed: () => Navigator.of(context).pop(), child: Text('Annuler')),
        ]),
      ),
    );
  }
}

class RightDrawer extends StatelessWidget {
  final Color emerald;
  final Color darkGray;
  RightDrawer({required this.emerald, required this.darkGray});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      elevation: 12,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(color: emerald, borderRadius: BorderRadius.only(bottomRight: Radius.circular(18))),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.person, color: emerald)),
                  SizedBox(width: 12),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Aziz', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                    Text('Bonjour !', style: TextStyle(color: Colors.white70)),
                  ]),
                ],
              ),
            ),
            ListTile(leading: Icon(Icons.settings), title: Text('Paramètres'), onTap: () => Navigator.of(context).pop()),
            ListTile(leading: Icon(Icons.info_outline), title: Text('À propos'), onTap: () => Navigator.of(context).pop()),
            Spacer(),
            Padding(
              padding: EdgeInsets.all(12),
              child: Text('Version 1.0', style: TextStyle(color: darkGray.withOpacity(0.6))),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(CreoLabDemoApp());
}

// ... shortened for brevity (full code is in conversation)
