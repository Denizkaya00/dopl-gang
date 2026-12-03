# Dopl

2–4 kişilik bir parti dövüş oyunu (Mac). İndirmek için: **[Releases](../../releases/latest)** sayfasından `Dopl-1.2.1.dmg` dosyasını al.

## Kurulum

1. `.dmg` dosyasını aç, **Dopl**'u Uygulamalar klasörüne sürükle.
2. İlk açılışta macOS "geliştiricisi doğrulanamadı" diye engeller. Bir kere şunu yap:
   - Uygulamayı açmayı dene, uyarıyı kapat.
   - **Sistem Ayarları → Gizlilik ve Güvenlik**'te en altta **Yine de Aç**'a bas.
   - Olmazsa Terminal'de: `xattr -dr com.apple.quarantine "/Applications/Dopl.app"`
3. Başka bir şey kurmak gerekmez.

Yalnızca Apple silicon (M1 ve sonrası) Mac'lerde çalışır.

## Birlikte oynama (aynı Wi-Fi)

1. Bir kişi oyunu açar ve **H**'ye basar: oda açılır.
2. Diğerleri oyunu açıp **J**'ye basar: odayı kendisi bulur.
3. macOS yerel ağ ya da gelen bağlantı izni sorarsa **İzin Ver**'e basın.
4. Herkes yeteneklerini, rengini ve adını seçer; oda sahibi Space'e basınca tur başlar.

Herkes aynı sürümü kullanmalı. Boş yerleri botlar doldurur.

## Güncelleme

1.1.0'dan itibaren oyun açılırken yeni sürüm var mı diye bakar. Varsa sol üstte **"Update … available · press U"** yazar: **U**'ya bas, indirsin; bitince bir daha **U**'ya bas, oyun kendini günceller ve yeniden açılır.

1.1.0'dan güncelleyenlerde uygulama Uygulamalar klasöründe eski adıyla (Dopl Gang) kalır; sorun değil, istersen adını Dopl yap.

1.0.0 kullanıyorsan bu özellik sende yok: yeni sürümü bir kez buradan indirip Uygulamalar'daki eskisinin üstüne sürükle.

## Tuşlar

WASD hareket · Space zıpla · Q / E / F yetenekler · fare ya da ok tuşları nişan · Tab yetenek değiştir · Esc yetenek / renk / isim ekranı · `-` `=` ses · M müzik · K ses efektleri · U güncelle · Cmd+Q çıkış
