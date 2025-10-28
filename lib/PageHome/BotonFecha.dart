import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ionicons/ionicons.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class selecFecha extends StatelessWidget {
  const selecFecha({super.key});

  @override
  Widget build(BuildContext context) {
    String fecha = 'DD/MM/YYYY';
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
      ),
      height: 500,
      width: double.infinity,
      child: Column(
        children: [
          Transform.scale(
              scaleX: 8,
              scaleY: 3,
              child: Icon(
                Ionicons.remove_outline,
              )),
          SizedBox(
            height: 20,
          ),
          Expanded(
            child: SfDateRangePicker(
              headerStyle:
                  DateRangePickerHeaderStyle(backgroundColor: Colors.white),
              backgroundColor: Colors.white,
              selectionColor: Colors.green[300],
              selectionMode: DateRangePickerSelectionMode.single,
              showActionButtons: true,
              confirmText: 'Confirmar',
              cancelText: 'Cancelar',
              minDate: DateTime.now(),
              onSubmit: (p0) {
                fecha = DateFormat('dd/MM/yyyy').format(p0 as DateTime);
                Navigator.pop(context, fecha);
              },
              onCancel: () {
                Navigator.pop(context, 'DD/MM/YYYY');
              },
            ),
          )
        ],
      ),
    );
  }
}
