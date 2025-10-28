import 'package:app_flutter/Back/GrafoTren.dart';

class RecorridoTren {
  GrafoTrenMaya grafo = GrafoTrenMaya();

  List station = [
    "Palenque, Chiapas",
    "Boca del Cerro Tabasco",
    "Tenosique, Tabasco",
    "El Triunfo Tabasco",
    "Candelaria, Campeche",
    "Escárcega, Campeche",
    "Carrillo Puerto, Campeche",
    "Edzná, Campeche",
    "San Francisco de Campeche, Campeche",
    "Tenabo, Campeche",
    "Hecelchakán, Campeche",
    "Calkiní, Campeche",
    "Maxcanú, Yucatán",
    "Mérida Aeropuerto, Yucatán",
    "Teya, Yucatán",
    "Tixkokob, Yucatán",
    "Izamal, Yucatán",
    "Chichén Itzá, Yucatán",
    "Valladolid, Yucatán",
    "Nuevo Xcán, Quintana Roo",
    "Leona Vicario, Yucatán",
    "Cancún Aeropuerto, Quintana Roo",
    "Puerto Morelos, Quintana Roo",
    "Playa del Carmen, Quintana Roo",
    "Xcaret, Quintana Roo",
    "Akumal, Quintana Roo",
    "Tulum Aeropuerto, Quintana Roo",
    "Tulum, Quintana Roo",
    "Felipe Carrillo Puerto, Quintana Roo",
    "Limones, Othón P. Blanco, Quintana Roo",
    "Bacalar, Quintana Roo",
    "Chetumal, Quintana Roo",
    "Xpujil, Campeche",
    "Conhuas, Campeche",
    "Centenario, Campeche",
    "R. AYALA",
    "El chapo",
    "Coatzacoalcos",
    "Jáltipan de Moreos",
    "Medias Aguas",
    "Jesús Carranza",
    "Donají",
    "Mogoñé",
    "Matías Romero",
    "Chivela",
    "Ixtepec",
    "Salina Cruz",
    "Tonalá",
    "Mapastepec",
    "Tapachula",
    "Puerto Chiapas",
    "Cd. Hidalgo"
  ];

  List horarios = ['09:30', '10:30', '12:30', '13:30', '15:30'];
  List llegada = [];

  List caminoGrafo(int estacionInicio, int estacionDestino) {
    return grafo.BuscaCamino(estacionInicio, estacionDestino);
  }

  String selectStation(int pos) {
    return station[pos];
  }

  int costoCamino(int estacionInicio, int estacionDestino) {
    return grafo.pesoT(grafo.BuscaCamino(estacionInicio, estacionDestino));
  }

  List get listEstaciones {
    return station;
  }

  tiempoRecorrido(int estacionIni, int estacionDest) {
    int km = costoCamino(estacionIni, estacionDest);

    double tiempo = km / 160;

    int horas = tiempo.floor();
    String minutos = (((tiempo - horas) * 60).toInt()).toString();

    String horaTex = horas.toString();

    print(horaTex);

    if (horaTex.length == 1) {
      horaTex = "0" + horaTex;
    }

    if (minutos.length == 1) {
      minutos = minutos + "0";
    }

    return (horaTex + ":" + minutos);
  }

  horaLlegada(String horaSuma) {
    DateTime dateTime1 = DateTime.parse('1970-01-01 ' + horaSuma);

    for (var i = 0; i < horarios.length; i++) {
      DateTime dateTime2 = DateTime.parse('1970-01-01 ' + horarios[i]);

      DateTime suma = dateTime1
          .add(Duration(hours: dateTime2.hour, minutes: dateTime2.minute));

      llegada.add(
          '${suma.hour.toString().padLeft(2, '0')}:${suma.minute.toString().padLeft(2, '0')}');
    }
  }

  List get listLlegada {
    return llegada;
  }

  List get listHorarios {
    return horarios;
  }
}
