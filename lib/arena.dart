import 'battle_result.dart';
import 'character.dart';

/// İki takımı sırayla dövüştüren arena.
///
/// Her turda önce ev sahibi takımın, sonra rakip takımın yaşayan karakterleri
/// sırayla hamle yapar. Bir takımın bütün karakterleri düşünce savaş biter.
class Arena {
  Arena({
    required this.homeName,
    required this.home,
    required this.awayName,
    required this.away,
    this.maxRounds = 30,
    this.printer = print,
  });

  final String homeName;
  final List<Character> home;
  final String awayName;
  final List<Character> away;

  /// Bu kadar turda kimse kazanamazsa savaş biter.
  final int maxRounds;

  /// Savaş günlüğünü yazan fonksiyon. Testlerde ekran kalabalık olmasın diye değiştirilir.
  final void Function(String line) printer;

  /// Savaşı baştan sona oynatır ve sonucu döndürür.
  BattleResult fight() {
    printer('=== Kahramanlar Arenası ===');
    printer('$homeName: ${home.join(', ')}');
    printer('$awayName: ${away.join(', ')}');

    for (var round = 1; round <= maxRounds; round++) {
      printer('');
      printer('--- Tur $round ---');
      _playTeam(home, away);
      if (!_hasSurvivor(away)) return Victory(winner: homeName, rounds: round);
      _playTeam(away, home);
      if (!_hasSurvivor(home)) return Victory(winner: awayName, rounds: round);
      _printStatus();
    }

    // TODO(A4): Şimdilik tur sınırı dolunca toplam canı fazla olan takım kazanmış sayılıyor.
    // Draw sınıfını yazınca bu iki satırın yerine şunu yazın: return Draw(maxRounds);
    // Sonra artık kullanılmayan _totalHealth metodunu da silin (dart analyze uyarır).
    final homeAhead = _totalHealth(home) >= _totalHealth(away);
    return Victory(winner: homeAhead ? homeName : awayName, rounds: maxRounds);
  }

  /// Bir karakterin can çubuğu, ör. "Aslan     █████░░░░░ 60/120".
  String statusLine(Character character) {
    // TODO(A5) · Kolay: Can çubuğu
    // Ne yapacaksınız: Şu an tur sonunda karakterler düz yazı olarak yazdırılıyor.
    // Her karakter için 10 karelik bir can çubuğu yazdırın.
    // Adımlar:
    //   1) Dolu kare sayısı: (character.health * 10 / character.maxHealth).round()
    //   2) Çubuk: '█' * dolu + '░' * (10 - dolu)    (Dart'ta metin * sayı, metni tekrarlar)
    //   3) Ad 10 karakterlik alana yazılsın: character.name.padRight(10)
    //   4) Ad, çubuk ve can bilgisini birleştirip döndürün: 'Aslan     █████░░░░░ 60/120'
    //      (addan sonra boşluk yok; padRight boşlukları zaten ekliyor, çubuktan sonra bir boşluk var)
    // Bitti mi?: test/arena_test.dart → A5 testi skip'siz geçer.
    return character.toString();
  }

  void _playTeam(List<Character> team, List<Character> enemies) {
    for (final character in team) {
      if (!character.isAlive) continue;
      if (!_hasSurvivor(enemies)) return;
      printer(character.takeTurn(team, enemies));
    }
  }

  void _printStatus() {
    for (final character in [...home, ...away]) {
      printer('  ${statusLine(character)}');
    }
  }

  bool _hasSurvivor(List<Character> team) {
    for (final character in team) {
      if (character.isAlive) return true;
    }
    return false;
  }

  int _totalHealth(List<Character> team) {
    var total = 0;
    for (final character in team) {
      total += character.health;
    }
    return total;
  }
}
