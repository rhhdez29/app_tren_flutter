import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:ionicons/ionicons.dart';

class BoletosPyT extends StatefulWidget {
  final kmRecorridos, bAdulto, bNino;
  const BoletosPyT(this.kmRecorridos, this.bAdulto, this.bNino, {super.key});

  @override
  _BoletosPyTState createState() => _BoletosPyTState();
}

class _BoletosPyTState extends State<BoletosPyT> {
  final List<bool> _isSelected = [false, false];
  int tipo = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
                 Center(
                  child: ToggleButtons(
                                borderRadius: BorderRadius.circular(20),
                                isSelected: _isSelected,
                                selectedColor: Colors.blueGrey,
                                onPressed: (int index) {
                  setState(() {
                    if (index == 0) {
                      _isSelected[index] = true;
                      _isSelected[index + 1] = false;
                    } else {
                      if (index == 1) {
                        _isSelected[index] = true;
                        _isSelected[index - 1] = false;
                      }
                    }
                    tipo = index;
                  });
                                },
                                children: [
                  SizedBox(
                    width: 200,
                    child: Column(
                      children: [
                        Icon(Icons.star), // Icono
                        Text(
                          'Clase Premier',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ), // Texto
                      ],
                    ),
                  ), // Botón 1
                  SizedBox(
                    width: 200,
                    child: Column(
                      children: [
                        Icon(Icons.airline_seat_recline_normal_outlined), // Icono
                        Text(
                          'Clase Turista',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ), // Texto
                      ],
                    ),
                  ),
                                ],
                              ),
                )
          ],
        ),
        _claseBoleto(tipo),
      ],
    );
  }

  _claseBoleto(tipo) {
    if (tipo == 0) {
      return Expanded(
        child: Container(
          child: Column(
            children: [
              const SizedBox(
                height: 10,
              ),
               ElevatedButton( onPressed: () {
                Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 1).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
              }, style: ElevatedButton.styleFrom(), child: _infoBoletos(
                          "Premier Nacional",
                          widget.kmRecorridos.toString(),
                          costoDinero(widget.kmRecorridos, 1)
                              .toStringAsFixed(2)),),
             /* TextField(
                  enableInteractiveSelection: true,
                  readOnly: true,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30)),
                      hintText: "Premier Nacional               " +
                          widget.kmRecorridos.toString() +
                          "km              \$" +
                          costoDinero(widget.kmRecorridos, 1)
                              .toStringAsFixed(2),
                      prefixIcon: const Icon(Icons.workspace_premium)),
                  onTap: () {
                    Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 1).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
                  }),*/
                   ElevatedButton( onPressed: () {
                Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 2).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
              }, style: ElevatedButton.styleFrom(), child: _infoBoletos(
                          "Premier Internacional",
                          widget.kmRecorridos.toString(),
                          costoDinero(widget.kmRecorridos, 2)
                              .toStringAsFixed(2)),)
             /* TextField(
                  enableInteractiveSelection: true,
                  readOnly: true,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30)),
                      hintText: "Premier Internacional        " +
                          widget.kmRecorridos.toString() +
                          "km             \$" +
                          costoDinero(widget.kmRecorridos, 2)
                              .toStringAsFixed(2),
                      prefixIcon: const Icon(Icons.workspace_premium)),
                  onTap: () {
                    Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 2).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
                  })*/
            ],
          ),
        ),
      );
    } else if (tipo == 1) {
      return Expanded(
        child: Container(
          child: Column(
            children: [
              const SizedBox(
                height: 10,
              ),
              ElevatedButton( onPressed: () {
                Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 3).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
              }, style: ElevatedButton.styleFrom(), child: _infoBoletos(
                          "Turista Nacional",
                          widget.kmRecorridos.toString(),
                          costoDinero(widget.kmRecorridos, 3)
                              .toStringAsFixed(2)),),
              /*TextField(
                  enableInteractiveSelection: true,
                  readOnly: true,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30)),
                      hintText: "Turista Nacional                  " +
                          widget.kmRecorridos.toString() +
                          "km           \$" +
                          costoDinero(widget.kmRecorridos, 3)
                              .toStringAsFixed(2),
                      prefixIcon: const Icon(Icons.topic)),
                  onTap: () {
                    Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 3).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
                  }),*/
                   ElevatedButton( onPressed: () {
                Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 4).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
              }, style: ElevatedButton.styleFrom(), child: _infoBoletos(
                          "Turista Internacional",
                          widget.kmRecorridos.toString(),
                          costoDinero(widget.kmRecorridos, 4)
                              .toStringAsFixed(2)),)
              /*TextField(
                  enableInteractiveSelection: true,
                  readOnly: true,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30)),
                      hintText: _infoBoletos(
                          "Turista Internacional",
                          widget.kmRecorridos.toString(),
                          costoDinero(widget.kmRecorridos, 4)
                              .toStringAsFixed(2)),
                          "Turista Internacional           " +
                              widget.kmRecorridos.toString() +
                              "km           \$" +
                              costoDinero(widget.kmRecorridos, 4)
                                  .toStringAsFixed(2),
                      prefixIcon: const Icon(Icons.topic)),
                  onTap: () {
                    Resultado resultados = Resultado(tipo,
                        costoDinero(widget.kmRecorridos, 4).toStringAsFixed(2));
                    Navigator.pop(context, resultados);
                  })*/
            ],
          ),
        ),
      );
    }
  }

  _infoBoletos(String clase, String km, String precio) {
    return Row(
      children: [
        
        Icon(Ionicons.ticket, color: Colors.black,),

        SizedBox(width: 10,),

        Expanded(flex: 2, child: Text(clase, style: TextStyle(color: Colors.black),),),
        
        Expanded(child: Text(km + "km",style: TextStyle(color: Colors.black)),),
       
        Expanded(child: Text("\$"+precio,style: TextStyle(color: Colors.black))),
      ],
    );
  }

  costoDinero(km, clase) {
    double boletos = 0;

    if (widget.bAdulto > 0) {
      boletos += widget.bAdulto;
    }
    if (widget.bNino > 0) {
      boletos += (widget.bNino / 2);
    }

    if (clase == 1) {
      return ((km * 3.32) * boletos);
    }
    if (clase == 2) {
      return ((km * 5.35) * boletos);
    }
    if (clase == 3) {
      return ((km * 2.32) * boletos);
    }
    if (clase == 4) {
      return ((km * 4.35) * boletos);
    }
    return 0;
  }
}

class Resultado {
  final int tipo;
  final String costo;

  Resultado(this.tipo, this.costo);
}
