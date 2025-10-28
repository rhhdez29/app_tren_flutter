import 'package:app_flutter/Back/GrafoTren.dart';
import 'package:app_flutter/Back/RecorridoTren.dart';
import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';
import 'package:ticket_widget/ticket_widget.dart';

RecorridoTren tren = RecorridoTren();

final Graph graph = Graph()..isTree = true;

class BoletoyRuta extends StatefulWidget {
  final tipoBoleto,
      estacionIni,
      estacionDest,
      horaSalida,
      horaLlegada,
      costoBoleto;
  BoletoyRuta(this.tipoBoleto, this.estacionIni, this.estacionDest,
      this.horaSalida, this.horaLlegada, this.costoBoleto,
      {Key? key})
      : super(key: key);

  @override
  State<BoletoyRuta> createState() => _BoletoyRutaState();
}

class _BoletoyRutaState extends State<BoletoyRuta> {
  var builder = SugiyamaConfiguration();

  void initState() {
    List nodos = tren.caminoGrafo(widget.estacionIni, widget.estacionDest);

    if (nodos.isNotEmpty) {
      print(tren.caminoGrafo(widget.estacionIni, widget.estacionDest));
      for (var i = 0; i < nodos.length - 1; i++) {
        graph.addEdge(
          Node.Id(tren.selectStation(nodos[i] - 1)),
          Node.Id(tren.selectStation(nodos[i + 1] - 1)),
        );
      }
    } else {
      print("mal");
    }

    builder
      ..nodeSeparation = (15)
      ..levelSeparation = (30)
      ..orientation = SugiyamaConfiguration.ORIENTATION_LEFT_RIGHT;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blueGrey,
        body: Center(
          child: TicketWidget(
            width: 350,
            height: 500,
            isCornerRounded: true,
            padding: EdgeInsets.all(20),
            child: TicketData(),
          ),
        ),
      ),
    );
  }

  TicketData() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 120.0,
              height: 25.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.0),
                border: Border.all(width: 1.0, color: Colors.green),
              ),
              child: Center(
                child: Text(
                  _tipoBoleto(widget.tipoBoleto),
                  style: TextStyle(color: Colors.green),
                ),
              ),
            ),
            const Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Icon(
                    Icons.train_outlined,
                    color: Colors.pink,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Text(
                    'TREN MAYA',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            )
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(top: 20.0),
          child: Text(
            'BOLETO DE TREN',
            style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
                fontWeight: FontWeight.bold),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 0, right: 53.0),
                child: ticketDetailsWidget('Origen',
                    tren.selectStation(widget.estacionIni - 1), 'No. Tren', ''),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12.0, right: 60.0),
                child: ticketDetailsWidget(
                    'Destino',
                    tren.selectStation(widget.estacionDest - 1),
                    'Asiento',
                    'XX'),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12.0, right: 0),
                child: ticketDetailsWidget('Hora de salida', widget.horaSalida,
                    'Hora de llegada', widget.horaLlegada),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 12.0, right: 53.0),
                child: ticketDetailsWidget(
                    'Costo', '\$' + widget.costoBoleto, '', ''),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          "                Recorrido de tu viaje",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        Expanded(
          child: InteractiveViewer(
              constrained: false,
              boundaryMargin: EdgeInsets.all(0),
              minScale: 0.01,
              maxScale: 5.6,
              child: GraphView(
                graph: graph,
                algorithm: SugiyamaAlgorithm(builder),
                paint: Paint()
                  ..color = Colors.red[300]!
                  ..strokeWidth = 1
                  ..style = PaintingStyle.stroke,
                builder: (Node node) {
                  // I can decide what widget should be shown here based on the id
                  var a = node.key!.value;
                  return rectangleWidget(a.toString(), node);
                },
              )),
        ),
      ],
    );
  }

  _tipoBoleto(dynamic tipoBoleto) {
    if (tipoBoleto == 0) {
      return 'Clase Premier';
    } else {
      return 'Clase Turista';
    }
  }
}

Widget rectangleWidget(String? a, Node node) {
  return Container(
    color: Colors.amber,
    child: InkWell(
      onTap: () {},
      child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                  color: Color.fromARGB(255, 93, 238, 190)!, spreadRadius: 1),
            ],
          ),
          child: Text(
            '${a}',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          )),
    ),
  );
}

Widget ticketDetailsWidget(String firstTitle, String firstDesc,
    String secondTitle, String secondDesc) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              firstTitle,
              style: const TextStyle(color: Colors.grey),
            ),
            Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: SizedBox(
                  width: 125,
                  height: 25,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Text(
                      firstDesc,
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                ))
          ],
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(right: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              secondTitle,
              style: const TextStyle(color: Colors.grey),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4.0),
              child: Text(
                secondDesc,
                style: const TextStyle(color: Colors.black),
              ),
            )
          ],
        ),
      )
    ],
  );
}
