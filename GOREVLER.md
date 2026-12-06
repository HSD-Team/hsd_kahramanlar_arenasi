# Görevler — Kahramanlar Arenası

Oyun çalışıyor ama karakterlerin özel yetenekleri bilerek boş bırakıldı. Her boş parça bir görev.
Herkes bir görev alır; aynı görevi iki kişi almasın.

## 3 adımda başla

1. Projeyi çalıştırın ([README → Nasıl çalıştırılır?](README.md#nasıl-çalıştırılır)) ve `dart test` ile testlerin geçtiğini görün.
2. Aşağıdaki tablodan bir görev seçin. Issues sekmesinde o görevin issue'su varsa kendinize atayın; yoksa başlığı görev kodu ve adı olan bir issue açın (ör. `A1: Büyücünün Ateş Topu`).
3. Kodda görevin etiketini arayın (Android Studio: `Ctrl+Shift+F` → `TODO(A1)`). Yorumdaki adımları izleyin.

Görevin testi hazırdır ama `skip:` ile kapalıdır. Görevi bitirince testteki `skip: '...'` satırını silin; test geçiyorsa görev tamamdır.

## Görev tablosu

| Kod | Zorluk | Görev | Dosya |
|---|---|---|---|
| A1 | Kolay | Büyücünün Ateş Topu (mana) | `lib/mage.dart` |
| A2 | Orta | Şifacının kararı: saldır mı, iyileştir mi? | `lib/healer.dart` |
| A3 | Kolay | İyileştirme yeteneği (`mixin`) | `lib/can_heal.dart` |
| A4 | Orta | Berabere sonucu (`sealed class` + `switch`) | `lib/battle_result.dart`, `lib/arena.dart` |
| A5 | Kolay | Can çubuğu | `lib/arena.dart` |
| A6 | ⭐ Ekstra | Yeni karakter: Okçu | yeni dosya `lib/archer.dart` |

## Görev kartları

### A1 · Büyücünün Ateş Topu
- **Ne?** Büyücü 30 mana ile başlar. Ateş Topu 10 mana harcar ve iki kat hasar verir. Manası yetmezse asasıyla normal vurur ve 5 mana toplar.
- **Nerede?** `lib/mage.dart` → `TODO(A1)`
- **Bitti mi?** `test/mage_test.dart` skip'siz geçer.
- **İpucu:** `if (mana >= fireballCost) { ... } else { ... }`. Hasarı `target.takeDamage(...)` ile verin.

### A2 · Şifacının kararı
- **Ne?** Sıra şifacıya gelince takımında canı yarıdan az düşmüş biri varsa en yaralı olanı iyileştirsin, yoksa saldırsın.
- **Nerede?** `lib/healer.dart` → `TODO(A2)`
- **Bitti mi?** `test/healer_test.dart` → A2 testi skip'siz geçer. A3 bitmemiş olsa da bu test çalışır.
- **İpucu:** Bu, `takeTurn` metodunu `@override` ile değiştirmek demek. Kimse yaralı değilse `super.takeTurn(allies, enemies)` ile eski davranışa dönün.

### A3 · İyileştirme (mixin)
- **Ne?** `heal` metodu müttefikin canını 20 artırsın. Can en fazla `maxHealth` olur; ölmüş karakter iyileşmez.
- **Nerede?** `lib/can_heal.dart` → `TODO(A3)`
- **Bitti mi?** `test/healer_test.dart` → A3 testi skip'siz geçer.
- **İpucu:** `ally.receiveHealing(healPower)` üst sınırı zaten kontrol ediyor. Siz yalnızca ölü müttefiki ayırın.

### A4 · Berabere
- **Ne?** 30 turda kimse kazanamazsa sonuç "berabere" olsun.
- **Nerede?** `lib/battle_result.dart` → `TODO(A4)`, sonra `lib/arena.dart` → `TODO(A4)`
- **Bitti mi?** `test/battle_result_test.dart` skip'siz geçer ve `dart analyze` uyarı vermez.
- **İpucu:** `Draw` sınıfını yazdığınız an `describeResult`'taki `switch` kırmızı olur: Dart, yeni durumu unuttuğunuzu söylüyor. `sealed class`'ın faydası tam bu.

### A5 · Can çubuğu
- **Ne?** Tur sonunda her karakter `Aslan     █████░░░░░ 60/120` biçiminde yazılsın.
- **Nerede?** `lib/arena.dart` → `TODO(A5)`
- **Bitti mi?** `test/arena_test.dart` → A5 testi skip'siz geçer.
- **İpucu:** Dart'ta `'█' * 5` beş kare yazar. Adı `padRight(10)` ile 10 karaktere tamamlayın.

### A6 ⭐ · Okçu
- **Ne?** Kendi karakterinizi tasarlayın: Okçu (`Archer`, can 85, saldırı 15). Hep **en az canı olan** rakibe nişan alsın.
- **Nerede?** Yeni dosya `lib/archer.dart`. Sonra `bin/kahramanlar_arenasi.dart`'ta bir takıma ekleyin.
- **Bitti mi?** Kendi yazdığınız `test/archer_test.dart` geçer (`mage_test.dart`'a bakarak yazın). Oyun çıktısında okçunun en zayıf rakibe vurduğu görülür.
- **İpucu:** `Warrior` sınıfını örnek alın. Hedef seçimi için `takeTurn` metodunu `@override` edin.

## Birlikte: son adım

Bütün görevler merge edildikten sonra oyunu birlikte oynayın. Herkes `bin/kahramanlar_arenasi.dart`'ta kendi takım dizilişini denesin: Hangi takım en çok kazanıyor? Kazanan dizilişi son PR'ın açıklamasına yazın.

## PR açarken

```powershell
git switch main
git pull
git switch -c feature/1-a1-ates-topu      # feature/<issue-no>-<kisa-ad>
```

Kodu yazıp testteki `skip:` satırını sildikten sonra:

```powershell
dart test
dart analyze
git add lib test
git commit -m "feat(A1): büyücünün ateş topu"
git push -u origin feature/1-a1-ates-topu
```

- PR başlığı görev kodu ve adı olsun: `A1: Büyücünün Ateş Topu`.
- Açıklamaya `Closes #<issue-no>` yazın; merge edilince issue kendiliğinden kapanır.
- Bir grup arkadaşınız onaylayınca **Squash and merge** ile birleştirin.
- PR'ınızda conflict çıkarsa: `git switch main`, `git pull`, `git switch -`, `git merge main`. Çözün, `dart test` çalıştırın, sonra commit ve push.
