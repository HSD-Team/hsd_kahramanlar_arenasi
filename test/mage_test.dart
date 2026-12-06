// A1 testi. Görevi bitirince skip: ile başlayan satırı silin; test geçiyorsa görev tamam.

import 'package:kahramanlar_arenasi/mage.dart';
import 'package:kahramanlar_arenasi/warrior.dart';
import 'package:test/test.dart';

void main() {
  test(
    'Ateş Topu 10 mana harcar; mana bitince büyücü asasıyla vurup mana toplar',
    skip: 'A1 görevi',
    () {
      final mage = Mage('Merlin');
      final target = Warrior('Kaya');

      final first = mage.attack(target);
      expect(first, contains('Ateş Topu'));
      expect(target.health, 120 - 24);
      expect(mage.mana, 20);

      mage.attack(target);
      mage.attack(target);
      expect(mage.mana, 0);
      expect(target.health, 120 - 24 * 3);

      mage.attack(target);
      expect(target.health, 120 - 24 * 3 - 12);
      expect(mage.mana, 5);
    },
  );
}
