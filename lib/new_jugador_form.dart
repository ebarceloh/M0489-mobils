import 'package:flutter/material.dart';
import 'jugador_model.dart';

class AddJugadorFormPage extends StatefulWidget {
  const AddJugadorFormPage({super.key});

  @override
  _AddJugadorFormPageState createState() => _AddJugadorFormPageState();
}

class _AddJugadorFormPageState extends State<AddJugadorFormPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController posicioController = TextEditingController();
  TextEditingController dorsalController = TextEditingController();

  void submitPup(BuildContext context) {
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        backgroundColor: Colors.redAccent,
        content: Text('Has oblidat posar el nom del jugador'),
      ));
    } else {
      var newJugador = Jugador(
        nameController.text,
        posicioController.text.isEmpty
            ? 'Sense posició'
            : posicioController.text,
        int.tryParse(dorsalController.text) ?? 0,
        'assets/images/jugador_nou.png',
      );
      Navigator.of(context).pop(newJugador);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add a new jugador'),
        backgroundColor: const Color(0xFFA50044),
      ),
      body: Container(
        color: const Color(0xFFABCAED),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 32.0),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: TextField(
                controller: nameController,
                style: const TextStyle(decoration: TextDecoration.none),
                onChanged: (v) => nameController.text = v,
                decoration: const InputDecoration(
                  labelText: 'Nom del jugador',
                  labelStyle: TextStyle(color: Colors.black),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: TextField(
                controller: posicioController,
                style: const TextStyle(decoration: TextDecoration.none),
                onChanged: (v) => posicioController.text = v,
                decoration: const InputDecoration(
                  labelText: 'Posició',
                  labelStyle: TextStyle(color: Colors.black),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: TextField(
                controller: dorsalController,
                keyboardType: TextInputType.number,
                style: const TextStyle(decoration: TextDecoration.none),
                onChanged: (v) => dorsalController.text = v,
                decoration: const InputDecoration(
                  labelText: 'Dorsal',
                  labelStyle: TextStyle(color: Colors.black),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Builder(
                builder: (context) {
                  return ElevatedButton(
                    onPressed: () => submitPup(context),
                    child: const Text('Submit Jugador'),
                  );
                },
              ),
            )
          ]),
        ),
      ),
    );
  }
}
