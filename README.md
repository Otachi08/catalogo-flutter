# 🛍️ Catálogo Pro - Flutter E-commerce App

![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-MIT-green)

Una aplicación moderna de catálogo de productos construida con Flutter, con carrito de compras, favoritos, persistencia de datos y modo oscuro.

## ✨ Características

### 🎯 Funcionalidades Principales

- ✅ **Catálogo de productos** con imágenes HD de alta calidad
- ✅ **Carrito de compras** con persistencia local (SharedPreferences)
- ✅ **Sistema de favoritos** - Marca tus productos preferidos
- ✅ **Búsqueda en tiempo real** - Encuentra productos instantáneamente
- ✅ **Filtros por categoría** - 5 categorías: Electrónica, Accesorios, Audio, Fotografía, Gaming
- ✅ **Ordenamiento** - Por nombre, precio ascendente/descendente
- ✅ **Dark Mode** - Tema claro y oscuro con switch dinámico
- ✅ **Badges de estado** - "NUEVO", "OFERTA" en productos
- ✅ **Gestión de stock** - Control de inventario por producto
- ✅ **Animaciones fluidas** - Transiciones suaves y feedback visual
- ✅ **Responsive Design** - Funciona en móvil, tablet y desktop

### 🎨 UI/UX

- Material Design 3
- Interfaz limpia y moderna
- Snackbars con iconos y colores contextuales
- Empty states informativos
- Loading screens atractivos
- Hero animations en imágenes de productos

### 🏗️ Arquitectura

- Clean code con separación de responsabilidades
- State management con ChangeNotifier
- Persistencia de datos local
- Modelos de datos bien estructurados
- Manejo robusto de errores

## 📱 Screenshots

> **Nota**: Agregar aquí capturas de pantalla de la aplicación

```
[Pantalla principal] [Detalle producto] [Carrito] [Dark Mode]
```

## 🚀 Instalación y Ejecución

### Prerequisitos

- Flutter SDK 3.0 o superior
- Dart 3.0 o superior
- Editor: VS Code, Android Studio o Antigravity

### Pasos de instalación

1. **Clonar el repositorio**

```bash
git clone https://github.com/tu-usuario/catalogo-pro.git
cd catalogo-pro
```

2. **Instalar dependencias**

```bash
flutter pub get
```

3. **Ejecutar la aplicación**

En Chrome (Web):

```bash
flutter run -d chrome
```

En macOS Desktop:

```bash
flutter run -d macos
```

En iOS Simulator:

```bash
open -a Simulator
flutter run
```

## 📦 Estructura del Proyecto

```
lib/
└── main.dart              # Código principal de la aplicación
    ├── Models             # Producto, ItemCarrito
    ├── Services           # DatabaseService (SharedPreferences)
    ├── Providers          # CarritoProvider (State Management)
    ├── Screens            # HomeScreen, DetalleProducto, CarritoScreen
    └── Widgets            # ProductoCard, CategoriaChip
```

## 🛠️ Tecnologías Utilizadas

- **Flutter 3.0+** - Framework de UI
- **Dart 3.0+** - Lenguaje de programación
- **SharedPreferences** - Persistencia de datos local
- **Material Design 3** - Sistema de diseño
- **ChangeNotifier** - State management

## 📊 Base de Datos

La aplicación utiliza **SharedPreferences** para persistencia local:

- Carrito de compras
- Lista de favoritos

Los datos persisten entre sesiones de la app.

## 🎯 Productos Incluidos

La app incluye **17 productos** en 5 categorías:

- **Electrónica**: iPhone 15 Pro, MacBook Air M3, iPad Pro, Samsung Galaxy S24
- **Accesorios**: AirPods Pro 2, Apple Watch Series 9, Magic Keyboard, Logitech MX Master 3S
- **Audio**: Sony WH-1000XM5, Bose QuietComfort Ultra, JBL Flip 6
- **Fotografía**: Canon EOS R6 Mark II, Sony A7 IV, DJI Mavic 3 Pro
- **Gaming**: PlayStation 5, Xbox Series X, Nintendo Switch OLED, Steam Deck

Todos con imágenes reales de alta calidad desde Unsplash.

## 🔧 Personalización

### Agregar nuevos productos

Edita el archivo `main.dart` en la clase `ProductosData`:

```dart
Producto(
  id: 'tu_id',
  nombre: 'Tu Producto',
  descripcion: 'Descripción detallada',
  precio: 99.99,
  categoria: 'Tu Categoría',
  imagen: 'https://tu-imagen-url.jpg',
  stock: 50,
  esNuevo: true,  // opcional
  enOferta: true, // opcional
  precioAnterior: 129.99, // opcional
),
```

### Modificar temas

Los temas claro y oscuro se pueden personalizar en la clase `CatalogoCompleto`:

```dart
theme: ThemeData(
  primarySwatch: Colors.deepPurple, // Cambia el color principal
  // ... más configuraciones
),
```

## ✅ Features Implementadas

- [x] Catálogo de productos con grid responsivo
- [x] Búsqueda en tiempo real
- [x] Filtros por categoría
- [x] Ordenamiento de productos
- [x] Carrito de compras con CRUD completo
- [x] Persistencia de datos
- [x] Sistema de favoritos
- [x] Dark mode
- [x] Badges (NUEVO, OFERTA)
- [x] Animaciones y transiciones
- [x] Gestión de stock
- [x] Empty states
- [x] Snackbars informativos

## 🔮 Mejoras Futuras

- [ ] Autenticación de usuarios
- [ ] Backend con API REST
- [ ] Pasarela de pagos (Stripe/PayPal)
- [ ] Notificaciones push
- [ ] Testing (Unit, Widget, Integration)
- [ ] CI/CD con GitHub Actions
- [ ] Internacionalización (i18n)
- [ ] Analytics y tracking
- [ ] Comparador de productos
- [ ] Historial de compras
- [ ] Sistema de reviews y ratings

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Para cambios importantes:

1. Fork el proyecto
2. Crea una rama para tu feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para más detalles.

## 👨‍💻 Autor

**Tu Nombre**

- GitHub: [@tu-usuario](https://github.com/tu-usuario)
- LinkedIn: [Tu Perfil](https://linkedin.com/in/tu-perfil)
- Email: tu.email@example.com

## 🙏 Agradecimientos

- Imágenes de productos cortesía de [Unsplash](https://unsplash.com)
- Inspiración de diseño de apps de e-commerce populares
- Comunidad de Flutter

---

⭐ Si te gustó este proyecto, dale una estrella en GitHub!

**Desarrollado con ❤️ usando Flutter**
