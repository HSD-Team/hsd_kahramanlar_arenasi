// Kahramanlar Arenası. Çalıştırmak için: dart run

import 'package:kahramanlar_arenasi/arena.dart';
import 'package:kahramanlar_arenasi/battle_result.dart';
import 'package:kahramanlar_arenasi/healer.dart';
import 'package:kahramanlar_arenasi/mage.dart';
import 'package:kahramanlar_arenasi/warrior.dart';

void main() {
  // A6 ⭐: Okçunuzu yazınca takımlardan birine ekleyin, ör. Archer('Robin').
  final arena = Arena(
    homeName: 'Kuzey',
    home: [Warrior('Aslan'), Mage('Merlin')],
    awayName: 'Güney',
    away: [Warrior('Kaya'), Healer('Şifa')],
  );

  final result = arena.fight();
  print('');
  print(describeResult(result));
}
