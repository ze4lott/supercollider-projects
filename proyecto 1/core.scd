
// ================== Config ===============

ServerOptions.devices // Lista los dispositivos
s.options.numInputBusChannels = 0;  // Evita usar entrada si no hace falta
s.options.numOutputBusChannels = 2; // Salida

s.options.device = "Audífonos externo"

s.reboot

Pdef.defaultQuant = 4; // Cuantizar

~reloj = TempoClock.new; // TempoClock (lanzar una vez)

~reloj.tempo_(160/60); // TempoClocka

s.plotTree; // Ver arbol de nodos