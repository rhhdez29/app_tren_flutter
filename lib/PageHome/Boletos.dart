import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

class Boletos extends StatefulWidget {
  const Boletos({super.key});

  @override
  State<Boletos> createState() => _BoletosState();
}

class _BoletosState extends State<Boletos> {
  int nino = 0, adulto = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      //color: Colors.white,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(30)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Transform.scale(
              scaleX: 8,
              scaleY: 3,
              child: Icon(
                Ionicons.remove_outline,
              )),
          Expanded(
              child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView(
              children: [
                ListTile(
                    leading: Icon(Ionicons.person),
                    title: Text("Adulto"),
                    trailing: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            adulto++;
                          });
                        },
                        child: Text(adulto.toString()))),
                ListTile(
                    leading: Icon(
                      Ionicons.person,
                      size: 18,
                    ),
                    title: Text("Niño"),
                    trailing: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            nino++;
                          });
                        },
                        child: Text(nino.toString())))
              ],
            ),
          )),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                  onPressed: () {
                    selectBoletos resultados = selectBoletos(adulto, nino);
                    Navigator.pop(context, resultados);
                  },
                  child: Text("Guardar")),
              ElevatedButton(
                  onPressed: () {
                    adulto = 0;
                    nino = 0;
                    setState(() {});
                  },
                  child: Text("Borrar"))
            ],
          )
        ],
      ),
    ); /*MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.green[200],
            title: const Text(
              "Compra de boletos",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold),
            ),
            leading: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back)),
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Expanded(
                    child: ListView(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.contact_page),
                      title: const Text(
                        'Adulto',
                        style: TextStyle(),
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          boletos[0]++;

                          setState(() {});
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[100],
                            foregroundColor: Colors.white),
                        child: Text(
                          boletos[0].toString(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    ListTile(
                        leading: const Icon(Icons.contact_page),
                        title: const Text("niño"),
                        trailing: ElevatedButton(
                          onPressed: () {
                            boletos[1]++;
                            setState(() {});
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green[100],
                              foregroundColor: Colors.white),
                          child: Text(boletos[1].toString(),
                              style: const TextStyle(color: Colors.white)),
                        )),
                  ],
                )),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, boletos);
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[300],
                          foregroundColor: Colors.white),
                      child: const Text('Seleccionar'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {});
                        boletos[0] = 0;
                        boletos[1] = 0;
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green[300],
                          foregroundColor: Colors.white),
                      child: const Text('Eliminar seleccion'),
                    ),
                  ],
                ),
              ],
            ),
          )),
    );*/
  }
}

class selectBoletos {
  final nino, adulto;

  selectBoletos(this.adulto, this.nino);
}
