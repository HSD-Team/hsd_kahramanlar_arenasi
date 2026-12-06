import 'can_heal.dart';
import 'character.dart';

/// Şifacı: zayıf vurur ama takımını ayakta tutar.
class Healer extends Character with CanHeal {
  Healer(String name) : super(name: name, maxHealth: 90, attackPower: 8);

  @override
  String get role => 'Şifacı';

  @override
  int get healPower => 20;

  @override
  String attack(Character target) {
    target.takeDamage(attackPower);
    return '$name asasıyla dürttü: ${target.name} $attackPower hasar aldı.';
  }

  // TODO(A2) · Orta: Şifacının kararı
  // Ne yapacaksınız: Şu an şifacı, Character'daki varsayılan takeTurn ile hep saldırıyor.
  // Buraya takeTurn metodunu @override ile yeniden yazın: yaralı bir müttefik varsa iyileştirsin.
  // Adımlar:
  //   1) @override
  //      String takeTurn(List<Character> allies, List<Character> enemies) { ... }
  //   2) allies listesinde hâlâ yaşayan ve canı maxHealth'in yarısından az olanları bulun.
  //      Yarıdan az: ally.health * 2 < ally.maxHealth  (bölme yapmadan karşılaştırma)
  //   3) Böyle biri varsa en az canı olanı seçin ve return heal(o_karakter);
  //   4) Yoksa eski davranışa dönün: return super.takeTurn(allies, enemies);
  // Not: Şifacı kendini de iyileştirebilir; allies listesinde kendisi de var.
  // Bitti mi?: test/healer_test.dart → A2 testi skip'siz geçer.
}
