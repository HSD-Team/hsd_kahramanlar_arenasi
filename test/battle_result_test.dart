// A4 testi. Görevi bitirince skip: satırını silin.

import 'package:kahramanlar_arenasi/arena.dart';
import 'package:kahramanlar_arenasi/battle_result.dart';
import 'package:kahramanlar_arenasi/warrior.dart';
import 'package:test/test.dart';

void main() {
  test(
    'tur sınırı dolunca iki takım da ayaktaysa sonuç berabere olur',
    skip: 'A4 görevi',
    () {
      final arena = Arena(
        homeName: 'Kuzey',
        home: [Warrior('Aslan')],
        awayName: 'Güney',
        away: [Warrior('Kaya')],
        maxRounds: 1,
        printer: (_) {}, // test sırasında ekrana yazdırma
      );

      final result = arena.fight();
      expect(result, isNot(isA<Victory>()));
      expect(result.rounds, 1);
      expect(describeResult(result), contains('Berabere'));
    },
  );
}
