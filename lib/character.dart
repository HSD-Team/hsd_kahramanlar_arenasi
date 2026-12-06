/// Arenadaki bütün karakterlerin ortak kalıbı. Hazır; değiştirmenize gerek yok.
///
/// Soyut (abstract) bir sınıftır: kendisinden nesne oluşturulamaz, yalnızca
/// ondan türeyen sınıflardan (Warrior, Mage, Healer…) nesne oluşturulur.
abstract class Character {
  Character({
    required this.name,
    required this.maxHealth,
    required this.attackPower,
  }) : _health = maxHealth;

  final String name;
  final int maxHealth;
  final int attackPower;

  // Adı _ ile başladığı için bu dosyanın dışından doğrudan değiştirilemez.
  // Can yalnızca takeDamage ve receiveHealing metotlarıyla değişir.
  int _health;

  int get health => _health;
  bool get isAlive => _health > 0;

  /// Karakterin türü, ör. "Savaşçı". Her alt sınıf kendisi yazar.
  String get role;

  /// Hasar alır; can 0'ın altına inmez.
  void takeDamage(int amount) {
    _health = (_health - amount).clamp(0, maxHealth);
  }

  /// İyileşir; can maxHealth'i geçmez. Ölmüş karakter iyileşmez.
  void receiveHealing(int amount) {
    if (!isAlive) return;
    _health = (_health + amount).clamp(0, maxHealth);
  }

  /// Hedefe saldırır ve olanı anlatan bir cümle döndürür.
  /// Her alt sınıf kendi saldırısını yazmak zorundadır.
  String attack(Character target);

  /// Sıra bu karaktere gelince Arena bunu çağırır.
  ///
  /// Varsayılan davranış: hayattaki ilk rakibe saldırmak. Şifacı gibi farklı
  /// davranan karakterler bu metodu @override ile değiştirir.
  String takeTurn(List<Character> allies, List<Character> enemies) {
    for (final enemy in enemies) {
      if (enemy.isAlive) return attack(enemy);
    }
    return '$name saldıracak kimseyi bulamadı.';
  }

  @override
  String toString() => '$name ($role) $health/$maxHealth';
}
