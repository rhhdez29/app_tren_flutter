import 'package:app_flutter/Back/RecorridoTren.dart';
import 'package:app_flutter/PageHome/BoletoyRuta.dart';
import 'package:app_flutter/PageHome/PanelBoletosPT.dart';
import 'package:app_flutter/PageHome/RutaBoleto.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

enum SampleItem { itemOne, itemTwo, itemThree }

class PageDataTicket extends StatefulWidget {
  final estacionIni, estacionDest, date, bAdulto, bNino;
  const PageDataTicket(
      this.estacionIni, this.estacionDest, this.date, this.bAdulto, this.bNino,
      {super.key});

  @override
  State<PageDataTicket> createState() => _PageDataTicketState();
}

class _PageDataTicketState extends State<PageDataTicket> {
  SampleItem? selectedItem;
  String horaSalida = '';
  String horaLlegada = '';
  int tipoBoleto = 0;
  final RecorridoTren _tren = RecorridoTren();
  late int kmRecorridos;
  String costoBoleto = '';
  String duracion = '';
  double space = 0;

  @override
  void initState() {
    super.initState();
    // TODO: implement initState

    duracion = _tren.tiempoRecorrido(widget.estacionIni, widget.estacionDest);
    _tren.horaLlegada(duracion);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: _cuerpo(),
    );
  }

  _cuerpo() {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Informacion de compra",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 44, 206, 157),
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _botonText('Origen', _tren.selectStation(widget.estacionIni - 1),
                const Icon(Icons.arrow_right_alt)),
            _botonText('Destino', _tren.selectStation(widget.estacionDest - 1),
                const Icon(Icons.location_on)),
            Row(
              children: [
                Expanded(
                  child: _botonText('Adulto', widget.bAdulto.toString(),
                      const Icon(Icons.person)),
                ),
                const SizedBox(
                  width: 15,
                ),
                Expanded(
                    child: _botonText('Niño', widget.bNino.toString(),
                        const Icon(Icons.person))),
              ],
            ),
            _botonText('Fecha', widget.date, const Icon(Icons.date_range)),
            const SizedBox(
              height: 15,
            ),
            _HorayBoleto(),
            const SizedBox(
              height: 15,
            ),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 44, 206, 157),
                ),
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => BoletoyRuta(
                              tipoBoleto,
                              widget.estacionIni,
                              widget.estacionDest,
                              horaSalida,
                              horaLlegada,
                              costoBoleto) /*GrafoBoleto(
                            widget.estacionIni, widget.estacionDest),*/
                          ));
                },
                child: const Text(
                  "Continuar",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ))
          ],
        ),
      ),
    );
  }

  _botonText(String title, String text, Icon icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$title*',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        ),
        const SizedBox(
          height: 5,
        ),
        TextField(
          enabled: false,
          decoration: InputDecoration(
            hintText: text,
            prefixIcon: icon,
            disabledBorder: const UnderlineInputBorder(
              borderSide:
                  BorderSide(color: Color.fromRGBO(230, 234, 234, 5), width: 5),
            ),
          ),
        ),
      ],
    );
  }

  _HorayBoleto() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              SizedBox(
                width: 10,
              ),
              Expanded(
                child:
                    _cajaText("Hora de salida", const Icon(Icons.punch_clock)),
              ),
              Expanded(
                child:
                    _cajaText("Hora de llegada", const Icon(Icons.punch_clock)),
              ),
              Expanded(
                child: _cajaText("Duracion", const Icon(Icons.timelapse)),
              ),
              Expanded(
                child: _cajaText("No. Tren", const Icon(Icons.train)),
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          SingleChildScrollView(
              child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: ListView.builder(
                    itemCount: _tren.listHorarios.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () {
                          _devuelveCosto(context);
                          horaSalida = _tren.horarios[index];
                          horaLlegada = _tren.listLlegada[index];
                          print(horaSalida);
                        },
                        title: _Titlelist(
                            _tren.listHorarios[index],
                            _tren.listLlegada[index],
                            duracion,
                            "0" + (index + 1).toString()),
                        leading: const Icon(
                          Icons.keyboard_arrow_right,
                        ),
                      );
                    },
                  )))
        ],
      ),
    );
  }

  _cajaText(String title, Icon icon) {
    return Expanded(
        child: Column(
      children: [
        icon,
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    ));
  }

  _Titlelist(
      String horaSalida, String horaLlegada, String duracion, String tren) {
    return Row(
      children: [
        Expanded(
            child: Text(
          horaSalida,
          textAlign: TextAlign.start,
        )),
        Expanded(
            child: Text(
          horaLlegada,
          textAlign: TextAlign.start,
        )),
        Expanded(
            child: Text(
          duracion,
          textAlign: TextAlign.center,
        )),
        Expanded(
            child: Text(
          tren,
          textAlign: TextAlign.center,
        ))
      ],
    );
  }

  _devuelveCosto(BuildContext context) async {
    kmRecorridos = _tren.costoCamino(widget.estacionIni, widget.estacionDest);
    final result = await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        // return BoletosPyT(kmRecorridos);
        return SizedBox(
          height: 300,
          width: double.infinity,
          child: BoletosPyT(kmRecorridos, widget.bAdulto, widget.bNino),
        );
      },
    );

    if (result == null) {
      costoBoleto = '';
      tipoBoleto = 0;
    } else {
      costoBoleto = result.costo;
      tipoBoleto = result.tipo;
    }
  }
}
