//Este archivo es el principal en donde se reciben los
//eventos, los procesos y los estados nuevos

//importamos los demas archivos ya que necesita que de aqui
//interactuen
import 'package:bloc/bloc.dart';
import 'counter_event.dart';
import 'counter_state.dart';

//Esta clas elo que hace es heredar que extiende del bloc
// evento, estado
//CounterEvent: el tipo de eventos que vas a recibir
//(incrementar, disminuir, resetear).
//CounterState: el tipo de estado que vas a devolver a la
//UI (el número actual y el mensaje).
class CounterBloc extends Bloc<CounterEvent, CounterState> {
  // aqui lo que hace es empezar de cero en el contador
  // y tambien mostrar el menaje inicial
  CounterBloc() : super(CounterState(counter: 0, message: 'Inicializado')) {
    // aqui lo que sucede es el evento en donde se suma 1
    // a la cantidad que nosotros damos click, y tambien
    //muestra el mensaje de incrementado
    on<CounterIncrement>((event, emit) {
      emit(CounterState(counter: state.counter + 1, message: 'Incrementado'));
    });

    // aqui lo que sucede es el evento en donde se resta 1
    // a la cantidad que nosotros damos click, y tambien
    //muestra el mensaje de decrementado
    on<CounterDecrement>((event, emit) {
      emit(CounterState(counter: state.counter - 1, message: 'Decrementado'));
    });

    // aqui lo que sucede es el evento en donde se recetea
    // a 0 la cantidad que nosotros damos click, y tambien
    //muestra el mensaje de reiniciado
    on<CounterReset>((event, emit) {
      emit(CounterState(counter: 0, message: 'Reiniciado'));
    });
  }
}
