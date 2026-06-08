import 'package:flutter/material.dart';

void main() {
  runApp(const StarbucksClone());
}

class StarbucksClone extends StatefulWidget {
  const StarbucksClone({super.key});

  @override
  State<StarbucksClone> createState() => _StarbucksCloneState();
}

class _StarbucksCloneState extends State<StarbucksClone> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    MenuPage(),
    QRPage(),
    StorePage(),
    GiftPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: pages[selectedIndex],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Ana Sayfa",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.local_cafe),
              label: "Sipariş",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.qr_code),
              label: "QR",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.location_on),
              label: "Mağaza",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.card_giftcard),
              label: "Hediye",
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget coffeeCard(
  String title,
  String subtitle,
  String price,
) {
  return Container(
    margin: const EdgeInsets.symmetric(
      horizontal: 15,
      vertical: 8,
    ),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 8,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: Colors.green,
          child: const Icon(
            Icons.local_cafe,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(subtitle),
            ],
          ),
        ),
        Text(
          price,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
Widget productCard(
  String name,
  String price,
  IconData icon,
) {
  return Container(
    width: 160,
    margin: const EdgeInsets.only(
      left: 15,
      bottom: 10,
    ),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 8,
        ),
      ],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 35,
          backgroundColor: Colors.green.shade100,
          child: Icon(
            icon,
            size: 40,
            color: const Color(0xff006241),
          ),
        ),
        const SizedBox(height: 15),
        Text(
          name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          price,
          style: const TextStyle(
            color: Color(0xff006241),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: () {},
          child: const Text("Ekle"),
        ),
      ],
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [

          Container(
            width: double.infinity,
            height: 280,
            decoration: const BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xff0f3b32),
      Color(0xff1e1e1e),
    ],
  ),
),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [

                Container(
  width: 95,
  height: 95,
  decoration: BoxDecoration(
    shape: BoxShape.circle,
    color: Colors.white,
    boxShadow: const [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 10,
        offset: Offset(0, 5),
      ),
    ],
  ),
  child: const Icon(
    Icons.local_cafe,
    color: Color(0xff006241),
    size: 55,
  ),
),

                const SizedBox(height: 15),

                const Text(
                  "İyi Geceler Batuhan 🌙",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                const Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,
                  children: [

                    Column(
                      children: [
                        Text(
                          "Yıldız",
                          style: TextStyle(
                            color: Colors.amber,
                          ),
                        ),
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 35,
                        ),
                        Text(
  "1",
  style: TextStyle(
    color: Colors.white,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
),
                      ],
                    ),

                    Column(
                      children: [
                        Icon(
                          Icons.local_cafe,
                          color: Colors.white,
                          size: 40,
                        ),
                        Text(
                          "1 / 15",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        )
                      ],
                    ),

                    Column(
                      children: [
                        Icon(
                          Icons.workspace_premium,
                          color: Colors.greenAccent,
                          size: 35,
                        ),
                        Text(
                          "Rozet",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        )
                      ],
                    ),
                  ],
                ),
                
              ],
            ),
          ),

          Container(
  margin: const EdgeInsets.all(15),
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    gradient: const LinearGradient(
      colors: [
        Color(0xff006241),
        Color(0xff1E3932),
      ],
    ),
    borderRadius: BorderRadius.circular(25),
  ),
  child: const Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "STARBUCKS CARD",
        style: TextStyle(
          color: Colors.white70,
          letterSpacing: 2,
        ),
      ),
      SizedBox(height: 20),
      Text(
        "0.00 ₺",
        style: TextStyle(
          color: Colors.white,
          fontSize: 35,
          fontWeight: FontWeight.bold,
        ),
      ),
      SizedBox(height: 15),
      Text(
        "BATUHAN AYDIN",
        style: TextStyle(
          color: Colors.white,
        ),
      ),
      SizedBox(height: 20),

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const [
    Text(
      "•••• 2025",
      style: TextStyle(
        color: Colors.white70,
        fontSize: 18,
      ),
    ),
    Icon(
      Icons.credit_card,
      color: Colors.white,
    ),
  ],
),
    ],
  ),
),
Container(
  margin: const EdgeInsets.symmetric(horizontal: 15),
  height: 150,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(20),
    gradient: const LinearGradient(
      colors: [
        Color(0xff006241),
        Color(0xff00A862),
      ],
    ),
  ),
  child: const Center(
    child: Text(
      "Yeni Yaz Serisi ☀️\nPink Drink'i Keşfet",
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

const SizedBox(height: 20),


          const Padding(
            padding: EdgeInsets.all(15),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Bunları Denedin Mi?",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.orange,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          SizedBox(
  height: 220,
  child: ListView(
    scrollDirection: Axis.horizontal,
    children: [

      productCard(
        "Pink Drink",
        "120 ₺",
        Icons.local_drink,
      ),

      productCard(
        "Matcha Latte",
        "145 ₺",
        Icons.coffee,
      ),

      productCard(
        "Green Refresha",
        "135 ₺",
        Icons.local_drink,
      ),

      productCard(
        "Caramel Macchiato",
        "155 ₺",
        Icons.coffee,
      ),

      productCard(
        "Americano",
        "110 ₺",
        Icons.coffee,
      ),

      productCard(
        "Cold Brew",
        "140 ₺",
        Icons.local_cafe,
      ),
    ],
  ),
),
const Padding(
  padding: EdgeInsets.all(15),
  child: Align(
    alignment: Alignment.centerLeft,
    child: Text(
      "Tatlılar 🍰",
      style: TextStyle(
        fontSize: 22,
        color: Colors.brown,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),

SizedBox(
  height: 220,
  child: ListView(
    scrollDirection: Axis.horizontal,
    children: [

      productCard(
        "Cheesecake",
        "95 ₺",
        Icons.cake,
      ),

      productCard(
        "Brownie",
        "85 ₺",
        Icons.cookie,
      ),

      productCard(
        "Tiramisu",
        "110 ₺",
        Icons.cake_outlined,
      ),

      productCard(
        "San Sebastian",
        "120 ₺",
        Icons.bakery_dining,
      ),

      productCard(
        "Mozaik Pasta",
        "90 ₺",
        Icons.cake,
      ),
    ],
  ),
),

const SizedBox(height: 20),
          Container(
  margin: const EdgeInsets.all(15),
  padding: const EdgeInsets.all(20),
  decoration: BoxDecoration(
    color: Colors.orange.shade100,
    borderRadius: BorderRadius.circular(20),
  ),
  child: const Row(
    children: [
      Icon(
        Icons.local_offer,
        color: Colors.orange,
        size: 35,
      ),
      SizedBox(width: 10),
      Expanded(
        child: Text(
          "Bu hafta tüm Latte çeşitlerinde %20 indirim!",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ],
  ),
),

const SizedBox(height: 20),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff006241),
        title: const Text("Siparişlerim"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          const Text(
            "Geçmiş Siparişler",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.local_cafe,
                color: Colors.green,
              ),
              title: const Text("Matcha Latte"),
              subtitle: const Text("02 Haziran 2026"),
              trailing: const Text("145 ₺"),
              onTap: () {},
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.local_cafe,
                color: Colors.green,
              ),
              title: const Text("Pink Drink"),
              subtitle: const Text("30 Mayıs 2026"),
              trailing: const Text("120 ₺"),
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.local_cafe,
                color: Colors.green,
              ),
              title: const Text("Green Refresha"),
              subtitle: const Text("25 Mayıs 2026"),
              trailing: const Text("135 ₺"),
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 50,
                ),
                SizedBox(height: 10),
                Text(
                  "Toplam Kazanılan Yıldız",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "12 ⭐",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.refresh),
            label: const Text("Siparişi Tekrarla"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff006241),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 55),
            ),
          ),
        ],
      ),
    );
  }
}

class QRPage extends StatelessWidget {
  const QRPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff006241),
        title: const Text("Ödeme"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                  ),
                ],
              ),
              child: const Icon(
                Icons.qr_code_2,
                size: 220,
                color: Color(0xff006241),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Kasada bu kodu okut",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Starbucks Card Bakiyesi: 0.00 ₺",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add_card),
              label: const Text("Para Yükle"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff006241),
                foregroundColor: Colors.white,
                minimumSize: const Size(180, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StorePage extends StatelessWidget {
  const StorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mağazalar"),
        backgroundColor: const Color(0xff006241),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.location_on,
                color: Colors.green,
              ),
              title: Text("Şebinkarahisar Merkez"),
              subtitle: Text("2.4 km uzaklıkta"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.location_on,
                color: Colors.green,
              ),
              title: Text("Meydan Şubesi"),
              subtitle: Text("3.8 km uzaklıkta"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.location_on,
                color: Colors.green,
              ),
              title: Text("Üniversite Şubesi"),
              subtitle: Text("5.1 km uzaklıkta"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            decoration: InputDecoration(
              hintText: "Mağaza ara...",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class GiftPage extends StatelessWidget {
  const GiftPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Kampanyalar"),
        backgroundColor: const Color(0xff006241),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.local_offer,
                color: Colors.orange,
              ),
              title: Text("%20 Latte İndirimi"),
              subtitle: Text("Tüm Latte çeşitlerinde geçerli"),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.card_giftcard,
                color: Colors.green,
              ),
              title: Text("1 Alana 1 Bedava"),
              subtitle: Text("Seçili içeceklerde"),
            ),
          ),

          const SizedBox(height: 10),

          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: const ListTile(
              leading: Icon(
                Icons.star,
                color: Colors.amber,
              ),
              title: Text("10 Yıldız Kazan"),
              subtitle: Text("Bu hafta sipariş vererek"),
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.workspace_premium,
                  color: Color(0xff006241),
                  size: 50,
                ),
                SizedBox(height: 10),
                Text(
                  "Gold Üye Ol",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "15 yıldız toplayarak Gold üyeliğe yüksel.",
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}