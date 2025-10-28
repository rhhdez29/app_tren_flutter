import 'package:flutter/material.dart';

class PageReserve extends StatelessWidget {
  const PageReserve({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: const Text('Reservaciones', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold), ), backgroundColor: Colors.blueGrey,),
      body: Column(

        children: [

            Container(
              
              child: Image.asset("assets/ReserveTrain.jpg"),
              
              ),

            Padding(
              
              padding: const EdgeInsets.all(30.0),
            
              child: Container(

                decoration: BoxDecoration(color: Colors.grey[100]),

                child: SizedBox(

                  height: 370,
                  width: 400,

                  child: SingleChildScrollView(
                  
                      scrollDirection: Axis.vertical,
                      
                  
                    child: Padding(padding: const EdgeInsets.all(20),
                    
                    child: Container(
                  
                  
                      decoration: const BoxDecoration(color: Color.fromARGB(255, 9, 168, 231)),
                      child: const Text('data', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                  
                    ),
                    
                    )
                  
                  ),
                ),

              )
            
            )                

        ],

      ),

    );
  }
}