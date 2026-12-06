// Arena testleri. İlk test baştan beri açıktır; A5 testi skip ile kapalıdır.

import 'package:kahramanlar_arenasi/arena.dart';
import 'package:kahramanlar_arenasi/battle_result.dart';
import 'package:kahramanlar_arenasi/healer.dart';
import 'package:kahramanlar_arenasi/warrior.dart';
import 'package:test/test.dart';

void main() {
  test('güçlü takım kazanır ve savaş günlüğü yazılır', () {
    final lines = <String>[];
    final arena = Arena(
      homeName: 'Kuzey',
      home: [Warrior('Aslan'), Warrior('Kurt')],
      awayName: 'Güney',
      away: [Healer('Şifa')],
      printer: lines.add,
    );

    final result = arena.fight();
    expect(result, isA<Victory>());
    expect((result as Victory).winner, 'Kuzey');
    expect(lines.first, '=== Kahramanlar Arenası ===');
    expect(lines, contains('--- Tur 1 ---'));
  });

  test(
    'A5: can çubuğu 10 karedir',
    skip: 'A5 görevi',
    () {
      final arena = Arena(homeName: 'A', home: [], awayName: 'B', away: []);
      final warrior = Warrior('Aslan')..takeDamage(60); // 60/120

      expect(arena.statusLine(warrior), 'Aslan     █████░░░░░ 60/120');
      expect(arena.statusLine(Warrior('Kaya')), 'Kaya      ██████████ 120/120');
    },
  );
}
