// Hazır sınıfların testleri. Bunlar baştan beri açıktır ve geçer.
// Çalıştırmak için: dart test

import 'package:kahramanlar_arenasi/warrior.dart';
import 'package:test/test.dart';

void main() {
  test('can 0\'ın altına inmez ve ölü karakter iyileşmez', () {
    final warrior = Warrior('Aslan');

    warrior.takeDamage(500);
    expect(warrior.health, 0);
    expect(warrior.isAlive, isFalse);

    warrior.receiveHealing(30);
    expect(warrior.health, 0);
  });

  test('iyileşme maxHealth\'i geçmez', () {
    final warrior = Warrior('Aslan');

    warrior.takeDamage(10);
    warrior.receiveHealing(50);
    expect(warrior.health, 120);
  });

  test('savaşçının her 3. saldırısı iki kat hasar verir', () {
    final attacker = Warrior('Aslan');
    final target = Warrior('Kaya');

    attacker.attack(target);
    attacker.attack(target);
    expect(target.health, 120 - 18 - 18);

    final line = attacker.attack(target);
    expect(target.health, 120 - 18 - 18 - 36);
    expect(line, contains('güçlü'));
  });

  test('toString adı, türü ve canı gösterir', () {
    expect(Warrior('Aslan').toString(), 'Aslan (Savaşçı) 120/120');
  });
}
