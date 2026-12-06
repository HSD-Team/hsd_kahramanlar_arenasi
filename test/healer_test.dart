// A2 ve A3 testleri. Görevi bitirince o testteki skip: satırını silin.

import 'package:kahramanlar_arenasi/character.dart';
import 'package:kahramanlar_arenasi/healer.dart';
import 'package:kahramanlar_arenasi/mage.dart';
import 'package:kahramanlar_arenasi/warrior.dart';
import 'package:test/test.dart';

/// A2 testinde kullanılan "casus" şifacı: kimi iyileştirmeye çalıştığını not eder.
/// Böylece A2 testi, A3 (heal) bitmemiş olsa da çalışır.
class SpyHealer extends Healer {
  SpyHealer() : super('Casus');

  Character? healed;

  @override
  String heal(Character ally) {
    healed = ally;
    return 'iyileştirdi';
  }
}

void main() {
  test(
    'A2: şifacı canı yarıdan az olan en yaralı müttefiki iyileştirir, yoksa saldırır',
    skip: 'A2 görevi',
    () {
      final healer = SpyHealer();
      final warrior = Warrior('Aslan')..takeDamage(80); // 40/120
      final mage = Mage('Merlin')..takeDamage(50); // 30/80
      final enemy = Warrior('Kaya');

      healer.takeTurn([healer, warrior, mage], [enemy]);
      expect(healer.healed, same(mage)); // en az canı olan
      expect(enemy.health, 120); // saldırı yapılmadı

      final calm = SpyHealer();
      calm.takeTurn([calm, Warrior('Dağ')], [enemy]);
      expect(calm.healed, isNull);
      expect(enemy.health, 120 - 8); // yaralı yoksa saldırır
    },
  );

  test(
    'A3: iyileştirme 20 can verir, maxHealth\'i geçmez, ölüyü diriltmez',
    skip: 'A3 görevi',
    () {
      final healer = Healer('Şifa');
      final ally = Warrior('Aslan')..takeDamage(50); // 70/120

      final line = healer.heal(ally);
      expect(ally.health, 90);
      expect(line, contains('20 can'));

      final almostFull = Warrior('Dağ')..takeDamage(5); // 115/120
      healer.heal(almostFull);
      expect(almostFull.health, 120);

      final fallen = Warrior('Kaya')..takeDamage(500);
      expect(healer.heal(fallen), contains('iyileştirilemez'));
      expect(fallen.health, 0);
    },
  );
}
