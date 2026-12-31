import 'package:flutter/foundation.dart';
import '../models/categoria.dart';
import '../models/movimiento.dart';
import '../models/producto.dart';
import '../services/categorias_service.dart';
import '../services/movimientos_service.dart';
import '../services/productos_service.dart';

class InventarioProvider extends ChangeNotifier {
  final CategoriasService _categoriasService;
  final ProductosService _productosService;
  final MovimientosService _movimientosService;

  List<Categoria> _categorias = [];
  List<Producto> _productos = [];
  List<Movimiento> _movimientos = [];

  bool _loadingProductos = false;
  bool _loadingCategorias = false;
  bool _loadingMovimientos = false;
  bool _submitting = false;
  String? _error;

  String _busqueda = '';
  int? _categoriaFiltroId;
  bool _soloBajoStock = false;
  String? _tipoMovimientoFiltro;

  InventarioProvider(
    this._categoriasService,
    this._productosService,
    this._movimientosService,
  );

  List<Categoria> get categorias => _categorias;
  List<Producto> get productos => _productos;
  List<Movimiento> get movimientos => _movimientos;

  bool get loadingProductos => _loadingProductos;
  bool get loadingCategorias => _loadingCategorias;
  bool get loadingMovimientos => _loadingMovimientos;
  bool get submitting => _submitting;
  String? get error => _error;

  String get busqueda => _busqueda;
  int? get categoriaFiltroId => _categoriaFiltroId;
  bool get soloBajoStock => _soloBajoStock;
  String? get tipoMovimientoFiltro => _tipoMovimientoFiltro;

  int get totalProductos => _productos.length;
  int get totalBajoStock =>
      _productos.where((p) => p.stockActual <= p.stockMinimo).length;

  Future<void> cargarTodo() async {
    await Future.wait([
      cargarCategorias(),
      cargarProductos(),
      cargarMovimientos(),
    ]);
  }

  Future<void> cargarCategorias() async {
    _loadingCategorias = true;
    _error = null;
    notifyListeners();
    try {
      _categorias = await _categoriasService.listar();
    } catch (e) {
      _error = e.toString();
    } finally {
      _loadingCategorias = false;
      notifyListeners();
    }
  }

  Future<void> cargarProductos() async {
    _loadingProductos = true;
    _error = null;
    notifyListeners();
    try {
      _productos = await _productosService.listar(
        buscar: _busqueda,
        categoriaId: _categoriaFiltroId,
        bajoStock: _soloBajoStock,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _loadingProductos = false;
      notifyListeners();
    }
  }

  Future<void> cargarMovimientos() async {
    _loadingMovimientos = true;
    _error = null;
    notifyListeners();
    try {
      _movimientos = await _movimientosService.listar(
        tipo: _tipoMovimientoFiltro,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _loadingMovimientos = false;
      notifyListeners();
    }
  }

  void setBusqueda(String value) {
    _busqueda = value;
    cargarProductos();
  }

  void setCategoriaFiltro(int? id) {
    _categoriaFiltroId = id;
    cargarProductos();
  }

  void toggleBajoStock(bool value) {
    _soloBajoStock = value;
    cargarProductos();
  }

  void setTipoMovimientoFiltro(String? tipo) {
    _tipoMovimientoFiltro = tipo;
    cargarMovimientos();
  }

  Future<String?> crearCategoria(String nombre, String? descripcion) async {
    _submitting = true;
    notifyListeners();
    try {
      await _categoriasService.crear(nombre: nombre, descripcion: descripcion);
      await cargarCategorias();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      _submitting = false;
      notifyListeners();
    }
  }

  Future<String?> actualizarCategoria(
    int id,
    String nombre,
    String? descripcion,
  ) async {
    _submitting = true;
    notifyListeners();
    try {
      await _categoriasService.actualizar(
        id,
        nombre: nombre,
        descripcion: descripcion,
      );
      await cargarCategorias();
      await cargarProductos();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      _submitting = false;
      notifyListeners();
    }
  }

  Future<String?> eliminarCategoria(int id) async {
    try {
      await _categoriasService.eliminar(id);
      await cargarCategorias();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> crearProducto({
    required String sku,
    required String nombre,
    String? descripcion,
    required double precio,
    int stockInicial = 0,
    int stockMinimo = 5,
    required int categoriaId,
  }) async {
    _submitting = true;
    notifyListeners();
    try {
      await _productosService.crear(
        sku: sku,
        nombre: nombre,
        descripcion: descripcion,
        precio: precio,
        stockInicial: stockInicial,
        stockMinimo: stockMinimo,
        categoriaId: categoriaId,
      );
      await cargarProductos();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      _submitting = false;
      notifyListeners();
    }
  }

  Future<String?> actualizarProducto(
    int id, {
    required String sku,
    required String nombre,
    String? descripcion,
    required double precio,
    required int stockMinimo,
    required int categoriaId,
  }) async {
    _submitting = true;
    notifyListeners();
    try {
      await _productosService.actualizar(
        id,
        sku: sku,
        nombre: nombre,
        descripcion: descripcion,
        precio: precio,
        stockMinimo: stockMinimo,
        categoriaId: categoriaId,
      );
      await cargarProductos();
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      _submitting = false;
      notifyListeners();
    }
  }

  Future<String?> eliminarProducto(int id) async {
    try {
      await _productosService.eliminar(id);
      await cargarProductos();
      return null;
    } catch (e) {
      return e.toString();
    }
  }

  Future<String?> registrarMovimiento({
    required int productoId,
    required String tipo,
    required int cantidad,
    String? motivo,
  }) async {
    _submitting = true;
    notifyListeners();
    try {
      await _movimientosService.registrar(
        productoId: productoId,
        tipo: tipo,
        cantidad: cantidad,
        motivo: motivo,
      );
      await Future.wait([
        cargarProductos(),
        cargarMovimientos(),
      ]);
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      _submitting = false;
      notifyListeners();
    }
  }
}
