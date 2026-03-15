import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Map<String, dynamic>> cart = [];

  final products = const [

    {
      "name": "iPhone 15 Pro",
      "price": 65000,
      "desc":
          "📱 EKRAN\n"
          "• 6.1 inç Super Retina XDR OLED\n"
          "• 120Hz ProMotion\n"
          "• HDR10 ve Dolby Vision\n\n"

          "⚡ PERFORMANS\n"
          "• Apple A17 Pro çip\n"
          "• 6 çekirdek CPU\n"
          "• 6 çekirdek GPU\n"
          "• 8 GB RAM\n\n"

          "📸 KAMERA\n"
          "• 48 MP ana kamera\n"
          "• 12 MP ultra geniş\n"
          "• 12 MP telefoto\n"
          "• 4K video kayıt\n\n"

          "🔋 BATARYA\n"
          "• Hızlı şarj\n"
          "• Kablosuz şarj\n\n"

          "📦 DİĞER\n"
          "• Titanyum gövde\n"
          "• iOS 17\n"
          "• Face ID",

      "image":
          "https://fdn2.gsmarena.com/vv/pics/apple/apple-iphone-15-pro-1.jpg"
    },

    {
      "name": "MacBook Pro M4",
      "price": 85000,

      "desc":
          "💻 EKRAN\n"
          "• 14.2 inç Liquid Retina XDR\n"
          "• 120Hz ProMotion\n"
          "• 3024x1964 çözünürlük\n\n"

          "⚡ PERFORMANS\n"
          "• Apple M4 çip\n"
          "• 10 çekirdek CPU\n"
          "• 10 çekirdek GPU\n"
          "• 16 GB RAM\n\n"

          "💾 DEPOLAMA\n"
          "• 512 GB SSD\n\n"

          "🔋 BATARYA\n"
          "• 18 saate kadar kullanım\n"
          "• Hızlı şarj\n\n"

          "📦 DİĞER\n"
          "• macOS\n"
          "• Touch ID\n"
          "• Thunderbolt 4\n"
          "• MagSafe",

      "image":
"https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800"
 },

{
  "name": "AirPods Pro 2",
  "price": 12000,

  "image":
      "https://images.unsplash.com/photo-1600294037681-c80b4cb5b434?w=800",

  "desc":
      "🎧 Aktif Gürültü Engelleme (ANC)\n"
      "🔊 Spatial Audio\n"
      "🎤 Gelişmiş mikrofon\n"
      "🔋 Uzun pil ömrü\n"
      "💧 IPX4 suya dayanıklı\n"
      "📱 Apple cihazlarla tam uyum\n"
      "⚡ MagSafe şarj kutusu\n"
      "📡 Bluetooth 5.3",
},    {
  "name": "Apple Watch Series 10",
  "price": 18000,

  "image":
      "https://images.unsplash.com/photo-1579586337278-3befd40fd17a?w=800",

  "desc":
      "⌚ Always-On Retina ekran\n"
      "❤️ Kalp atış sensörü\n"
      "🫁 Kandaki oksijen ölçümü\n"
      "🏃 Fitness ve spor takibi\n"
      "📱 iPhone ile tam uyum\n"
      "🔋 Uzun pil ömrü\n"
      "💧 Suya dayanıklı\n"
      "📡 GPS + Bluetooth",
},
  ];

  int get total =>
      cart.fold(0, (sum, item) => sum + (item["price"] * item["qty"] as int));

  void addToCart(Map<String, dynamic> product) {

    final index =
        cart.indexWhere((item) => item["name"] == product["name"]);

    setState(() {
      if (index != -1) {
        cart[index]["qty"]++;
      } else {
        cart.add({
          "name": product["name"],
          "price": product["price"],
          "qty": 1
        });
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${product["name"]} sepete eklendi")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: const Text("Mini Katalog"),
        actions: [

          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () async {

              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartPage(cart: cart),
                ),
              );

              setState(() {});
            },
          ),

          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(child: Text("$total TL")),
          )
        ],
      ),

      body: Container(

  decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Color(0xffeef2f3),
        Color(0xffdfe9f3),
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
  ),

  child: GridView.builder(
    padding: const EdgeInsets.all(16),

    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 0.85, // 🔥 büyüklük burdan ayarlanır
    ),

    itemCount: products.length,

    itemBuilder: (context, index) {

      final product = products[index];

      return InkWell(
        borderRadius: BorderRadius.circular(25),

        onTap: () async {

          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductPage(product: product),
            ),
          );

          if (result != null) addToCart(product);
        },

        child: Container(

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(25),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, 8),
              )
            ],
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(18),

                  child: product["image"] != null
                      ? Image.network(product["image"].toString(), fit: BoxFit.contain)
                      : const Icon(Icons.shopping_bag, size: 70),
                ),
              ),

              const SizedBox(height: 8),

              Text(
                product["name"].toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "${product["price"]} TL",
                style: const TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      );
    },
  ),
),
    );
  }
}

class ProductPage extends StatelessWidget {

  final Map<String, dynamic> product;

  const ProductPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text(product["name"])),

      body: SingleChildScrollView(
        child: Column(
          children: [

            if (product["image"] != null)
              Image.network(product["image"], height: 300),

            const SizedBox(height: 20),

            Text(product["name"],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),

            const SizedBox(height: 10),

            Text("${product["price"]} TL",
                style: const TextStyle(fontSize: 20)),

            const SizedBox(height: 20),

            if (product["desc"] != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(product["desc"]),
              ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Sepete Ekle"),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> cart;

  const CartPage({super.key, required this.cart});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {

  late List<Map<String, dynamic>> cart;

  int get total =>
      cart.fold(0, (sum, item) => sum + (item["price"] * item["qty"] as int));

  @override
  void initState() {
    super.initState();
    cart = widget.cart;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text("Sepet")),

      body: Column(
        children: [

          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {

                final item = cart[index];

                return ListTile(
                  title: Text(item["name"]),
                  subtitle: Text("${item["price"]} TL"),

                  leading: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: const Icon(Icons.remove),
                        onPressed: () {
                          setState(() {
                            if (item["qty"] > 1) {
                              item["qty"]--;
                            } else {
                              cart.removeAt(index);
                            }
                          });
                        },
                      ),

                      Text(item["qty"].toString()),

                      IconButton(
                        icon: const Icon(Icons.add),
                        onPressed: () {
                          setState(() {
                            item["qty"]++;
                          });
                        },
                      ),
                    ],
                  ),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        cart.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Toplam: $total TL",
              style: const TextStyle(fontSize: 18),
            ),
          )
        ],
      ),
    );
  }
}