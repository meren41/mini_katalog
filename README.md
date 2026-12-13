# Mini Katalog Uygulaması

Flutter günlük eğitimi kapsamında geliştirilen, ürünlerin listelendiği, detaylarının görüntülendiği ve basit bir sepet simülasyonu içeren mobil katalog uygulaması.

Uygulama; widget yapısı, sayfa geçişleri (Navigator / Named Routes), route argümanları, JSON'dan model oluşturma, `GridView` ile kart tabanlı tasarım ve basit state yönetimi konularını uygulamalı olarak gösterir. Eğitim kapsamı gereği **ekstra paket kullanılmamıştır**, yalnızca `material.dart` kullanılmıştır.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Listesi | Arama / Filtre | Ürün Detayı | Sepet |
|:---:|:---:|:---:|:---:|:---:|
| <img src="screenshots/01_home.png" width="180"> | <img src="screenshots/02_list.png" width="180"> | <img src="screenshots/03_search.png" width="180"> | <img src="screenshots/04_detail.png" width="180"> | <img src="screenshots/05_cart.png" width="180"> |

## Özellikler

- **Ana sayfa:** banner görseli, kategori kısayolları, öne çıkan ürünler
- **Ürün listesi:** `GridView.builder` ile ürün kartları, ürün adına göre arama, kategoriye göre filtreleme
- **Ürün detayı:** görsel, fiyat, teknik özellikler ve açıklama; sepete ekleme
- **Sepet (simülasyon):** adet arttırma/azaltma, toplam tutar, sepeti temizleme, sipariş tamamlama
- AppBar'da ürün sayısını gösteren sepet rozeti (tüm sayfalarda anlık güncellenir)
- Named routes ve route arguments ile sayfalar arası veri taşıma
- Material 3 ile basit, tutarlı bir tema

## Kullanılan Teknolojiler

| | Sürüm |
|---|---|
| Flutter | 3.32.7 (stable) |
| Dart | 3.8.1 |
| Paketler | Yalnızca Flutter SDK (`material.dart`) |

## Proje Yapısı

```
lib/
├── main.dart                     # Uygulama girişi, MaterialApp
├── routes.dart                   # Named route tanımları ve argüman okuma
├── theme/
│   └── app_theme.dart            # Uygulama teması
├── models/
│   └── product.dart              # Ürün modeli (fromJson / toJson)
├── data/
│   ├── product_repository.dart   # JSON asset'ten veri okuma (API simülasyonu)
│   └── cart.dart                 # Sepet state'i (ChangeNotifier)
├── screens/
│   ├── home_screen.dart          # Ana sayfa
│   ├── product_list_screen.dart  # Ürün listesi + arama/filtre
│   ├── product_detail_screen.dart# Ürün detayı
│   └── cart_screen.dart          # Sepet
└── widgets/
    ├── product_card.dart         # GridView ürün kartı
    ├── product_image.dart        # Ağ görseli + asset yedek görsel
    └── cart_button.dart          # Rozetli sepet butonu
assets/
├── data/products.json            # Ürün verisi (JSON)
└── images/                       # Logo ve yedek görsel (Image.asset)
```

## Sayfa Geçişleri ve Route Argümanları

| Route | Argüman | Açıklama |
|---|---|---|
| `/` | – | Ana sayfa |
| `/products` | `String?` kategori | Ana sayfadaki kategoriye tıklanınca filtre seçili açılır |
| `/detail` | `Product` | Tıklanan ürün nesnesi detay sayfasına taşınır |
| `/cart` | – | Sepet sayfası |

```dart
Navigator.pushNamed(context, AppRoutes.detail, arguments: product);
```

## Veri Kaynağı

Ürün verileri, eğitimde verilen `https://wantapi.com/products.php` adresinin yanıtından alınarak `assets/data/products.json` dosyasına kaydedilmiştir. Uygulama bu dosyayı `rootBundle` ile okuyarak API çağrısını **simüle eder**; JSON verisi `Product.fromJson` ile modele dönüştürülür. Ürün ve banner görselleri `Image.network` ile aynı kaynaktan yüklenir; görsel yüklenemezse `assets/images/placeholder.png` gösterilir.

> Bu adresler gerçek bir e-ticaret altyapısını temsil etmez; yalnızca eğitim ve demo amaçlıdır.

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
4. Android Emulator'ü başlatın veya fiziksel bir Android cihaz bağlayın, ardından:
   ```bash
   flutter run
   ```

Testleri çalıştırmak için:

```bash
flutter test
```

> **Windows notu:** Proje klasörünün yolunda Türkçe karakter (ü, ı, ş…) veya boşluk olursa Flutter'ın shader derleyicisi derleme sırasında hata verebilir. Projeyi `C:\dev\mini_katalog` gibi yalnızca İngilizce karakter içeren bir klasöre klonlamanız önerilir.
