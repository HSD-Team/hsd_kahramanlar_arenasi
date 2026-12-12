import 'character.dart';

/// Büyücü: canı az ama büyüsü güçlü.
///
/// Mana ile çalışır: Ateş Topu 10 mana harcar ve iki kat hasar verir.
/// Manası yetmezse asasıyla normal vurur ve 5 mana toplar.
class Mage extends Character {
  Mage(String name) : super(name: name, maxHealth: 80, attackPower: 12);

  static const fireballCost = 10;
  int mana = 30;

  @override
  String get role => 'Büyücü';

  @override
  String attack(Character target) {

      if (mana >= fireballCost) {
        mana = mana - fireballCost;
        int damage = attackPower * 2;
        target.takeDamage(damage);
        return '$name Ateş Topu fırlattı! ${target.name} $damage hasar aldı.';
      } else {
        target.takeDamage(attackPower);
        mana = mana + 5;
        return '$name asasıyla vurdu: ${target.name} $attackPower hasar aldı. (mana: $mana)';
      }
    }


    // TODO(A1) · Kolay: Büyücünün Ateş Topu
    // Ne yapacaksınız: Şu an büyücü de herkes gibi normal vuruyor. Ateş Topu'nu ekleyin.
    // Adımlar:
    //   1) mana >= fireballCost ise: manayı fireballCost kadar azaltın, hedefe
    //      attackPower * 2 hasar verin (target.takeDamage) ve şunu döndürün:
    //      '$name Ateş Topu fırlattı! ${target.name} $damage hasar aldı.'
    //   2) Değilse: hedefe attackPower kadar hasar verin, manayı 5 artırın ve şunu döndürün:
    //      '$name asasıyla vurdu: ${target.name} $attackPower hasar aldı. (mana: $mana)'
    // Bitti mi?: test/mage_test.dart'taki test skip'siz geçer.
    //target.takeDamage(attackPower);
   // return '$name asasıyla vurdu: ${target.name} $attackPower hasar aldı.';
  }


