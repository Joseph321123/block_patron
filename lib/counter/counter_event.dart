//Lo que hace este archivo es  un evento o mas bien una
//accion que cambia el estado cuando se presiona un boton

//En esta clase todas las acciones se heredan
abstract class CounterEvent {}

//En este hace la accion de cuando se presione el boton
// de +
class CounterIncrement extends CounterEvent {}

//En este hace la accion de cuando se presione el boton
// de -
class CounterDecrement extends CounterEvent {}

//En este hace la accion de cuando se presione el boton
// de resetear
class CounterReset extends CounterEvent {}
