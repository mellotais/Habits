import 'package:flutter/material.dart';
import 'package:ob/model/habito.dart';
import 'habito_controller.dart';

class HabitosPage extends StatefulWidget {
  const HabitosPage({super.key});

  @override
  State<HabitosPage> createState() => _HabitosPageState();
}

class _HabitosPageState extends State<HabitosPage> {
  final HabitoController habitoController = HabitoController();
  final TextEditingController controllerTextField = TextEditingController();

  @override
  void initState() {
    super.initState();
    // iniciar contagem de todos os hábitos existentes
    for (var habito in habitoController.getHabitos()) {
      habitoController.iniciarContagem(habito, () => setState(() {}));
    }
  }

  @override
  void dispose() {
    habitoController.pararTodosTimers();
    controllerTextField.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final habitos = habitoController.getHabitos();

    return Scaffold(
      appBar: AppBar(title: const Text('Meus Hábitos')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            textField(),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: habitos.length,
                itemBuilder: (context, index) {
                  final habito = habitos[index];
                  return habitCard(habito);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget textField() {
    return TextField(
      controller: controllerTextField,
      decoration: InputDecoration(
        hintText: "Digite um novo hábito",
        suffixIcon: IconButton(
          icon: const Icon(Icons.add, color: Colors.black),
          onPressed: () {
            if (controllerTextField.text.isEmpty) return;

            final novoHabito = Habito(nome: controllerTextField.text);
            habitoController.salvarHabito(novoHabito);

            habitoController.iniciarContagem(novoHabito, () => setState(() {}));

            setState(() {
              controllerTextField.clear();
            });
          },
        ),
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget habitCard(Habito habito) {
    return Card(
      child: ListTile(
        title: Text(habito.nome, style: const TextStyle(fontSize: 20)),
        subtitle: Text(
          "Dias: ${habito.streakDias} | Recorde dias: ${habito.recordeDias}\n"
          "Tempo: ${_formatTempo(habitoController.getMinutos(habito))} | Recorde minutos: ${habito.recordeMinutos}",
          style: const TextStyle(color: Colors.grey),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.restart_alt, color: Colors.orange),
              onPressed: () {
                setState(() => habitoController.resetHabito(habito,
                    atualizarUI: () => setState(() {})));
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() => habitoController.deletarHabito(habito));
              },
            ),
          ],
        ),
      ),
    );
  }

  String _formatTempo(int minutos) {
    final horas = minutos ~/ 60;
    final mins = minutos % 60;
    return "${horas.toString().padLeft(2, '0')}:${mins.toString().padLeft(2, '0')}";
  }
}
