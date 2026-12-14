# Mini Katalog Uygulaması

Flutter günlük eğitimi kapsamında geliştirilen **meren** mağazasının, ürünlerin listelendiği, detaylarının görüntülendiği ve basit bir sepet simülasyonu içeren mobil katalog uygulaması.

Uygulama; widget yapısı, sayfa geçişleri (Navigator / Named Routes), route argümanları, JSON verisinden model oluşturma, `GridView` ile kart tabanlı tasarım, asset yönetimi ve basit state güncelleme konularını uygulamalı olarak gösterir. Eğitim kapsamı gereği **ekstra paket kullanılmamıştır**; yalnızca Flutter SDK (`material.dart`) kullanılmıştır.

## Ekran Görüntüleri

**Açık mod**

| Keşfet (Ana Sayfa) | Ürün Detayı | Sepet |
|:---:|:---:|:---:|
| <img src="screenshots/01_kesfet.png" width="220"> | <img src="screenshots/02_detay.png" width="220"> | <img src="screenshots/03_sepet.png" width="220"> |

**Karanlık mod**

| Keşfet (Ana Sayfa) | Ürün Detayı | Sepet | İletişim |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/04_kesfet_karanlik.png" width="180"> | <img src="screenshots/05_detay_karanlik.png" width="180"> | <img src="screenshots/06_sepet_karanlik.png" width="180"> | <img src="screenshots/07_iletisim_karanlik.png" width="180"> |

## Özellikler

- **Keşfet (ana sayfa / ürün listesi):** arama kutusu, banner, kategori filtresi (`setState`) ve `GridView.builder` ile 2 sütunlu ürün kartları
- **Ürün detayı:** büyük ürün görseli, açıklama, özellik kutuları, fiyat ve "Sepete Ekle" butonu (sepetteki adet `setState` ile buton üzerinde güncellenir)
- **Sepet (simülasyon):** `ListView.builder` + `ListTile` ile ürünler, adet arttırma/azaltma, toplam tutar, "Siparişi Tamamla"
- Sepet ikonundaki rozet, sepete ürün eklendikçe `setState` ile tüm sayfalarda anında güncellenir
- **Karanlık mod:** ana sayfadaki ay/güneş butonu ile açık ve karanlık tema arasında geçiş
- Sayfa sonunda mağaza adı ve iletişim adresi (meren@gmail.com)
- Chrome veya Windows'ta açıldığında uygulama ekranda telefon çerçevesi içinde gösterilir
- Sade siyah-beyaz Material 3 teması

## Kullanılan Teknolojiler

| | Sürüm |
|---|---|
| Flutter | 3.32.7 (stable) |
| Dart | 3.8.1 |
| Paketler | Yalnızca Flutter SDK (`material.dart`) |

## Proje Yapısı

```
lib/
├── main.dart                       # Uygulama girişi (MaterialApp)
├── routes.dart                     # Named route tanımları, route argümanları
├── theme/
│   └── app_theme.dart              # Açık/karanlık tema, tema geçişi, mağaza bilgileri
├── models/
│   └── product.dart                # Ürün modeli (fromJson / toJson)
├── data/
│   ├── product_repository.dart     # JSON asset'ten veri okuma (API simülasyonu)
│   └── cart.dart                   # Sepet verisi (ChangeNotifier)
├── screens/
│   ├── home_screen.dart            # Keşfet: arama, banner, filtre, ürün grid'i
│   ├── product_detail_screen.dart  # Ürün detayı
│   └── cart_screen.dart            # Sepet
└── widgets/
    ├── product_card.dart           # GridView ürün kartı
    ├── product_image.dart          # Image.asset ile ürün görseli
    ├── cart_button.dart            # Rozetli sepet butonu (setState)
    ├── back_app_bar.dart           # "< Geri" başlıklı AppBar
    ├── theme_toggle_button.dart    # Açık/karanlık mod butonu
    └── phone_frame.dart            # Web/Windows'ta telefon çerçevesi
assets/
├── data/products.json              # Ürün verisi (JSON)
└── images/
    ├── banner.jpg                  # Ana sayfa banner'ı
    ├── products/                   # 20 ürün görseli
    ├── logo.png
    └── placeholder.png             # Görsel bulunamazsa gösterilen yedek
```

## Sayfa Geçişleri ve Route Argümanları

| Route | Argüman | Açıklama |
|---|---|---|
| `/` | – | Keşfet (ana sayfa ve ürün listesi) |
| `/detail` | `Product` | Tıklanan ürün nesnesi detay sayfasına taşınır |
| `/cart` | – | Sepet sayfası |

```dart
// Ürün kartına tıklanınca:
Navigator.pushNamed(context, AppRoutes.detail, arguments: product);

// routes.dart içinde argüman okunur:
final product = settings.arguments as Product;
```

## Veri Kaynağı

Ürün verileri, eğitimde verilen `https://wantapi.com/products.php` adresinin yanıtından alınıp `assets/data/products.json` dosyasına kaydedilmiştir. Uygulama bu dosyayı `rootBundle` ile okuyarak API isteğini **simüle eder** ve her ürünü `Product.fromJson` ile modele dönüştürür.

Banner (`https://wantapi.com/assets/banner.png`) ve ürün görselleri aynı kaynaktan alınıp `assets/images/` altına eklenmiştir. Banner üzerindeki yazı, mağaza adı (MEREN STORE) ve iletişim adresiyle değiştirilmiştir. Görseller `Image.asset` ile gösterildiği için uygulama internet bağlantısı olmadan da çalışır.


## Çalıştırma Adımları

1. Flutter SDK'nın kurulu olduğunu doğrulayın:
   ```bash
   flutter doctor
   ```
2. Projeyi klonlayın:
   ```bash
   git clone <repository-url>
   cd mini_katalog
   ```
3. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
4. Android Emulator'ü başlatın (veya fiziksel Android cihaz bağlayın) ve uygulamayı çalıştırın:
   ```bash
   flutter run
   ```
   Emülatör yoksa Chrome'da da çalıştırabilirsiniz; uygulama telefon çerçevesi içinde açılır:
   ```bash
   flutter run -d chrome
   ```

Testleri çalıştırmak için:

```bash
flutter test
```

> **Windows notu:** Proje klasörünün yolunda Türkçe karakter (ü, ı, ş…) olursa Flutter'ın derleme aracı Android/Windows derlemesinde hata verebilir. Projeyi `C:\Projeler\mini_katalog` gibi yalnızca İngilizce karakter içeren bir klasöre klonlamanız önerilir. Bu durumda bile `flutter run -d chrome` ile web üzerinde çalıştırılabilir.
