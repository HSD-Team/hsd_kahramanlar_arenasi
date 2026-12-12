import 'character.dart';

/// İyileştirme yeteneği. Sınıf tanımında "with CanHeal" yazan her karakter iyileştirebilir.
///
/// mixin, bir yeteneği birçok sınıfa kalıtım kullanmadan eklemenin yoludur:
/// ileride yazılacak bir Paladin sınıfı da "with CanHeal" diyerek iyileştirebilir.
/// "on Character" yalnızca Character'dan türeyen sınıfların bu yeteneği alabileceğini söyler.
mixin CanHeal on Character {
  /// Bir iyileştirmede verilen can.
  int get healPower;

  /// Müttefikini iyileştirir ve olanı anlatan bir cümle döndürür.
  String heal(Character ally) {
    if (!ally.isAlive) {
      return '${ally.name} artık iyileştirilemez.';
    }

    ally.receiveHealing(healPower);
    return '$name, ${ally.name} karakterini $healPower can iyileştirdi';
  }

    // TODO(A3) · Kolay: İyileştirme
    // Ne yapacaksınız: Müttefikin canını healPower kadar artırın.
    // Adımlar:
    //   1) Müttefik ölmüşse (ally.isAlive false) iyileşmez; şunu döndürün:
    //      '${ally.name} artık iyileştirilemez.'
    //   2) Değilse ally.receiveHealing(healPower) çağırın (can, maxHealth'i zaten geçmez).
    //   3) Şunu döndürün: '$name, ${ally.name} karakterini $healPower can iyileştirdi.'
    // Bitti mi?: test/healer_test.dart → A3 testi skip'siz geçer.
    //return '$name iyileştirmeyi henüz bilmiyor (A3 görevi).'
  }

