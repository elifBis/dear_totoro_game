# Dear Totoro

![Başlangıç ekranı](docs/menu.png)

## Proje Hakkında

Dear Totoro, Godot ile yapılmış 2B bir platform oyunudur. Bir kız Totoro'ya mektup yazar: "Canım Totoro, seni çok özlüyorum." Mektup rüzgârla ormanın üstünden uçar. Oyuncu ormanlardan, kadim bir kütüğün içindeki karanlık evrenden ve sakura ormanından geçerek kızın kapısına ulaşır.

My Neighbor Totoro filminden esinlenen, ticari olmayan bir öğrenci projesidir. Studio Ghibli ile bağlantısı yoktur.

## Oynanış

Amaç, her bölümün sonundaki kapıya ulaşmaktır.

Oyun döngüsü: keşfet, palamut topla, tuzakları geç, feneri yak, kapıya ulaş.

- Oyuncu 3 canla başlar, kalp toplayarak en fazla 5 cana çıkar.
- Su, diken, is topu ve inip kalkan taşlar 1 can götürür.
- Fener yakılırsa oyuncu o fenerden, yoksa bölümün başından devam eder.
- Canlar bitince bölüm baştan başlar.

| Bölüm | Öne çıkan özellik |
|---|---|
| Level 1 | Temel hareket, su ve dikenler |
| Level 2 | Zamanlama isteyen yüksek dikenler |
| Level 3 | Su üstünde platformlar ve dikenli alt geçit |
| Level 4 | Mühürlü yol, kadim kütük, 6 farklı ağaç arasında atlama, salıncak kütük, is topları |
| Karanlık Evren | Karanlıktan gelen is topları |
| Level 5 | Sakura ormanı, gidip gelen kayıklar, inip kalkan taşlar, asansör |

## Kontroller

| Tuş | Eylem |
|---|---|
| A / D | Yürü |
| Boşluk | Zıpla (basılı tutunca daha yüksek) |
| Enter | Menüde seç |
| Boşluk / fare tıklaması | Ara sahneyi geç |

## Özellikler

- 5 bölüm, 1 karanlık ara evren ve hikâyeyi anlatan 7 piksel animasyon
- Can, palamut ve fener (kayıt noktası) sistemleri
- Animasyonlu dikenler, mermi atan tuzaklar, kayıklar ve asansör
- Kütükten dönünce aydınlanan 4. bölüm
- Kenarları otomatik birleşen zemin setleri, 6 renkte ve farklı kalınlıkta blok ağaçlar
- Kamerayla kayan (parallax) arka planlar
- Başlangıç ekranı ve finalden sonra menüye dönüş

## Ekran Görüntüleri

| | |
|---|---|
| ![Level 1](docs/level1.png) | ![Level 2](docs/level2.png) |
| ![Level 3](docs/level3.png) | ![Level 4](docs/level4.png) |
| ![Karanlık Evren](docs/karanlik_evren.png) | ![Level 5](docs/level5.png) |
| ![Ara sahne](docs/ara_sahne.png) | |

## Kurulum ve Çalıştırma

1. [Godot 4.7](https://godotengine.org/download) indirin.
2. Bu depoyu klonlayın veya ZIP olarak indirip açın.
3. Godot'da **Import** ile `project.godot` dosyasını seçin.
4. **F5** ile oyunu çalıştırın.

## Proje Yapısı

```
Assets/    görsel, ses, müzik, video, font ve zemin setleri
Scenes/    Levels (bölümler ve ara sahneler), Prefabs (nesneler), Managers
Scripts/   bütün GDScript dosyaları
docs/      README görselleri
```

- `player.gd`: hareket, zıplama ve hasar
- `GameManager.gd`: can, palamut ve oyun durumu
- `MovingPlatform.gd`: kayıklar, salıncak kütük ve asansör
- `cutscene.gd`: bütün ara sahneler
- `MovingHazard.gd`: is topu ve inip kalkan taş
- `Checkpoint.gd`: fenerler

## Teknolojiler

- Godot 4.7, GDScript

## Kaynaklar ve Krediler

| İçerik | Kaynak | Lisans |
|---|---|---|
| Başlangıç şablonu | [2D Platformer Starter Kit](https://github.com/AdilDevStuff/2D-Platformer-Starter-Kit) | `LICENSE` dosyasında |
| Arka planlar | Google Gemini ile üretildi | |
| Zemin setleri, ağaç blokları, kapı, fener, kalp, kayık, taş, ses efektleri, bölüm 4 ve 5 düzeni ve bazı script'ler | Claude yapay zekâ desteğiyle hazırlandı | |
| Jersey 15 fontu | Google Fonts | SIL OFL 1.1 |
| Totoro ve is topu karakterleri | My Neighbor Totoro, Studio Ghibli | Hak sahibine aittir |
| Müzik | "The Path of the Wind", Joe Hisaishi, cover sürüm: KAYNAK EKLE | Hak sahibine aittir |
| Ara sahne animasyonları ve sesleri | Claude yapay zekâ desteğiyle, bu oyun için kodla çizildi | |
| Kütük, diken, palamut görselleri ve diğer fontlar | KAYNAK EKLE | |
