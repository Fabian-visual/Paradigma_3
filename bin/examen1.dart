import 'dart:async';
import 'dart:math';


class Pedido {
  int id;
  String nombrePlato;
  bool pEspecial;

  Pedido(this.id, this.nombrePlato, this.pEspecial);

  @override
  String toString() => 'Orden #$id ($nombrePlato): ${pEspecial ? "Plato Especial" : "Normal"}';
}


Future<void> prepararGourmet() async {
  print('Se esta haciendo el plato especial...');
  await Future.delayed(Duration(seconds: 3)); 
  print('El plato especial esta listo');
}


Stream<Pedido> recibirComandas() async* {
  int contador = 1;
  var menu = ['Hamburguesa', 'Langosta', 'Pizza', 'Trufas', 'Ensalada'];
  
  while (true) { 
    await Future.delayed(Duration(seconds: 1)); 
    
    
    String platoSeleccionado = menu[Random().nextInt(menu.length)];
    
    
    bool esVip = Random().nextDouble() < 0.3; 

    yield Pedido(contador++, platoSeleccionado, esVip);
  }
}

void main() async {
  print("RESTAURANTE ABIERTO");

  await for (var p in recibirComandas()) {
    print(p); 

    
    if (p.pEspecial) {
      prepararGourmet();
    }
  }
}