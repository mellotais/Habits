import 'dart:async';
import 'package:ob/database/objectbox_database.dart';
import 'package:ob/model/habito.dart';

class HabitoController {
  final Map<int, Timer> _timers = {};
  final Map<int, int> _minutosTemp = {};

  /// Salva um hábito no banco
  void salvarHabito(Habito habito) {
    ObjectBoxDatabase.habitoBox.put(habito);
  }

  List<Habito> getHabitos() => ObjectBoxDatabase.habitoBox.getAll();

  void deletarHabito(Habito habito) {
    _minutosTemp.remove(habito.id);
    _pararTimer(habito);
    ObjectBoxDatabase.habitoBox.remove(habito.id!);
  }

  /// Inicia a contagem contínua de um hábito
  void iniciarContagem(Habito habito, void Function() atualizarUI) {
    if (_timers[habito.id] != null) return; // já contando

    _minutosTemp[habito.id!] = habito.minutosSemAcidente;

    _timers[habito.id!] = Timer.periodic(const Duration(minutes: 1), (_) {
      int minutos = (_minutosTemp[habito.id!] ?? 0) + 1;

      // se passar de 24h, transforma em dias
      if (minutos >= 1440) {
        final dias = minutos ~/ 1440;
        habito.streakDias += dias;
        if (habito.streakDias > habito.recordeDias) {
          habito.recordeDias = habito.streakDias;
        }
        minutos = minutos % 1440;
      }

      _minutosTemp[habito.id!] = minutos;
      atualizarUI();
    });
  }

  void resetHabito(Habito habito, {void Function()? atualizarUI}) {
    final minutos = _minutosTemp[habito.id!] ?? habito.minutosSemAcidente;

    if (habito.streakDias > habito.recordeDias) {
      habito.recordeDias = habito.streakDias;
    }
    if (minutos > habito.recordeMinutos) {
      habito.recordeMinutos = minutos;
    }

    habito.minutosSemAcidente = 0;
    habito.streakDias = 0;
    habito.ultimoCheck = DateTime.now();
    ObjectBoxDatabase.habitoBox.put(habito);

    _minutosTemp[habito.id!] = 0;

    _timers[habito.id!]?.cancel();
    _timers.remove(habito.id);
    iniciarContagem(habito, atualizarUI ?? () {});
  }

  int getMinutos(Habito habito) =>
      _minutosTemp[habito.id!] ?? habito.minutosSemAcidente;

  void _pararTimer(Habito habito) {
    _timers[habito.id!]?.cancel();
    _timers.remove(habito.id);
  }

  void pararTodosTimers() {
    for (var timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
  }
}
