<div align="center">

<img src="docs/banner.svg" alt="Bütçe Takibi" width="100%"/>

<br/>

<a href="https://github.com/dragony1905/butce-takibi/releases/latest/download/ButceTakibi.apk">
  <img src="docs/download.svg" alt="APK'yı indir" width="420"/>
</a>

<br/><br/>

![Android](https://img.shields.io/badge/Android-8.0%2B-10B981?style=for-the-badge&logo=android&logoColor=white)
![Kotlin](https://img.shields.io/badge/Kotlin-1.9-14B8A6?style=for-the-badge&logo=kotlin&logoColor=white)
![İzin](https://img.shields.io/badge/izin-sadece%20bildirim-0EA5E9?style=for-the-badge)
![Reklam](https://img.shields.io/badge/reklam-yok-22C55E?style=for-the-badge)

**Harcamanı gör, bütçeni koru, ay sonunu rahat getir.**
Gelirini ve giderini saniyeler içinde ekle, paranın nereye gittiğini zarif grafiklerle gör,
bütçene yaklaşınca haber al. Her şey telefonunda kalır.

</div>

---

<img src="docs/features.svg" alt="Özellikler" width="100%"/>

## ✨ Özellikler

| | |
|---|---|
| 💸 **Gelir ve gider** | Büyük tutar alanı, emojili kategori ızgarası, tarih ve not. 17 gider, 6 gelir kategorisi. |
| 🎯 **Aylık bütçe** | Toplam harcama limiti; kalan tutar ve kalan günlere göre **günlük harcama hakkın**. |
| 🧩 **Kategori limitleri** | Market, yemek, eğlence… her biri için ayrı limit ve ince ilerleme çubuğu. |
| 🔔 **Uyarılar** | Limitin %80'ine (ayarlanabilir) gelince ve aşınca bir kez bildirim. |
| 🔁 **Her ay tekrarla** | Maaş, kira, abonelik gibi kayıtlar her ay kendiliğinden eklenir. |
| 📅 **Maaş gününe göre dönem** | Dönem ayın 1'i yerine maaş gününde başlayabilir (ör. 15 Ara – 14 Oca). |
| 📊 **Grafikler** | Kategori pastası, son 6 dönem çubukları, günlük ortalama, önceki döneme göre değişim. |
| 🔍 **Hareketler** | Günlere göre gruplu liste, arama, Gider/Gelir filtresi, kaydırıp sil + geri al. |
| 💾 **Yedek** | JSON yedek al / geri yükle, Excel için **CSV** dışa aktar. |
| 🎨 **Tema** | Sistem, açık, koyu, **düz siyah**, **düz beyaz** + 6 renk. Liquid Glass arayüz, Inter yazı tipi. |
| 🌍 **Dil** | Türkçe ve English, ayarlardan değiştirilebilir. ₺ / $ / € / £. |

## 🔒 Gizlilik

- Bütün veriler **telefonunda**, uygulamanın kendi alanında durur.
- **İnternet izni yok**, hesap yok, reklam yok, takip yok.
- **Banka bağlantısı yok**: hiçbir bankaya, karta ya da hesaba bağlanmaz.
- Tek izin: bütçe uyarıları için **bildirim** (istersen kapatabilirsin).

## 📲 Kurulum

1. Yukarıdaki **APK'yı indir** butonuna dokun.
2. İndirilen `ButceTakibi.apk` dosyasını aç.
3. Telefon sorarsa tarayıcıya / dosya yöneticisine **bilinmeyen uygulamaları yükleme** izni ver.
4. **Yükle**'ye dokun. Güncellemeler aynı imzayla gelir, eski sürümü silmeden üzerine kurabilirsin.

## 🛠️ Derleme

Her `main` push'unda GitHub Actions APK'yı derler ve **Releases** bölümüne `son-surum` etiketiyle yükler.
İndirme linki her zaman en son sürümü verir:

```
https://github.com/dragony1905/butce-takibi/releases/latest/download/ButceTakibi.apk
```

Yerelde derlemek için Android SDK ve JDK 17 ile:

```
gradle assembleDebug
```

**Teknik:** Kotlin · Android Views + Material 3 · minSdk 26 · targetSdk 34 · veriler SharedPreferences içinde JSON.

## 📄 Lisans notu

Arayüzde kullanılan [Inter](https://rsms.me/inter/) yazı tipi SIL Open Font License 1.1 ile dağıtılır, bkz. [`docs/INTER-LICENSE.txt`](docs/INTER-LICENSE.txt).

---

## 🇬🇧 English

**Budget Tracker** is a calm, private budgeting app for Android. Add income and expenses in seconds, set a monthly
budget and per-category limits, get a heads-up at 80% and when you go over, see your daily allowance for the days left,
and explore elegant charts. Monthly items (salary, rent) are added automatically, and periods can start on your payday.

Everything stays on your phone: no internet permission, no account, no ads, no bank connection. The only permission is
notifications for budget alerts. Light, dark, pure black and pure white themes with 6 accent colors, Liquid Glass UI,
Turkish and English.

[**⬇️ Download the APK**](https://github.com/dragony1905/butce-takibi/releases/latest/download/ButceTakibi.apk)
