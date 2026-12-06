import 'character.dart';

/// Savaşçı: sağlam ve güçlü. Her 3. saldırısı iki kat hasar verir.
///
/// Hazır bir örnek: Mage ve Healer'ı yazarken bu sınıfa bakın.
class Warrior extends Character {
  Warrior(String name) : super(name: name, maxHealth: 120, attackPower: 18);

  int _attackCount = 0;

  @override
  String get role => 'Savaşçı';

  @override
  String attack(Character target) {
    _attackCount++;
    final isPowerHit = _attackCount % 3 == 0;
    final damage = isPowerHit ? attackPower * 2 : attackPower;
    target.takeDamage(damage);
    final how = isPowerHit ? 'güçlü bir vuruşla' : 'kılıcıyla';
    return '$name $how ${target.name} karakterine $damage hasar verdi.';
  }
}
