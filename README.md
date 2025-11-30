# Etkinlik Yönetimi Uygulaması

Modern bir Flutter mobil uygulaması ile kişisel etkinliklerinizi yönetin.

## Özellikler

### 🔐 Kullanıcı Kimlik Doğrulama
- E-posta ve şifre ile giriş yapma
- Yeni kullanıcı kaydı oluşturma
- Güvenli oturum yönetimi

### 📅 Takvim Görünümü
- Aylık takvim görünümü
- Etkinlikleri takvimde görüntüleme
- Tarih seçerek etkinlikleri filtreleme
- Seçili tarihteki etkinlikleri listeleme

### 📝 Etkinlik Yönetimi
- Yeni etkinlik oluşturma
- Etkinlik düzenleme
- Etkinlik silme
- Etkinlik durumu güncelleme (Aktif, Tamamlandı, İptal Edildi)

### 📸 Resim Yönetimi
- Kamera ile fotoğraf çekme
- Galeriden fotoğraf seçme
- Etkinliklere resim ekleme
- Eklenen resimleri görüntüleme

### 🔍 Arama ve Filtreleme
- Etkinlikleri başlık ve açıklamaya göre arama
- Duruma göre filtreleme (Aktif, Tamamlandı, İptal Edildi)
- Gerçek zamanlı arama sonuçları

### 📊 İstatistikler
- Toplam etkinlik sayısı
- Aktif etkinlik sayısı
- Tamamlanmış etkinlik sayısı

## Teknik Detaylar

### Kullanılan Teknolojiler

- **Flutter SDK**: ^3.10.1
- **State Management**: Provider ^6.1.1
- **Local Database**: Hive ^2.2.3
- **Calendar**: table_calendar ^3.0.9
- **Image Picker**: image_picker ^1.0.7
- **Date Formatting**: intl ^0.19.0

### Proje Yapısı

```
lib/
├── models/           # Veri modelleri
│   ├── event.dart
│   └── user.dart
├── services/         # Servis katmanı
│   ├── hive_service.dart
│   ├── auth_service.dart
│   ├── event_service.dart
│   └── image_service.dart
├── providers/        # State management
│   ├── auth_provider.dart
│   └── event_provider.dart
├── screens/          # UI ekranları
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── calendar_screen.dart
│   ├── events_list_screen.dart
│   ├── event_detail_screen.dart
│   ├── add_edit_event_screen.dart
│   └── profile_screen.dart
├── utils/            # Yardımcı Sınıflar
│   ├── app_constants.dart
│   ├── app_theme.dart
├── widgets/          # Genel Kullanım 
│   └── common_widgets.dart
└── main.dart         # Ana giriş noktası
```

### Mimari

- **MVVM (Model-View-ViewModel)** mimarisi
- **Provider** ile state management
- **Hive** ile local data persistence
- **Service Layer** ile iş mantığı ayrımı

## Kurulum

### Gereksinimler

- Flutter SDK (3.10.1 veya üzeri)
- Dart SDK
- Android Studio / VS Code
- iOS için: Xcode (macOS)

### Adımlar

1. Projeyi klonlayın
```bash
git clone [repository-url]
cd cldeventmanagment
```

2. Bağımlılıkları yükleyin
```bash
flutter pub get
```

3. Hive adaptörlerini oluşturun
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

4. Uygulamayı çalıştırın
```bash
flutter run
```

## İzinler

### Android
- `CAMERA`: Kamera erişimi
- `READ_EXTERNAL_STORAGE`: Galeri okuma
- `WRITE_EXTERNAL_STORAGE`: Galeri yazma (API 32 ve altı)
- `READ_MEDIA_IMAGES`: Medya okuma (API 33+)

### iOS
- `NSCameraUsageDescription`: Kamera kullanımı
- `NSPhotoLibraryUsageDescription`: Fotoğraf galerisi erişimi
- `NSPhotoLibraryAddUsageDescription`: Fotoğraf kaydetme

## Kullanım

### İlk Giriş

1. Uygulamayı açın
2. "Kayıt Ol" seçeneğini tıklayın
3. Ad, e-posta ve şifre bilgilerinizi girin
4. Hesabınız oluşturulacak ve otomatik giriş yapılacaktır

### Etkinlik Ekleme

1. Ana ekranda sağ alt köşedeki "+" butonuna tıklayın
2. Etkinlik bilgilerini doldurun (Başlık, Açıklama, Tarih, Saat)
3. İsterseniz fotoğraf ekleyin
4. "Kaydet" butonuna basın

### Etkinlik Görüntüleme

- **Takvim**: Etkinlikleri takvim görünümünde görün
- **Liste**: Tüm etkinlikleri liste halinde görün
- Bir etkinliğe tıklayarak detaylarını görüntüleyin

### Etkinlik Düzenleme

1. Etkinlik detay sayfasında düzenle butonuna tıklayın
2. Bilgileri güncelleyin
3. "Güncelle" butonuna basın

## Özellikler

### Responsive Tasarım
- Farklı ekran boyutlarına uyumlu
- Tablet ve telefon desteği

### Offline Çalışma
- Hive local database ile veri saklama
- İnternet bağlantısı gerektirmez

### Modern UI/UX
- Material Design 3
- Temiz ve sezgisel arayüz

## Lisans

Bu proje case-study için geliştirilmiştir.
