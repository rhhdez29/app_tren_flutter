import 'package:flutter/material.dart';

class BotonesEstaciones extends StatefulWidget {
  String estacionSelect = '';
  List station;

  BotonesEstaciones(this.station, {super.key});

  @override
  State<BotonesEstaciones> createState() => _BotonesEstacionesState();
}

class _BotonesEstacionesState extends State<BotonesEstaciones> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      width: double.infinity,
      color: Colors.white10,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const Text(
              'Seleccione una estacion',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 10,
            ),
            Expanded(
                child: ListView.builder(
              itemCount: widget.station.length,
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.pop(context, index);

                    widget.estacionSelect =
                        '${index + 1}. ' + widget.station[index];

                    setState(() {});
                  },
                  title: Text("${index + 1}. " + widget.station[index]),
                  leading: const Icon(Icons.train),
                );
              },
            )),
          ],
        ),
      ),
    );
  }
}
