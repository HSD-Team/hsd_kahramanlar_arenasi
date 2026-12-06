/// Savaşın sonucu.
///
/// sealed: Sonuç yalnızca bu dosyada tanımlanan sınıflardan biri olabilir.
/// Böylece switch, hiçbir durumu unutmadığımızı kontrol eder.
sealed class BattleResult {
  const BattleResult(this.rounds);

  /// Savaşın kaç tur sürdüğü.
  final int rounds;
}

/// Bir takım kazandı.
class Victory extends BattleResult {
  const Victory({required this.winner, required int rounds}) : super(rounds);

  final String winner;
}

// TODO(A4) · Orta: Berabere
// Ne yapacaksınız: Tur sınırı dolduğunda iki takım da ayaktaysa sonuç "berabere" olsun.
// Adımlar:
//   1) Buraya BattleResult'tan türeyen bir Draw sınıfı yazın. Yalnızca tur sayısını tutar:
//      class Draw extends BattleResult {
//        const Draw(super.rounds);
//      }
//   2) Kaydedince Dart, aşağıdaki switch'te Draw'ı unuttuğunuzu hata olarak gösterir.
//      sealed sınıfın faydası bu: hiçbir durumu unutamazsınız. Switch'e şu satırı ekleyin:
//      Draw draw => 'Berabere! ${draw.rounds} tur sonunda iki takım da ayakta.',
//   3) lib/arena.dart'ta TODO(A4) yazan yerde Victory yerine Draw(maxRounds) döndürün
//      ve artık kullanılmayan _totalHealth metodunu silin.
// Bitti mi?: test/battle_result_test.dart'taki test skip'siz geçer.

/// Sonucu insan diliyle anlatır.
String describeResult(BattleResult result) => switch (result) {
      Victory victory =>
        '${victory.winner} kazandı! Savaş ${victory.rounds} tur sürdü.',
    };
