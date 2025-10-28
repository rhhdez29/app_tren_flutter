import 'dart:ffi';

import 'package:app_flutter/Back/GrafoTren.dart';
import 'package:app_flutter/Back/RecorridoTren.dart';
import 'package:flutter/material.dart';
import 'package:graphview/GraphView.dart';

class GrafoBoleto extends StatefulWidget {
  final estacionIni, estacionDest;
  const GrafoBoleto(this.estacionIni, this.estacionDest, {super.key});

  @override
  Grafo createState() => Grafo();
}

class Grafo extends State<GrafoBoleto> {
  RecorridoTren tren = RecorridoTren();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
                child: Container(
              color: Colors.green[100],
            )),
            Text(
              "Recorrido de tu viaje",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Expanded(
              child: InteractiveViewer(
                  constrained: false,
                  boundaryMargin: EdgeInsets.all(100),
                  minScale: 0.01,
                  maxScale: 5.6,
                  child: GraphView(
                    graph: graph,
                    algorithm: SugiyamaAlgorithm(builder),
                    paint: Paint()
                      ..color = Colors.green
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
        ));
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
                BoxShadow(color: Colors.blue[100]!, spreadRadius: 1),
              ],
            ),
            child: Text('${a}')),
      ),
    );
  }

  final Graph graph = Graph()..isTree = true;
  @override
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
}

var builder = SugiyamaConfiguration();
