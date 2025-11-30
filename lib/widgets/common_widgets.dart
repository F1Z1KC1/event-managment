import 'package:flutter/material.dart';
import '../utils/app_constants.dart';

/// Genel kullanım için yardımcı widget ve fonksiyonlar
class CommonWidgets {
  /// Başarı mesajı göster (yeşil snackbar)
  static void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Hata mesajı göster (kırmızı snackbar)
  static void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  /// Bilgi mesajı göster (mavi snackbar)
  static void showInfoSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blue,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Onay dialogu göster (Evet/Hayır)
  static Future<bool> showConfirmDialog({
    required BuildContext context,
    required String title,
    required String message,
    String confirmText = 'Evet',
    String cancelText = 'İptal',
    Color? confirmColor,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: confirmColor != null
                ? ElevatedButton.styleFrom(backgroundColor: confirmColor)
                : null,
            child: Text(confirmText),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  /// Loading göstergesi
  static Widget loadingIndicator({
    Color? color,
    double size = 20.0,
  }) {
    return SizedBox(
      height: size,
      width: size,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(
          color ?? Colors.white,
        ),
      ),
    );
  }

  /// Boş durum göstergesi
  static Widget emptyState({
    required IconData icon,
    required String message,
    Widget? action,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: AppConstants.iconSizeXXL,
            color: Colors.grey[400],
          ),
          SizedBox(height: AppConstants.spacingL),
          Text(
            message,
            style: TextStyle(
              fontSize: AppConstants.fontSizeL,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          if (action != null) ...[
            SizedBox(height: AppConstants.spacingL),
            action,
          ],
        ],
      ),
    );
  }

  /// Durum chip'i (Aktif, Tamamlandı, İptal)
  static Widget statusChip({
    required String status,
    required String label,
    required Color color,
    IconData? icon,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppConstants.paddingS,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(AppConstants.opacityLight),
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
        border: Border.all(
          color: color.withOpacity(AppConstants.opacityMedium),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: AppConstants.iconSizeS, color: color),
            SizedBox(width: AppConstants.spacingXS),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: AppConstants.fontSizeXS,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// Event status chip helper
  static Widget eventStatusChip(String status) {
    final Color color;
    final String label;
    final IconData icon;

    switch (status) {
      case EventStatus.active:
        color = Colors.green;
        label = AppStrings.active;
        icon = Icons.event_available;
        break;
      case EventStatus.completed:
        color = Colors.blue;
        label = AppStrings.completed;
        icon = Icons.check_circle;
        break;
      case EventStatus.cancelled:
        color = Colors.red;
        label = AppStrings.cancelled;
        icon = Icons.cancel;
        break;
      default:
        color = Colors.grey;
        label = status;
        icon = Icons.info;
    }

    return statusChip(
      status: status,
      label: label,
      color: color,
      icon: icon,
    );
  }

  /// Avatar widget
  static Widget avatarCircle({
    required String text,
    required Color backgroundColor,
    double radius = 50.0,
    double fontSize = 40.0,
  }) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: Text(
        text.substring(0, 1).toUpperCase(),
        style: TextStyle(
          fontSize: fontSize,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// İkon ile bilgi satırı
  static Widget infoRow({
    required IconData icon,
    required String label,
    required String value,
    Color? iconColor,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: AppConstants.iconSizeM,
          color: iconColor ?? Colors.grey[600],
        ),
        SizedBox(width: AppConstants.spacingS),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: AppConstants.fontSizeM,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: AppConstants.fontSizeM,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
