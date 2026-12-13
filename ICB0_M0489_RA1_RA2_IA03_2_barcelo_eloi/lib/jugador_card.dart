import 'package:flutter/material.dart';
import 'jugador_detail_page.dart';
import 'jugador_model.dart';

class JugadorCard extends StatelessWidget {
  final Jugador jugador;
  const JugadorCard(this.jugador, {super.key});

  void showJugadorDetailPage(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(builder: (context) {
      return JugadorDetailPage(jugador);
    }));
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showJugadorDetailPage(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: SizedBox(
          height: 130.0,
          child: Stack(
            children: <Widget>[
              Positioned(
                right: 0.0,
                child: SizedBox(
                  width: 290,
                  height: 130,
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0)),
                    color: const Color(0xFFF8F8F8),
                    child: Padding(
                      padding:
                          const EdgeInsets.only(top: 8, bottom: 8, left: 64),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          Text(
                            jugador.name,
                            style: const TextStyle(
                                color: Color(0xFF000600), fontSize: 27.0),
                          ),
                          Text(
                            '${jugador.posicio} · Dorsal ${jugador.dorsal}',
                            style: const TextStyle(
                                color: Color(0xFF000600), fontSize: 14.0),
                          ),
                          Row(
                            children: <Widget>[
                              const Icon(Icons.star,
                                  color: Color(0xFF000600)),
                              Text(': ${jugador.rating}/10',
                                  style: const TextStyle(
                                      color: Color(0xFF000600),
                                      fontSize: 14.0))
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 15.0,
                child: Hero(
                  tag: jugador,
                  child: Container(
                    width: 100.0,
                    height: 100.0,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(jugador.imatge),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
