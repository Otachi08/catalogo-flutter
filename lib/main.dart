import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CatalogoCompleto());
}

class CatalogoCompleto extends StatefulWidget {
  const CatalogoCompleto({Key? key}) : super(key: key);

  @override
  State<CatalogoCompleto> createState() => _CatalogoCompletoState();
}

class _CatalogoCompletoState extends State<CatalogoCompleto> {
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo Pro',
      debugShowCheckedModeBanner: false,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.grey[50],
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: HomeScreen(toggleTheme: toggleTheme, isDarkMode: isDarkMode),
    );
  }
}

// ==================== MODELOS ====================
class Producto {
  final String id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String categoria;
  final String imagen;
  final int stock;
  final bool esNuevo;
  final bool enOferta;
  final double? precioAnterior;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.categoria,
    required this.imagen,
    required this.stock,
    this.esNuevo = false,
    this.enOferta = false,
    this.precioAnterior,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'nombre': nombre,
        'descripcion': descripcion,
        'precio': precio,
        'categoria': categoria,
        'imagen': imagen,
        'stock': stock,
        'esNuevo': esNuevo,
        'enOferta': enOferta,
        'precioAnterior': precioAnterior,
      };

  factory Producto.fromJson(Map<String, dynamic> json) => Producto(
        id: json['id'],
        nombre: json['nombre'],
        descripcion: json['descripcion'],
        precio: (json['precio'] as num).toDouble(),
        categoria: json['categoria'],
        imagen: json['imagen'],
        stock: json['stock'],
        esNuevo: json['esNuevo'] ?? false,
        enOferta: json['enOferta'] ?? false,
        precioAnterior: json['precioAnterior']?.toDouble(),
      );
}

class ItemCarrito {
  final Producto producto;
  int cantidad;

  ItemCarrito({required this.producto, this.cantidad = 1});

  double get total => producto.precio * cantidad;

  Map<String, dynamic> toJson() => {
        'producto': producto.toJson(),
        'cantidad': cantidad,
      };

  factory ItemCarrito.fromJson(Map<String, dynamic> json) => ItemCarrito(
        producto: Producto.fromJson(json['producto']),
        cantidad: json['cantidad'],
      );
}

// ==================== BASE DE DATOS ====================
class DatabaseService {
  static const String carritoKey = 'carrito_compras';
  static const String favoritosKey = 'favoritos';

  static Future<void> guardarCarrito(List<ItemCarrito> items) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final itemsJson = items.map((item) => item.toJson()).toList();
      await prefs.setString(carritoKey, jsonEncode(itemsJson));
    } catch (e) {
      debugPrint('Error guardando carrito: $e');
    }
  }

  static Future<List<ItemCarrito>> cargarCarrito() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final carritoJson = prefs.getString(carritoKey);
      if (carritoJson == null || carritoJson.isEmpty) return [];
      final List<dynamic> decoded = jsonDecode(carritoJson);
      return decoded.map((item) => ItemCarrito.fromJson(item)).toList();
    } catch (e) {
      debugPrint('Error cargando carrito: $e');
      return [];
    }
  }

  static Future<void> limpiarCarrito() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(carritoKey);
    } catch (e) {
      debugPrint('Error limpiando carrito: $e');
    }
  }

  static Future<void> guardarFavoritos(Set<String> favoritos) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(favoritosKey, favoritos.toList());
    } catch (e) {
      debugPrint('Error guardando favoritos: $e');
    }
  }

  static Future<Set<String>> cargarFavoritos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final favs = prefs.getStringList(favoritosKey);
      return favs?.toSet() ?? {};
    } catch (e) {
      debugPrint('Error cargando favoritos: $e');
      return {};
    }
  }
}

// ==================== DATOS DE PRODUCTOS ====================
class ProductosData {
  static final List<Producto> productos = [
    // ELECTRÓNICA
    Producto(
      id: 'e1',
      nombre: 'iPhone 15 Pro',
      descripcion:
          'Chip A17 Pro, Cámara de 48MP, Titanio. El iPhone más potente.',
      precio: 899.00,
      precioAnterior: 999.00,
      categoria: 'Electrónica',
      imagen:
          'https://images.unsplash.com/photo-1696446702052-1367da5dd77d?w=800&q=85&fit=crop',
      stock: 15,
      esNuevo: true,
      enOferta: true,
    ),
    Producto(
      id: 'e2',
      nombre: 'MacBook Air M3',
      descripcion: 'Chip M3, 13 pulgadas, 8GB RAM, 256GB SSD.',
      precio: 1299.00,
      categoria: 'Electrónica',
      imagen:
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=800&q=85&fit=crop',
      stock: 8,
      esNuevo: true,
    ),
    Producto(
      id: 'e3',
      nombre: 'iPad Pro 12.9"',
      descripcion: 'Chip M2, Pantalla Liquid Retina XDR.',
      precio: 1099.00,
      categoria: 'Electrónica',
      imagen:
          'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=800&q=85&fit=crop',
      stock: 12,
    ),
    Producto(
      id: 'e4',
      nombre: 'Samsung Galaxy S24',
      descripcion: 'Snapdragon 8 Gen 3, Cámara 200MP.',
      precio: 799.00,
      precioAnterior: 899.00,
      categoria: 'Electrónica',
      imagen:
          'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=800&q=85&fit=crop',
      stock: 20,
      enOferta: true,
    ),
    // ACCESORIOS
    Producto(
      id: 'a1',
      nombre: 'AirPods Pro 2',
      descripcion: 'Cancelación de ruido activa, Audio espacial.',
      precio: 249.00,
      categoria: 'Accesorios',
      imagen:
          'https://images.unsplash.com/photo-1606841837239-c5a1a4a07af7?w=800&q=85&fit=crop',
      stock: 30,
    ),
    Producto(
      id: 'a2',
      nombre: 'Apple Watch Series 9',
      descripcion: 'Pantalla always-on, Chip S9.',
      precio: 399.00,
      categoria: 'Accesorios',
      imagen:
          'https://images.unsplash.com/photo-1434493789847-2f02dc6ca35d?w=800&q=85&fit=crop',
      stock: 25,
      esNuevo: true,
    ),
    Producto(
      id: 'a3',
      nombre: 'Magic Keyboard',
      descripcion: 'Teclado inalámbrico con Touch ID.',
      precio: 149.00,
      categoria: 'Accesorios',
      imagen:
          'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=800&q=85&fit=crop',
      stock: 40,
    ),
    Producto(
      id: 'a4',
      nombre: 'Logitech MX Master 3S',
      descripcion: 'Mouse ergonómico, 8K DPI.',
      precio: 99.00,
      categoria: 'Accesorios',
      imagen:
          'https://images.unsplash.com/photo-1527864550417-7fd91fc51a46?w=800&q=85&fit=crop',
      stock: 35,
    ),
    // AUDIO
    Producto(
      id: 'au1',
      nombre: 'Sony WH-1000XM5',
      descripcion: 'Cancelación de ruido líder, 30h batería.',
      precio: 349.00,
      precioAnterior: 399.00,
      categoria: 'Audio',
      imagen:
          'https://images.unsplash.com/photo-1546435770-a3e426bf472b?w=800&q=85&fit=crop',
      stock: 18,
      enOferta: true,
    ),
    Producto(
      id: 'au2',
      nombre: 'Bose QuietComfort Ultra',
      descripcion: 'Audio espacial inmersivo.',
      precio: 429.00,
      categoria: 'Audio',
      imagen:
          'https://images.unsplash.com/photo-1484704849700-f032a568e944?w=800&q=85&fit=crop',
      stock: 15,
    ),
    Producto(
      id: 'au3',
      nombre: 'JBL Flip 6',
      descripcion: 'Altavoz portátil resistente al agua.',
      precio: 129.00,
      categoria: 'Audio',
      imagen:
          'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=800&q=85&fit=crop',
      stock: 50,
    ),
    // FOTOGRAFÍA
    Producto(
      id: 'f1',
      nombre: 'Canon EOS R6 Mark II',
      descripcion: 'Sensor 24MP, Vídeo 6K.',
      precio: 2499.00,
      categoria: 'Fotografía',
      imagen:
          'https://images.unsplash.com/photo-1502920917128-1aa500764cbd?w=800&q=85&fit=crop',
      stock: 5,
    ),
    Producto(
      id: 'f2',
      nombre: 'Sony A7 IV',
      descripcion: 'Full frame 33MP, Vídeo 4K 60fps.',
      precio: 2299.00,
      categoria: 'Fotografía',
      imagen:
          'https://images.unsplash.com/photo-1606980702688-b6a0e5c82641?w=800&q=85&fit=crop',
      stock: 7,
    ),
    Producto(
      id: 'f3',
      nombre: 'DJI Mavic 3 Pro',
      descripcion: 'Drone con cámara Hasselblad.',
      precio: 2199.00,
      categoria: 'Fotografía',
      imagen:
          'https://images.unsplash.com/photo-1473968512647-3e447244af8f?w=800&q=85&fit=crop',
      stock: 10,
      esNuevo: true,
    ),
    // GAMING
    Producto(
      id: 'g1',
      nombre: 'PlayStation 5',
      descripcion: 'Consola next-gen, SSD ultra rápido.',
      precio: 499.00,
      categoria: 'Gaming',
      imagen:
          'https://images.unsplash.com/photo-1606813907291-d86efa9b94db?w=800&q=85&fit=crop',
      stock: 12,
    ),
    Producto(
      id: 'g2',
      nombre: 'Xbox Series X',
      descripcion: '4K a 120fps, SSD 1TB.',
      precio: 499.00,
      categoria: 'Gaming',
      imagen:
          'https://images.unsplash.com/photo-1621259182978-fbf93132d53d?w=800&q=85&fit=crop',
      stock: 10,
    ),
    Producto(
      id: 'g3',
      nombre: 'Nintendo Switch OLED',
      descripcion: 'Pantalla OLED 7", 64GB.',
      precio: 349.00,
      categoria: 'Gaming',
      imagen:
          'https://images.unsplash.com/photo-1578303512597-81e6cc155b3e?w=800&q=85&fit=crop',
      stock: 22,
    ),
    Producto(
      id: 'g4',
      nombre: 'Steam Deck',
      descripcion: 'PC portátil para gaming.',
      precio: 399.00,
      categoria: 'Gaming',
      imagen:
          'https://images.unsplash.com/photo-1612287230202-1ff1d85d1bdf?w=800&q=85&fit=crop',
      stock: 8,
      esNuevo: true,
    ),
  ];

  static List<String> get categorias {
    return productos.map((p) => p.categoria).toSet().toList()..sort();
  }
}

// ==================== GESTOR DE ESTADO ====================
class CarritoProvider extends ChangeNotifier {
  List<ItemCarrito> _items = [];
  Set<String> _favoritos = {};
  bool _cargado = false;

  List<ItemCarrito> get items => _items;
  Set<String> get favoritos => _favoritos;
  bool get cargado => _cargado;

  int get cantidadTotal => _items.fold(0, (sum, item) => sum + item.cantidad);
  double get totalGeneral => _items.fold(0, (sum, item) => sum + item.total);

  bool esFavorito(String productoId) => _favoritos.contains(productoId);

  Future<void> cargarDatos() async {
    if (_cargado) return;
    _items = await DatabaseService.cargarCarrito();
    _favoritos = await DatabaseService.cargarFavoritos();
    _cargado = true;
    notifyListeners();
  }

  Future<void> toggleFavorito(String productoId) async {
    if (_favoritos.contains(productoId)) {
      _favoritos.remove(productoId);
    } else {
      _favoritos.add(productoId);
    }
    await DatabaseService.guardarFavoritos(_favoritos);
    notifyListeners();
  }

  Future<void> agregarProducto(Producto producto) async {
    final index = _items.indexWhere((item) => item.producto.id == producto.id);
    if (index >= 0) {
      _items[index].cantidad++;
    } else {
      _items.add(ItemCarrito(producto: producto));
    }
    await DatabaseService.guardarCarrito(_items);
    notifyListeners();
  }

  Future<void> eliminarProducto(String productoId) async {
    _items.removeWhere((item) => item.producto.id == productoId);
    await DatabaseService.guardarCarrito(_items);
    notifyListeners();
  }

  Future<void> actualizarCantidad(String productoId, int cantidad) async {
    final index = _items.indexWhere((item) => item.producto.id == productoId);
    if (index >= 0) {
      if (cantidad <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].cantidad = cantidad;
      }
      await DatabaseService.guardarCarrito(_items);
      notifyListeners();
    }
  }

  Future<void> limpiarCarrito() async {
    _items.clear();
    await DatabaseService.limpiarCarrito();
    notifyListeners();
  }
}

// ==================== PANTALLA PRINCIPAL ====================
class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    Key? key,
    required this.toggleTheme,
    required this.isDarkMode,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final CarritoProvider carrito = CarritoProvider();
  String categoriaSeleccionada = 'Todos';
  String busqueda = '';
  bool _iniciado = false;
  String ordenarPor = 'nombre';
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _inicializar();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _inicializar() async {
    await carrito.cargarDatos();
    if (mounted) {
      setState(() => _iniciado = true);
      _animController.forward();
    }
  }

  List<Producto> get productosFiltrados {
    var productos = ProductosData.productos;

    if (categoriaSeleccionada != 'Todos') {
      productos =
          productos.where((p) => p.categoria == categoriaSeleccionada).toList();
    }

    if (busqueda.isNotEmpty) {
      productos = productos
          .where((p) =>
              p.nombre.toLowerCase().contains(busqueda.toLowerCase()) ||
              p.descripcion.toLowerCase().contains(busqueda.toLowerCase()))
          .toList();
    }

    // Ordenar
    switch (ordenarPor) {
      case 'precio_asc':
        productos.sort((a, b) => a.precio.compareTo(b.precio));
        break;
      case 'precio_desc':
        productos.sort((a, b) => b.precio.compareTo(a.precio));
        break;
      case 'nombre':
        productos.sort((a, b) => a.nombre.compareTo(b.nombre));
        break;
    }

    return productos;
  }

  @override
  Widget build(BuildContext context) {
    if (!_iniciado) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_bag,
                  size: 80, color: Theme.of(context).primaryColor),
              const SizedBox(height: 24),
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Cargando catálogo...',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo Pro',
            style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.toggleTheme,
            tooltip: 'Cambiar tema',
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CarritoScreen(carrito: carrito),
                    ),
                  ).then((_) => setState(() {}));
                },
              ),
              if (carrito.cantidadTotal > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints:
                        const BoxConstraints(minWidth: 20, minHeight: 20),
                    child: Text(
                      '${carrito.cantidadTotal}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FadeTransition(
        opacity: _animController,
        child: Column(
          children: [
            // Búsqueda
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Buscar productos...',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                      ),
                      onChanged: (value) => setState(() => busqueda = value),
                    ),
                  ),
                  const SizedBox(width: 8),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.sort),
                    onSelected: (value) => setState(() => ordenarPor = value),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                          value: 'nombre', child: Text('Nombre')),
                      const PopupMenuItem(
                          value: 'precio_asc',
                          child: Text('Precio: Menor a Mayor')),
                      const PopupMenuItem(
                          value: 'precio_desc',
                          child: Text('Precio: Mayor a Menor')),
                    ],
                  ),
                ],
              ),
            ),

            // Categorías
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildCategoriaChip('Todos'),
                  ...ProductosData.categorias
                      .map((cat) => _buildCategoriaChip(cat)),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Grid
            Expanded(
              child: productosFiltrados.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off,
                              size: 80, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'No se encontraron productos',
                            style: TextStyle(
                                fontSize: 18, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: productosFiltrados.length,
                      itemBuilder: (context, index) {
                        final producto = productosFiltrados[index];
                        return ProductoCard(
                          producto: producto,
                          carrito: carrito,
                          onAgregarCarrito: () async {
                            await carrito.agregarProducto(producto);
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Row(
                                    children: [
                                      const Icon(Icons.check_circle,
                                          color: Colors.white),
                                      const SizedBox(width: 8),
                                      Text('${producto.nombre} agregado'),
                                    ],
                                  ),
                                  duration: const Duration(seconds: 2),
                                  backgroundColor: Colors.green,
                                  action: SnackBarAction(
                                    label: 'Ver',
                                    textColor: Colors.white,
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              CarritoScreen(carrito: carrito),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              );
                              setState(() {});
                            }
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriaChip(String categoria) {
    final isSelected = categoriaSeleccionada == categoria;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(categoria),
        selected: isSelected,
        onSelected: (selected) =>
            setState(() => categoriaSeleccionada = categoria),
        backgroundColor: Colors.grey[200],
        selectedColor: Theme.of(context).primaryColor,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

// ==================== CARD DE PRODUCTO ====================
class ProductoCard extends StatelessWidget {
  final Producto producto;
  final CarritoProvider carrito;
  final VoidCallback onAgregarCarrito;

  const ProductoCard({
    Key? key,
    required this.producto,
    required this.carrito,
    required this.onAgregarCarrito,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetalleProducto(producto: producto, carrito: carrito),
          ),
        );
      },
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(12)),
                    child: Image.network(
                      producto.imagen,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      cacheWidth: 600,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey[300],
                        child: const Icon(Icons.image_not_supported, size: 40),
                      ),
                    ),
                  ),
                  if (producto.esNuevo)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'NUEVO',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  if (producto.enOferta)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Text(
                          'OFERTA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    top: 8,
                    right: producto.enOferta ? 68 : 8,
                    child: GestureDetector(
                      onTap: () => carrito.toggleFavorito(producto.id),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          carrito.esFavorito(producto.id)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    producto.nombre,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 12),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    producto.categoria,
                    style: TextStyle(color: Colors.grey[600], fontSize: 10),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (producto.precioAnterior != null)
                            Text(
                              '\$${producto.precioAnterior!.toStringAsFixed(2)}',
                              style: const TextStyle(
                                decoration: TextDecoration.lineThrough,
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),
                          Text(
                            '\$${producto.precio.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: Theme.of(context).primaryColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart, size: 18),
                        onPressed: onAgregarCarrito,
                        color: Theme.of(context).primaryColor,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== DETALLE PRODUCTO ====================
class DetalleProducto extends StatelessWidget {
  final Producto producto;
  final CarritoProvider carrito;

  const DetalleProducto({
    Key? key,
    required this.producto,
    required this.carrito,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(producto.nombre),
        actions: [
          IconButton(
            icon: Icon(
              carrito.esFavorito(producto.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () => carrito.toggleFavorito(producto.id),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'producto_${producto.id}',
              child: Image.network(
                producto.imagen,
                width: double.infinity,
                height: 400,
                fit: BoxFit.cover,
                cacheWidth: 1200,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          producto.nombre,
                          style: const TextStyle(
                              fontSize: 28, fontWeight: FontWeight.bold),
                        ),
                      ),
                      if (producto.esNuevo)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'NUEVO',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      producto.categoria,
                      style: TextStyle(
                        fontSize: 14,
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      if (producto.precioAnterior != null) ...[
                        Text(
                          '\$${producto.precioAnterior!.toStringAsFixed(2)}',
                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                            fontSize: 24,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      Text(
                        '\$${producto.precio.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      if (producto.enOferta)
                        Container(
                          margin: const EdgeInsets.only(left: 12),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${((1 - producto.precio / producto.precioAnterior!) * 100).toInt()}% OFF',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.inventory_2,
                          color: Colors.grey[600], size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Stock disponible: ${producto.stock} unidades',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Descripción',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    producto.descripcion,
                    style: TextStyle(
                        fontSize: 16, color: Colors.grey[800], height: 1.6),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: () async {
              await carrito.agregarProducto(producto);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.white),
                        const SizedBox(width: 8),
                        Text('${producto.nombre} agregado al carrito'),
                      ],
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Agregar al Carrito',
                style: TextStyle(fontSize: 18)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
      ),
    );
  }
}

// ==================== CARRITO ====================
class CarritoScreen extends StatefulWidget {
  final CarritoProvider carrito;

  const CarritoScreen({Key? key, required this.carrito}) : super(key: key);

  @override
  State<CarritoScreen> createState() => _CarritoScreenState();
}

class _CarritoScreenState extends State<CarritoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrito de Compras'),
        actions: [
          if (widget.carrito.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Limpiar carrito'),
                    content:
                        const Text('¿Deseas eliminar todos los productos?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text('Cancelar'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Limpiar'),
                      ),
                    ],
                  ),
                );
                if (confirm == true) {
                  await widget.carrito.limpiarCarrito();
                  setState(() {});
                }
              },
            ),
        ],
      ),
      body: widget.carrito.items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined,
                      size: 100, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Tu carrito está vacío',
                    style: TextStyle(fontSize: 20, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.shopping_bag),
                    label: const Text('Ir a comprar'),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: widget.carrito.items.length,
                    itemBuilder: (context, index) {
                      final item = widget.carrito.items[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  item.producto.imagen,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  cacheWidth: 200,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.producto.nombre,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '\$${item.producto.precio.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        color: Theme.of(context).primaryColor,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.remove_circle),
                                          onPressed: () async {
                                            await widget.carrito
                                                .actualizarCantidad(
                                              item.producto.id,
                                              item.cantidad - 1,
                                            );
                                            setState(() {});
                                          },
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12),
                                          child: Text(
                                            '${item.cantidad}',
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.add_circle),
                                          onPressed: () async {
                                            if (item.cantidad <
                                                item.producto.stock) {
                                              await widget.carrito
                                                  .actualizarCantidad(
                                                item.producto.id,
                                                item.cantidad + 1,
                                              );
                                              setState(() {});
                                            }
                                          },
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () async {
                                      await widget.carrito
                                          .eliminarProducto(item.producto.id);
                                      setState(() {});
                                    },
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '\$${item.total.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total:',
                              style: TextStyle(
                                  fontSize: 24, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              '\$${widget.carrito.totalGeneral.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Row(
                                    children: [
                                      Icon(Icons.check_circle,
                                          color: Colors.green, size: 32),
                                      const SizedBox(width: 12),
                                      const Text('¡Compra exitosa!'),
                                    ],
                                  ),
                                  content: Text(
                                    'Total pagado: \$${widget.carrito.totalGeneral.toStringAsFixed(2)}\n\nGracias por tu compra.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        widget.carrito.limpiarCarrito();
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      },
                                      child: const Text('OK'),
                                    ),
                                  ],
                                ),
                              );
                            },
                            icon: const Icon(Icons.payment),
                            label: const Text(
                              'Proceder al Pago',
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
