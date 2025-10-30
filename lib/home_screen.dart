import 'package:flutter/material.dart';
import 'package:tugas_p5/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar produk beragam: HP, Laptop, TV, Tablet, dan Smartwatch
    final List<Map<String, dynamic>> products = [
      {
        "title": "Smartphone iPhone 16",
        "image": "assets/images/16.jpg",
        "description":
            "iPhone 16 tampil elegan dengan bodi aluminium dan chip A18 Bionic yang cepat dan efisien. "
            "Layar Super Retina XDR 6.1 inci menghadirkan warna tajam, sedangkan kamera ganda 48MP menghasilkan foto jernih dan video 4K HDR. "
            "Dilengkapi iOS 18, Dynamic Island, dan port USB-C terbaru."
      },
     
      {
        "title": "Smartwatch Apple Watch Series 10",
        "image": "assets/images/applewatch.png",
        "description":
            "Apple Watch Series 10 memiliki layar lebih besar dan tipis dengan sensor kesehatan paling canggih. "
            "Mampu memantau detak jantung, suhu tubuh, kadar oksigen, dan EKG. "
            "Chip S10 memberikan efisiensi daya tinggi dan baterai tahan seharian dengan watchOS 11."
      },
      {
        "title": "Tablet Samsung Galaxy Tab S9 Ultra",
        "image": "assets/images/tablet.jpg",
        "description":
            "Galaxy Tab S9 Ultra dilengkapi layar AMOLED 14.6 inci dan S-Pen dengan latensi sangat rendah. "
            "Chip Snapdragon 8 Gen 2 for Galaxy memastikan performa tinggi untuk multitasking dan desain kreatif. "
            "Dukungan DeX Mode menjadikannya alternatif laptop serbaguna."
      },
     
      {
        "title": "Laptop Lenovo Yoga 9i",
        "image": "assets/images/lenovo.jpg",
        "description":
            "Lenovo Yoga 9i 2-in-1 memiliki engsel fleksibel 360° dan layar OLED 14 inci sentuh. "
            "Prosesor Intel Core Ultra dengan NPU AI meningkatkan efisiensi dan performa. "
            "Dilengkapi speaker Bowers & Wilkins dan pena stylus aktif untuk produktivitas maksimal."
      },
      {
        "title": "Smart TV Sony Bravia XR A95L",
        "image": "assets/images/sonyoled.webp",
        "description":
            "Sony Bravia XR A95L adalah TV OLED QD dengan prosesor Cognitive XR yang menganalisis gambar seperti otak manusia. "
            "Mendukung Dolby Vision, HDR10, dan Acoustic Surface Audio+ yang menjadikan layar sebagai speaker. "
            "Ideal untuk film dan konsol PS5 dengan fitur Auto HDR Tone Mapping."
      },
      
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produk Kami",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(products[index]["title"]),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailScreen(
                      productTitle: products[index]["title"],
                      productImage: products[index]["image"],
                      productDescription: products[index]["description"],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}