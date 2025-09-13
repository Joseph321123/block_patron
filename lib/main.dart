//Aqui es donde se inicia la palicacion, donde se conecta
// la estructura bloc con la interfaz, y en este caso
//tambien donde se lo visual de la  pantalla, de botones
//y del texto, ademas se actualizan y visualizan los
//estados desde el bloc

//Lo que hace aqui es importar todo lo importante, desde
//los widgets hasta la logica de bloc
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter/counter_bloc.dart';
import 'counter/counter_event.dart';
import 'counter/counter_state.dart';

// aqui es la funcion principal de flutter para que
// se inicie
void main() {
  runApp(const MyApp());
}

//MyApp es el widget raíz.
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    //Usa MaterialApp para construir una app estilo Material
    //Design, es decir los estilos de la app.
    return MaterialApp(
      title: 'BloC Counter',
      //Dentro de home, se usa BlocProvider para:
      //Crear una instancia de CounterBloc y compartirla con
      //todos los widgets hijos.
      home: BlocProvider(
        create: (_) => CounterBloc(),
        //El widget hijo es CounterPage, la pantalla principal
        //de la app.
        child: const CounterPage(),
      ),
    );
  }
}

//Este es la pagina principal de la app, en este caso
//Hereda de StatelessWidget, ya que no necesita guardar
//estado por sí misma: el BLoC se encarga de eso.
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    //Scaffold define una pantalla completa con:
    return Scaffold(
      //AppBar: barra superior.
      //Muestra la barra superior con un título.
      //Usa un color dinámico del tema actual.
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Counter con BLoC'),
      ),
      //Body: contenido central.
      //Centra verticalmente una columna de widgets.
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Valor actual del contador:',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            // BlocBuilder cambia los estados que emite CounterBloc.
            //Cada vez que el estado cambia (por ejemplo,
            //al presionar un botón), reconstruye esta
            //parte de la UI.
            BlocBuilder<CounterBloc, CounterState>(
              builder: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      //state.counter: el número actual.
                      '${state.counter}',
                      style: const TextStyle(fontSize: 48),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      //state.message: mensaje
                      //como "Incrementado", "Decrementado", etc.
                      'Última acción: ${state.message}',
                      style: const TextStyle(fontSize: 18),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),
            const Text(
              'Presiona un botón para modificar el contador',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
      //floatingActionButton: botones flotantes (los 3 botones de acción).
      //muestra los 3 botones lfotantes en fila
      floatingActionButton: Padding(
        //paddin Añade espacio a la izquierda para que los botones no
        //queden totalmente pegados al borde.
        //Esto mejora el diseño visual.
        padding: const EdgeInsets.only(left: 30),

        //Row organiza los botones horizontalmente (uno al lado del otro).
        child: Row(
          //mainAxisAlignment: MainAxisAlignment.end los alinea a la derecha
          //de la pantalla, que es el lugar típico para botones flotantes en Flutter.
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              //heroTag: un identificador único (necesario cuando hay varios
              //FloatingActionButton).
              heroTag: 'decrement',
              //onPressed: función que se ejecuta al presionar el botón.
              //Aquí se accede al BLoC con context.read<CounterBloc>().
              //Se le envía el evento CounterDecrement(), lo que hará
              //que el contador baje.
              onPressed: () =>
                  context.read<CounterBloc>().add(CounterDecrement()),
              //Icon(Icons.remove): ícono con signo menos
              child: const Icon(Icons.remove),
              //tooltip: texto que aparece cuando dejas el dedo o el cursor
              //sobre el botón (accesibilidad).
              tooltip: 'Disminuir',
            ),
            //Estos widgets agregan espacio horizontal entre los botones
            //para que no estén pegados entre sí.
            const SizedBox(width: 10),
            FloatingActionButton(
              heroTag: 'reset',
              onPressed: () => context.read<CounterBloc>().add(CounterReset()),
              child: const Icon(Icons.refresh),
              tooltip: 'Reiniciar',
            ),
            const SizedBox(width: 10),
            FloatingActionButton(
              heroTag: 'increment',
              onPressed: () =>
                  //Detecta una acción del usuario (evento).
                  //Envía un evento al BLoC usando:
                  //El BLoC recibe ese evento, actualiza el estado y
                  //la pantalla se reconstruye automáticamente gracias a BlocBuilder.
                  context.read<CounterBloc>().add(CounterIncrement()),
              child: const Icon(Icons.add),
              tooltip: 'Incrementar',
            ),
          ],
        ),
      ),
    );
  }
}
