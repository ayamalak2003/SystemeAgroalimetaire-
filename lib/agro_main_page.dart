import 'package:flutter/material.dart';
import 'product_detail_page.dart';

class AgroMainPage extends StatefulWidget {
  const AgroMainPage({super.key});

  @override
  State<AgroMainPage> createState() => _AgroMainPageState();
}

class _AgroMainPageState extends State<AgroMainPage> {
  int selectedCategory = 0;

  final List<String> categories = [
    'Fruits',
    'Légumes',
    'Céréales',
    'Élevage',
    'Serre',
  ];

  final List<Map<String, dynamic>> products = [
    // 🍎 FRUITS
    {
      'name': 'Pomme',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/415/415733.png',
    },
    {
      'name': 'Banane',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/590/590685.png',
    },
    {
      'name': 'Orange',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/415/415734.png',
    },
    {
      'name': 'Fraise',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/135/135620.png',
    },
    {
      'name': 'Raisin',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/766/766017.png',
    },
    {
      'name': 'Mangue',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/415/415744.png',
    },
    {
      'name': 'Poire',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/415/415746.png',
    },
    {
      'name': 'Ananas',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/3075/3075977.png',
    },
    {
      'name': 'Pastèque',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/415/415742.png',
    },
    {
      'name': 'Cerise',
      'category': 'Fruits',
      'image': 'https://cdn-icons-png.flaticon.com/512/415/415735.png',
    },

    // 🥕 LÉGUMES
    {
      'name': 'Tomate',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/766/766083.png',
    },
    {
      'name': 'Carotte',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/766/766040.png',
    },
    {
      'name': 'Poivron',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/766/766075.png',
    },
    {
      'name': 'Concombre',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/4054/4054554.png',
    },
    {
      'name': 'Oignon',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/4054/4054562.png',
    },
    {
      'name': 'Aubergine',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/4054/4054560.png',
    },
    {
      'name': 'Courgette',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/4054/4054548.png',
    },
    {
      'name': 'Pomme de terre',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/4054/4054551.png',
    },
    {
      'name': 'Chou',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/4054/4054544.png',
    },
    {
      'name': 'Laitue',
      'category': 'Légumes',
      'image': 'https://cdn-icons-png.flaticon.com/512/4054/4054559.png',
    },

    // 🌾 CÉRÉALES
    {
      'name': 'Blé',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/2836/2836633.png',
    },
    {
      'name': 'Maïs',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/2909/2909761.png',
    },
    {
      'name': 'Orge',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/4117/4117351.png',
    },
    {
      'name': 'Riz',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/168/168570.png',
    },
    {
      'name': 'Avoine',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/3075/3075973.png',
    },
    {
      'name': 'Sorgho',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/7513/7513983.png',
    },
    {
      'name': 'Seigle',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/7513/7513977.png',
    },
    {
      'name': 'Mil',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/7513/7513975.png',
    },
    {
      'name': 'Quinoa',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/7513/7513978.png',
    },
    {
      'name': 'Amande',
      'category': 'Céréales',
      'image': 'https://cdn-icons-png.flaticon.com/512/1047/1047560.png',
    },

    // 🐄 ÉLEVAGE
    {
      'name': 'Vache',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/1998/1998610.png',
    },
    {
      'name': 'Mouton',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },
    {
      'name': 'Poulet',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },
    {
      'name': 'Chèvre',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/1998/1998592.png',
    },
    {
      'name': 'Cheval',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },
    {
      'name': 'Canard',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },
    {
      'name': 'Lapin',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },
    {
      'name': 'Dinde',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },
    {
      'name': 'Âne',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },
    {
      'name': 'Chameau',
      'category': 'Élevage',
      'image': 'https://cdn-icons-png.flaticon.com/512/616/616408.png',
    },

    // 🌿 SERRE
    {
      'name': 'Serre tomate',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037362.png',
    },
    {
      'name': 'Serre fraise',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037358.png',
    },
    {
      'name': 'Serre poivron',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037364.png',
    },
    {
      'name': 'Serre laitue',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037355.png',
    },
    {
      'name': 'Serre concombres',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037357.png',
    },
    {
      'name': 'Serre aubergines',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037360.png',
    },
    {
      'name': 'Serre fleurs',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037356.png',
    },
    {
      'name': 'Serre salade',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037359.png',
    },
    {
      'name': 'Serre herbes',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037361.png',
    },
    {
      'name': 'Serre fraicheur',
      'category': 'Serre',
      'image': 'https://cdn-icons-png.flaticon.com/512/3037/3037354.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredProducts = products
        .where((p) => p['category'] == categories[selectedCategory])
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produits Agricoles",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: Row(
        children: [
          // 🌾 Liste des catégories
          Container(
            width: 120,
            color: Colors.green.shade50,
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final isSelected = selectedCategory == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = index;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                      horizontal: 8,
                    ),
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green.shade300 : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: Colors.green.withOpacity(0.3),
                            blurRadius: 5,
                            offset: const Offset(0, 3),
                          ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        categories[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.green.shade700,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 🪴 Produits
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              color: Colors.grey.shade100,
              child: GridView.builder(
                itemCount: filteredProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailPage(product: product),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.network(product['image'], height: 80),
                          const SizedBox(height: 10),
                          Text(
                            product['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
