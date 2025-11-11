import 'package:objectbox/objectbox.dart';

@Entity()
class Habito {
  @Id()
  int? id;

  String nome;

  @Property(type: PropertyType.date)
  DateTime iniciarData;

  @Property(type: PropertyType.date)
  DateTime ultimoCheck;

  int streakDias;

  int recordeDias;

  /// Tempo acumulado atual em minutos (< 1440)
  int minutosSemAcidente;

  /// Maior tempo registrado em minutos (< 1440)
  int recordeMinutos;

  Habito({
    required this.nome,
    DateTime? iniciarData,
    DateTime? ultimoCheck,
    this.streakDias = 0,
    this.recordeDias = 0,
    this.minutosSemAcidente = 0,
    this.recordeMinutos = 0,
  })  : iniciarData = iniciarData ?? DateTime.now(),
        ultimoCheck = ultimoCheck ?? DateTime.now();

  /// Retorna horas e minutos para exibição
  Map<String, int> tempoAtual() {
    final horas = minutosSemAcidente ~/ 60;
    final minutos = minutosSemAcidente % 60;
    return {'horas': horas, 'minutos': minutos};
  }

  void atualizarCheck() {
    ultimoCheck = DateTime.now();
  }
}
