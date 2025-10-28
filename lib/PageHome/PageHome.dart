import 'package:app_flutter/Back/RecorridoTren.dart';
import 'package:app_flutter/PageHome/Boletos.dart';
import 'package:app_flutter/PageHome/BotonFecha.dart';
import 'package:app_flutter/PageHome/PageDataTicket.dart';
import 'package:flutter/material.dart';
import 'package:app_flutter/PageHome/EstacionesTren.dart';

class PageHome extends StatefulWidget {
  const PageHome({super.key});
  @override
  State<PageHome> createState() => _PageHomeState();
}

class _PageHomeState extends State<PageHome> {
  final RecorridoTren _rTren = RecorridoTren();
  int bAdulto = 0, bNino = 0;
  int estacionIni = -1;
  int estacionDest = -1;
  dynamic date = 'DD/MM/YYYY';
  String textBoleto = "";
  List<bool> InfoOk = [false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          SizedBox(
            height: 300,
            width: double.infinity,
            child: Stack(
              children: [
                Image.asset("assets/trenMaya.jpg"),
                Positioned(
                    top: 225,
                    left: 0,
                    child: Container(
                        decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 133, 204, 136),
                            borderRadius:
                                BorderRadius.circular(15) // Ancho del borde)),

                            ),
                        child: const Text(
                          "¿Que ruta seleccionaras hoy?",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20),
                        )))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _botonEstacion('Estacion de origen',
                    const Icon(Icons.location_on), 1, estacionIni),
                const SizedBox(height: 15),
                _botonEstacion('Estacion de destino', const Icon(Icons.flag), 2,
                    estacionDest),
                const SizedBox(height: 15),
                SizedBox(
                  width: 200,
                  child: _BotonFecha(),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(right: 100),
                  child: _BotonBoletos("Boletos"),
                ),
                const SizedBox(height: 20),
                Center(
                  child: _botonBuscar(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _validaDatos() {
    if (estacionIni != -1 && estacionDest != -1) {
      if (estacionIni != estacionDest) {
        InfoOk[0] = true;
      } else {
        InfoOk[0] = false;
      }
    } else {
      InfoOk[0] = false;
    }
    if (!identical(date, 'DD/MM/YYYY')) {
      InfoOk[1] = true;
    } else {
      InfoOk[1] = false;
    }

    if (bAdulto != 0 || bNino != 0) {
      InfoOk[2] = true;
    } else {
      InfoOk[2] = false;
    }
    var ok = 0;
    for (var i = 0; i < InfoOk.length; i++) {
      if (InfoOk[i]) {
        ok++;
      } else {
        ok--;
      }
    }
    if (ok == 3) {
      return true;
    } else {
      return false;
    }
  }

  _botonBuscar() {
    return ElevatedButton(
      onPressed: () {
        if (_validaDatos()) {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PageDataTicket(
                    estacionIni + 1, estacionDest + 1, date, bAdulto, bNino),
              ));
        } else {
          print('mal');
        }
      },
      style: ElevatedButton.styleFrom(
          minimumSize: const Size(200, 50),
          backgroundColor: const Color.fromARGB(255, 156, 226, 158)),
      child: const Text(
        'Buscar',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  _botonEstacion(title, icono, estacion, numEsta) {
    return TextFormField(
        enableInteractiveSelection: false,
        readOnly: true,
        decoration: InputDecoration(
          icon: icono,
          hintText: numEsta == -1 ? title : _rTren.selectStation(numEsta),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onTap: () {
          if (estacion == 1) {
            _devuelveEstacionIni(context);
          }
          if (estacion == 2) {
            _devuelveEstacionDest(context);
          }
        });
  }

  _BotonBoletos(String title) {
    return TextFormField(
        enableInteractiveSelection: false,
        readOnly: true,
        decoration: InputDecoration(
          icon: const Icon(Icons.feed),
          hintText: textBoleto.isEmpty ? title : textBoleto,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onTap: () {
          pageBoletos(context);
        });
  }

  _BotonFecha() {
    return TextFormField(
      validator: (value) {
        if (value.toString().isNotEmpty) {
          InfoOk[2] = true;
        } else {
          InfoOk[2] = false;
        }
        return null;
      },
      enableInteractiveSelection: false,
      readOnly: true,
      textAlign: TextAlign.center,
      decoration: InputDecoration(
        icon: const Icon(Icons.calendar_today),
        hintText: date,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      ),
      onTap: () {
        _devuelveFecha(context);
      },
    );
  }

  _devuelveEstacionIni(BuildContext context) async {
    final result = await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return BotonesEstaciones(_rTren.listEstaciones);
      },
    );
    if (result == null) {
      estacionIni = -1;
    } else {
      estacionIni = result;
    }
    setState(() {});
  }

  _devuelveEstacionDest(BuildContext context) async {
    final result = await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return BotonesEstaciones(_rTren.listEstaciones);
      },
    );
    if (result == null) {
      estacionDest = -1;
    } else {
      estacionDest = result;
    }
    setState(() {});
  }

  void _devuelveFecha(BuildContext context) async {
    final result = await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return const selecFecha();
      },
    );

    if (result != null) {
      date = result;
    }

    setState(() {});
  }

  pageBoletos(context) async {
    /*final result = await Navigator.push(
        context, MaterialPageRoute(builder: (context) => const Boletos()));

    if (result != null) {
      cantBoletos = result;
    }
    _cantBoletos();*/
    final result = await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) => Boletos(),
    );

    if (result != null) {
      bAdulto = result.adulto;
      bNino = result.nino;
    }
    _cantBoletos();
  }

  void _cantBoletos() {
    if (bAdulto > 0 && bNino > 0) {
      int total = bAdulto + bNino;
      textBoleto = '$total pasajeros';
    } else if (bAdulto > 0 && bNino == 0) {
      textBoleto = '${bAdulto} Adulto';
    } else if (bAdulto == 0 && bNino > 0) {
      textBoleto = '${bNino} Niño';
    } else {
      textBoleto = '';
    }
    setState(() {});
  }
}
