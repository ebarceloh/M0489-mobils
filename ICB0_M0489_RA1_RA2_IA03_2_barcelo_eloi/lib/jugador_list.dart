import 'package:flutter/material.dart';
import 'jugador_card.dart';
import 'jugador_model.dart';

class JugadorList extends StatelessWidget {
  final List<Jugador> jugadors;
  const JugadorList(this.jugadors, {super.key});

  @override
  Widget build(BuildContext context) {
    return _buildList(context);
  }

  ListView _buildList(context) {
    return ListView.builder(
      itemCount: jugadors.length,
      // ignore: avoid_types_as_parameter_names
      itemBuilder: (context, int) {
        return JugadorCard(jugadors[int]);
      },
    );
  }
}
