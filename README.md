# Kahramanlar Arenası

HSD Mobil · 3. hafta ekip projesi. Konsolda oynanan, sıra tabanlı bir savaş oyunu: savaşçı, büyücü ve şifacı karşı karşıya.

Bu proje **bilerek eksik**: oyun baştan sona oynanıyor ama karakterlerin özel yetenekleri görev olarak boş bırakıldı. Herkes bir görev alır ve kendi PR'ı ile ekler.

- Görevler: [GOREVLER.md](GOREVLER.md)
- Bu hafta öğrendiklerimiz: sınıf ve nesne, kalıtım (`extends`, `super`, `@override`), soyut sınıf, `mixin`, `sealed class` ve `switch`, gizli alan (`_`)

## Nasıl çalıştırılır?

Flutter kuruluysa Dart da kuruludur. Android Studio'da projeyi açın, alttaki **Terminal**'de:

```powershell
dart pub get
dart run
```

`dart pub get` test paketini indirir; bir kez çalıştırmanız yeter.

## Testler

```powershell
dart test
dart analyze
```

Görevlerin testleri hazırdır ama `skip:` ile kapalıdır. Görevi bitirince testteki `skip: '...'` satırını silersiniz; test geçiyorsa görev tamamdır.

## Şu anki çıktı

Görevler yapılmadan büyücü de şifacı da herkes gibi vuruyor, tur sonunda canlar düz yazıyla yazılıyor:

```text
--- Tur 1 ---
Aslan kılıcıyla Kaya karakterine 18 hasar verdi.
Merlin asasıyla vurdu: Kaya 12 hasar aldı.
Kaya kılıcıyla Aslan karakterine 18 hasar verdi.
Şifa asasıyla dürttü: Aslan 8 hasar aldı.
  Aslan (Savaşçı) 94/120
  Merlin (Büyücü) 80/80
  Kaya (Savaşçı) 90/120
  Şifa (Şifacı) 90/90
```

## Hedef: görevler bitince

```text
--- Tur 2 ---
Aslan kılıcıyla Kaya karakterine 18 hasar verdi.
Merlin Ateş Topu fırlattı! Kaya 24 hasar aldı.
Kaya kılıcıyla Aslan karakterine 18 hasar verdi.
Şifa, Kaya karakterini 20 can iyileştirdi.
  Aslan     ██████░░░░ 76/120
  Merlin    ██████████ 80/80
  Kaya      █████░░░░░ 56/120
  Şifa      ██████████ 90/90
```

## Sınıflar

```
Character (abstract)       lib/character.dart       hazır
├── Warrior                lib/warrior.dart         hazır örnek
├── Mage                   lib/mage.dart            Ateş Topu → A1
└── Healer with CanHeal    lib/healer.dart          karar → A2
                           lib/can_heal.dart        iyileştirme (mixin) → A3
BattleResult (sealed)      lib/battle_result.dart   Victory hazır, Draw → A4
Arena                      lib/arena.dart           savaş hazır, can çubuğu → A5
bin/kahramanlar_arenasi.dart                        oyunun başladığı yer
```

## Kurallar

- Her sınıf kendi dosyasında durur; dosyalar `import` ile birbirine bağlanır.
- Can (`_health`) dışarıdan değiştirilemez; yalnızca `takeDamage` ve `receiveHealing` ile değişir.
- Yeni karakterin `Character`'dan türer ve `attack` metodunu yazar. Farklı bir karar vermesi gerekiyorsa `takeTurn` metodunu `@override` eder.
- Kod İngilizce (sınıf, metot ve değişken adları), açıklamalar ve commit mesajları Türkçe.
