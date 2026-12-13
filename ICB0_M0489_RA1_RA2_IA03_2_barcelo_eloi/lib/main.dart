import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'jugador_model.dart';
import 'jugador_list.dart';
import 'new_jugador_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Els 11 del Barça',
      theme: ThemeData(brightness: Brightness.dark),
      home: const MyHomePage(
        title: 'Els 11 del Barça',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Jugador> initialJugadors = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    readJson();
  }

  Future<void> readJson() async {
    final String response =
        await rootBundle.loadString('assets/jugadors.json');
    final data = json.decode(response);
    List<Jugador> loaded = [];
    for (var item in data["jugadors"]) {
      loaded.add(Jugador.fromJson(item));
    }
    if (!mounted) {
      return;
    }
    setState(() {
      initialJugadors = loaded;
      _loading = false;
    });
  }

  Future _showNewJugadorForm() async {
    Jugador? newJugador = await Navigator.of(context)
        .push(MaterialPageRoute(builder: (BuildContext context) {
      return const AddJugadorFormPage();
    }));

    if (newJugador == null) {
      return;
    }
    setState(() {
      initialJugadors.add(newJugador);
    });
  }

  @override
  Widget build(BuildContext context) {
    var key = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: key,
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFFA50044),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showNewJugadorForm,
          ),
        ],
      ),
      body: Container(
        color: const Color.fromARGB(255, 88, 111, 137),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: JugadorList(initialJugadors),
              ),
      ),
    );
  }
}
