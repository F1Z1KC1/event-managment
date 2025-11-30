import 'package:flutter/material.dart';

class AppTheme {
  // Ana mavi renk - Uygulamanın birincil rengi
  // Kullanıldığı yerler:
  // - AppBar arka planı (Tüm ekranlar)
  // - ElevatedButton arka planı (Giriş Yap, Kayıt Ol, Kaydet, Güncelle butonları)
  // - FloatingActionButton arka planı (Etkinlik ekleme butonları)
  // - TextField focus border (Form alanlarına tıklandığında çerçeve rengi)
  // - Bottom Navigation Bar seçili öğe rengi
  // - Login ekranı ikon rengi
  // - Profil ekranı avatar arka planı
  // - Takvim seçili gün dekorasyonu
  // - Etkinlik kartlarındaki ikon arka planları#17A9EC
  static const Color primaryColor = Color(0xFF17A9EC);

  // Koyu mavi renk - İkincil vurgu rengi
  // Kullanıldığı yerler:
  // - Takvim'de "bugün" işaretlemesi (opacity ile birlikte)
  // - ColorScheme secondary olarak tema sisteminde
  static const Color secondaryColor = Color(0xFF0D47A1);

  // Açık mavi renk - Vurgu rengi (Rezerve)
  // Kullanıldığı yerler:
  // - Şu anda doğrudan kullanılmıyor
  // - Gelecekte özel vurgular için kullanılabilir
  static const Color accentColor = Color(0xFF42A5F5);

  // Açık gri renk - Arkaplan rengi
  // Kullanıldığı yerler:
  // - Tüm ekranların Scaffold arka planı
  // - Login, Takvim, Etkinlikler, Profil ekranlarının arkaplanı
  // - ColorScheme surface rengi olarak
  static const Color backgroundColor = Color(0xFFF5F5F5);

  // Beyaz renk - Kart ve içerik alanları
  // Kullanıldığı yerler:
  // - Tüm Card widgetlarının arka planı
  // - Takvim kartı
  // - Etkinlik kartları (liste ve detay ekranlarında)
  // - Profil ekranındaki istatistik ve menü kartları
  // - Bottom Navigation Bar arka planı
  static const Color cardColor = Colors.white;

  // Koyu gri renk - Ana metin rengi (Rezerve)
  // Kullanıldığı yerler:
  // - Şu anda doğrudan kullanılmıyor
  // - Material Design varsayılan metin renkleri kullanılıyor
  // - Gelecekte özel metin stilleri için kullanılabilir
  static const Color textPrimaryColor = Color(0xFF212121);

  // Orta gri renk - İkincil metin ve deaktif öğeler
  // Kullanıldığı yerler:
  // - Bottom Navigation Bar seçilmemiş öğe rengi
  // - Yardımcı metin ve açıklamalar için
  static const Color textSecondaryColor = Color(0xFF757575);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      // Ana renk şeması - Uygulamanın tüm renk paletini tanımlar
      // primary: AppBar, butonlar, FAB, seçili öğeler için kullanılır
      // secondary: Takvimde "bugün" işaretlemesi gibi ikincil vurgular için
      // surface: Scaffold arkaplanı için
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: secondaryColor,
        surface: backgroundColor,
      ),

      // Scaffold arkaplan rengi - Tüm ekranların arkaplanı (backgroundColor)
      scaffoldBackgroundColor: backgroundColor,

      // AppBar teması - Tüm ekranların üst çubuğu
      // backgroundColor: primaryColor (Mavi)
      // foregroundColor: Başlık ve ikon rengi (Beyaz)
      // elevation: 0 = Gölge yok (düz tasarım)
      // centerTitle: Başlığı ortala
      appBarTheme: const AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.white),
      ),

      // Card teması - Tüm kartlar (Takvim, Etkinlikler, Profil kartları)
      // color: cardColor (Beyaz)
      // elevation: 2 = Hafif gölge
      // borderRadius: 12 = Yuvarlatılmış köşeler
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        color: cardColor,
      ),

      // TextField teması - Tüm form alanları (Login, Etkinlik ekleme/düzenleme)
      // filled: true = Arka plan dolu
      // fillColor: Beyaz arka plan
      // border: Normal kenarlık (açık gri)
      // focusedBorder: Tıklandığında kenarlık (primaryColor - Mavi)
      // errorBorder: Hata durumunda kenarlık (Kırmızı)
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),

      // ElevatedButton teması - Tüm yükseltilmiş butonlar
      // backgroundColor: primaryColor (Mavi)
      // foregroundColor: Metin rengi (Beyaz)
      // Kullanıldığı yerler: "Giriş Yap", "Kayıt Ol", "Kaydet", "Güncelle" butonları
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // FloatingActionButton teması - Yuvarlak aksiyon butonları
      // backgroundColor: primaryColor (Mavi)
      // foregroundColor: İkon rengi (Beyaz)
      // Kullanıldığı yerler: Takvim ve Etkinlikler ekranındaki "+" butonları
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 4,
      ),

      // Bottom Navigation Bar teması - Alt sekme çubuğu
      // backgroundColor: Beyaz
      // selectedItemColor: primaryColor (Mavi) - Seçili sekme
      // unselectedItemColor: textSecondaryColor (Gri) - Seçilmemiş sekmeler
      // Kullanıldığı yerler: Ana ekran alt sekmeler (Takvim, Etkinlikler, Profil)
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: primaryColor,
        unselectedItemColor: textSecondaryColor,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
