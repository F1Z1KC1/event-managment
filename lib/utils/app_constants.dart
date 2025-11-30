// Uygulama genelinde kullanılan sabit değerler
class AppConstants {
  // Spacing değerleri
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 12.0;
  static const double spacingL = 16.0;
  static const double spacingXL = 24.0;
  static const double spacingXXL = 32.0;
  static const double spacingXXXL = 40.0;

  // Border radius değerleri
  static const double borderRadiusS = 8.0;
  static const double borderRadiusM = 12.0;
  static const double borderRadiusL = 20.0;

  // Padding değerleri
  static const double paddingS = 8.0;
  static const double paddingM = 12.0;
  static const double paddingL = 16.0;
  static const double paddingXL = 24.0;

  // Icon boyutları
  static const double iconSizeS = 16.0;
  static const double iconSizeM = 20.0;
  static const double iconSizeL = 24.0;
  static const double iconSizeXL = 48.0;
  static const double iconSizeXXL = 64.0;
  static const double iconSizeXXXL = 80.0;

  // Font boyutları
  static const double fontSizeXS = 10.0;
  static const double fontSizeS = 12.0;
  static const double fontSizeM = 14.0;
  static const double fontSizeL = 16.0;
  static const double fontSizeXL = 18.0;
  static const double fontSizeXXL = 20.0;
  static const double fontSizeXXXL = 24.0;
  static const double fontSizeHeadline = 40.0;

  // Elevation değerleri
  static const double elevationNone = 0.0;
  static const double elevationS = 2.0;
  static const double elevationM = 4.0;
  static const double elevationL = 8.0;

  // Boyut sabitleri
  static const double avatarSizeS = 40.0;
  static const double avatarSizeM = 50.0;
  static const double avatarSizeL = 60.0;
  static const double avatarSizeXL = 100.0;

  static const double buttonHeight = 50.0;
  static const double imageHeight = 200.0;
  static const double imageHeightLarge = 250.0;

  // Opasity değerleri
  static const double opacityLight = 0.1;
  static const double opacityMedium = 0.3;
  static const double opacityHigh = 0.5;

  // Resim ayarları
  static const int imageMaxWidth = 1920;
  static const int imageMaxHeight = 1920;
  static const int imageQuality = 85;

  // Validasyon
  static const int minPasswordLength = 6;

  // Animasyon süreleri (milliseconds)
  static const int animationDurationShort = 200;
  static const int animationDurationMedium = 300;
  static const int animationDurationLong = 500;
}

// Uygulama metinleri
class AppStrings {
  // Login Ekranı
  static const String appTitle = 'Etkinlik Yönetimi';
  static const String loginTitle = 'Hesabınıza giriş yapın';
  static const String registerTitle = 'Yeni hesap oluşturun';
  static const String email = 'E-posta';
  static const String password = 'Şifre';
  static const String name = 'Ad Soyad';
  static const String login = 'Giriş Yap';
  static const String register = 'Kayıt Ol';
  static const String noAccount = 'Hesabınız yok mu? Kayıt olun';
  static const String hasAccount = 'Zaten hesabınız var mı? Giriş yapın';

  // Validasyon Mesajları
  static const String pleaseEnterEmail = 'Lütfen e-posta adresinizi girin';
  static const String pleaseEnterValidEmail = 'Geçerli bir e-posta adresi girin';
  static const String pleaseEnterPassword = 'Lütfen şifrenizi girin';
  static const String passwordTooShort = 'Şifre en az 6 karakter olmalıdır';
  static const String pleaseEnterName = 'Lütfen adınızı girin';
  static const String pleaseEnterTitle = 'Lütfen bir başlık girin';
  static const String pleaseEnterDescription = 'Lütfen bir açıklama girin';

  // Error Mesajları
  static const String loginError = 'E-posta veya şifre hatalı';
  static const String registerError = 'Bu e-posta adresi zaten kullanılıyor';

  // Bottom Navigation
  static const String calendar = 'Takvim';
  static const String events = 'Etkinlikler';
  static const String profile = 'Profil';

  // Event
  static const String newEvent = 'Yeni Etkinlik';
  static const String editEvent = 'Etkinlik Düzenle';
  static const String eventDetail = 'Etkinlik Detayı';
  static const String eventsList = 'Etkinlikler';
  static const String addPhoto = 'Fotoğraf Ekle';
  static const String changePhoto = 'Fotoğrafı Değiştir';
  static const String removePhoto = 'Resmi Kaldır';
  static const String title = 'Başlık';
  static const String description = 'Açıklama';
  static const String date = 'Tarih';
  static const String time = 'Saat';
  static const String status = 'Durum';
  static const String save = 'Kaydet';
  static const String update = 'Güncelle';
  static const String delete = 'Sil';
  static const String cancel = 'İptal';
  static const String camera = 'Kamera';
  static const String gallery = 'Galeri';

  // Event Status
  static const String active = 'Aktif';
  static const String completed = 'Tamamlandı';
  static const String cancelled = 'İptal Edildi';
  static const String all = 'Tümü';

  // Messages
  static const String eventAdded = 'Etkinlik başarıyla eklendi';
  static const String eventUpdated = 'Etkinlik başarıyla güncellendi';
  static const String eventDeleted = 'Etkinlik silindi';
  static const String statusUpdated = 'Etkinlik durumu güncellendi';
  static const String noEventsFound = 'Arama sonucu bulunamadı';
  static const String noEventsYet = 'Henüz etkinlik eklenmemiş';
  static const String noEventsOnDate = 'Bu tarihte etkinlik yok';
  static const String selectDate = 'Bir tarih seçin';
  static const String searchEvents = 'Etkinlik ara...';

  // Dialogs
  static const String logout = 'Çıkış Yap';
  static const String logoutConfirm = 'Çıkış yapmak istediğinizden emin misiniz?';
  static const String deleteEvent = 'Etkinliği Sil';
  static const String deleteEventConfirm = 'Bu etkinliği silmek istediğinizden emin misiniz?';

  // Profile
  static const String statistics = 'İstatistikler';
  static const String total = 'Toplam';
  static const String about = 'Hakkında';
  static const String createdAt = 'Oluşturulma';
  static const String lastUpdate = 'Son Güncelleme';

  // Actions
  static const String completeEvent = 'Tamamla';
  static const String cancelEvent = 'İptal Et';
  static const String activateEvent = 'Aktif Et';
  static const String addNewEvent = 'Yeni Etkinlik Ekle';
  static const String filter = 'Filtrele';
  static const String close = 'Kapat';
  static const String today = 'Bugün';
}

// Hive Box İsimleri
class HiveBoxes {
  static const String events = 'events';
  static const String users = 'users';
  static const String settings = 'settings';
}

// Hive Keys
class HiveKeys {
  static const String currentUserId = 'current_user_id';
}

// Event Status Values
class EventStatus {
  static const String active = 'active';
  static const String completed = 'completed';
  static const String cancelled = 'cancelled';
  static const String all = 'all';
}
