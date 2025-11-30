import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class ImageService {
  final ImagePicker _picker = ImagePicker();

  /// Resim seçme fonksiyonu - image_picker'ın kendi izin yönetimini kullanır
  /// Bu yaklaşım daha güvenilirdir çünkü platform-specific izinleri otomatik halleder
  Future<String?> pickImage(ImageSource source) async {
    try {
      debugPrint('========================================');
      debugPrint('🖼️  Starting image picker');
      debugPrint('📱 Platform: ${Platform.operatingSystem}');
      debugPrint('📷 Source: $source');
      debugPrint('========================================');

      // image_picker kendi izin yönetimini halleder
      // Manuel permission_handler kullanmak bazen çakışmalara neden olur
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
        // requestFullMetadata: false, // iOS'ta performans iyileştirmesi
      );

      if (image != null) {
        final path = image.path;
        final fileExists = await File(path).exists();
        final fileSize = fileExists ? await File(path).length() : 0;

        debugPrint('✅ Image picked successfully!');
        debugPrint('   Path: $path');
        debugPrint('   File exists: $fileExists');
        debugPrint('   File size: ${(fileSize / 1024).toStringAsFixed(2)} KB');
        debugPrint('========================================');

        return path;
      } else {
        debugPrint('⚠️  No image selected (user cancelled or permission denied)');
        debugPrint('========================================');
        return null;
      }
    } catch (e, stackTrace) {
      debugPrint('❌ ERROR picking image:');
      debugPrint('   Error: $e');
      debugPrint('   StackTrace: $stackTrace');
      debugPrint('========================================');
      rethrow; // Hatayı üst katmana ilet ki UI'da gösterilebilsin
    }
  }

  Future<void> deleteImage(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      // Silme hatası
    }
  }
}
