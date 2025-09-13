//En este archivo hace que lo que sucede en el counter_event
//se muestre aqui o mas bien se actualice en la pantalla

class CounterState {
  //Este es el numero actual del contador
  final int counter;

  //En este se muestra en texto la ultima accion que se
  //realizo, por ejemplo si se incremento o se reseteo
  final String message;

  CounterState({required this.counter, required this.message});
}
