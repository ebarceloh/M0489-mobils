class Jugador {
  final String name;
  final String posicio;
  final int dorsal;
  final String imatge;

  int rating = 10;

  Jugador(this.name, this.posicio, this.dorsal, this.imatge);

  factory Jugador.fromJson(Map<String, dynamic> json) {
    return Jugador(
      json['name'],
      json['posicio'],
      json['dorsal'],
      json['imatge'],
    );
  }
}
