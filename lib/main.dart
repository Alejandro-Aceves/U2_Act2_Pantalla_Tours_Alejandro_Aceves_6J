import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Modelo de datos para una tarjeta de categoría.
class CategoryData {
  final String title;
  final String imageUrl;

  const CategoryData({
    required this.title,
    required this.imageUrl,
  });
}

/// Widget para mostrar una sola tarjeta de categoría.
class CategoryCard extends StatelessWidget {
  final CategoryData category;

  const CategoryCard({
    required this.category,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        image: DecorationImage(
          image: NetworkImage(category.imageUrl),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(10),
      child: Text(
        category.title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
        ),
      ),
    );
  }
}

/// Página principal de exploración.
class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  /// Datos de categorías para el GridView.
  static const List<CategoryData> _categories = [
    CategoryData(title: 'Cultura', imageUrl: 'https://images.unsplash.com/photo-1467269204594-9661b134dd2b?q=80&w=500'),
    CategoryData(title: 'Agua', imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=500'),
    CategoryData(title: 'Al aire libre', imageUrl: 'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?q=80&w=500'),
    CategoryData(title: 'Comida', imageUrl: 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?q=80&w=500'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Text(
                '¿Estás Aburrido?',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A2A3A),
                ),
              ),
              const Text(
                'Encuentra esto y más',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 30),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: _categories.map<Widget>((CategoryData category) {
                  return CategoryCard(category: category);
                }).toList(),
              ),
              const SizedBox(height: 40),
              const Text(
                'Comprueba nuestra\nvariedad de\nactividades.',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A2A3A),
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget raíz de la aplicación.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividades App',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Solo dejamos la ruta principal ya que no hay navegación inferior
      home: const ExplorePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}