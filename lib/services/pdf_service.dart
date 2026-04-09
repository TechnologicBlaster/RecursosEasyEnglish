import 'dart:io';
import 'dart:async';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:easyenglish/utils/platform_helper.dart';

class PdfService {
  static final PdfService _instance = PdfService._internal();
  factory PdfService() => _instance;
  PdfService._internal();

  // Cache de rutas
  static final Map<String, String> _pdfCache = {};
  
  // Lista de PDFs disponibles
  static List<String> get availablePdfs {
    return const [
      'assets/pdfs/prueba.pdf',
    ];
  }

  static Future<String> getPdfPath(String assetPath) async {
    try {
      // 1. Verificar caché
      if (_pdfCache.containsKey(assetPath)) {
        final cachedPath = _pdfCache[assetPath]!;
        final file = File(cachedPath);
        if (await file.exists() && await file.length() > 0) {
          return cachedPath;
        } else {
          _pdfCache.remove(assetPath);
        }
      }
      
      // 2. Para web - ruta directa
      if (kIsWeb || PlatformHelper.isWeb) {
        return assetPath;
      }
      
      // 3. Verificar que el asset existe
      if (!await _assetExists(assetPath)) {
        throw Exception('El archivo PDF no existe: $assetPath');
      }
      
      // 4. Obtener directorio según plataforma
      final Directory appDir = await _getAppDirectory();
      
      // 5. Crear directorio para PDFs
      final pdfDir = Directory('${appDir.path}/pdfs');
      if (!await pdfDir.exists()) {
        await pdfDir.create(recursive: true);
      }
      
      // 6. Nombre de archivo seguro
      final fileName = _getSafeFileName(assetPath);
      final File file = File('${pdfDir.path}/$fileName');
      
      // 7. Usar archivo existente si es válido
      if (await file.exists()) {
        final fileSize = await file.length();
        if (fileSize > 0) {
          _pdfCache[assetPath] = file.path;
          return file.path;
        } else {
          await file.delete();
        }
      }
      
      // 8. Copiar PDF desde assets
      final ByteData byteData = await rootBundle.load(assetPath);
      final Uint8List bytes = byteData.buffer.asUint8List(
        byteData.offsetInBytes, 
        byteData.lengthInBytes
      );
      
      if (bytes.isEmpty) {
        throw Exception('El archivo PDF está vacío');
      }
      
      // 9. Escribir archivo
      await file.writeAsBytes(bytes, flush: true);
      
      // 10. Verificar escritura
      final savedSize = await file.length();
      if (savedSize != bytes.length) {
        throw Exception('Error de escritura: tamaño incorrecto');
      }
      
      // 11. Guardar en caché
      _pdfCache[assetPath] = file.path;
      
      return file.path;
      
    } catch (e) {
      throw Exception('Error al cargar el PDF: ${e.toString()}');
    }
  }

  static Future<bool> _assetExists(String assetPath) async {
    try {
      await rootBundle.load(assetPath);
      return true;
    } catch (e) {
      return false;
    }
  }

  static String _getSafeFileName(String assetPath) {
    final name = path.basename(assetPath);
    return name.replaceAll(RegExp(r'[^a-zA-Z0-9\.\-_]'), '_');
  }

  static Future<Directory> _getAppDirectory() async {
    if (PlatformHelper.isAndroid) {
      return await getApplicationDocumentsDirectory();
    } else if (PlatformHelper.isIOS) {
      return await getApplicationDocumentsDirectory();
    } else if (PlatformHelper.isLinux) {
      return await getApplicationSupportDirectory();
    } else {
      return await getTemporaryDirectory();
    }
  }

  // Limpiar caché
  static Future<void> clearCache() async {
    try {
      final appDir = await _getAppDirectory();
      final pdfDir = Directory('${appDir.path}/pdfs');
      
      if (await pdfDir.exists()) {
        await pdfDir.delete(recursive: true);
      }
      
      _pdfCache.clear();
    } catch (e) {
      // Silencioso
    }
  }

  // Verificar PDF - CORREGIDO: RandomAccessFile ya está importado con dart:io
  static Future<bool> isPdfValid(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) return false;
      
      final size = await file.length();
      if (size < 100) return false;
      
      // RandomAccessFile está disponible por import 'dart:io'
      final RandomAccessFile raf = await file.open();
      final List<int> header = await raf.read(5);
      await raf.close();
      
      // Verificar firma PDF: debe comenzar con "%PDF-"
      return header.length >= 4 && 
             header[0] == 37 && // %
             header[1] == 80 && // P
             header[2] == 68 && // D
             header[3] == 70 && // F
             header[4] == 45;   // -
    } catch (e) {
      return false;
    }
  }

  // Obtener tamaño del PDF
  static Future<int> getPdfSize(String assetPath) async {
    try {
      final byteData = await rootBundle.load(assetPath);
      return byteData.lengthInBytes;
    } catch (e) {
      return 0;
    }
  }

  // Verificar si un archivo existe y es accesible
  static Future<bool> isFileAccessible(String filePath) async {
    try {
      final file = File(filePath);
      if (!await file.exists()) return false;
      
      // Intentar abrir y cerrar el archivo para verificar permisos
      final raf = await file.open();
      await raf.close();
      return true;
    } catch (e) {
      return false;
    }
  }
}