
/*

Zealott Live Coding 2026 !!

Dark Psy rules !

Psycho perros !

*/


// =================== Patterns ===============

// --------------------------- Synth 0 ---------------------

(
Pdef(\sinte1, Pbind(\instrument, \synth0,
	\freq1, 20,
	\lpf, MouseX.kr(0, 1000),
	\hpf, 170,
	\hpf2, 210,
	\dec, 0.7,
	\attk, 0.12,
	\amp, 10,
	\dur, 1/2
)))

Pdef(\sinte1).play(~reloj, quant:1);
Pdef(\sinte1).stop;

// --------------------------- Synth 1 ---------------------

(
Pdef(\sinte1, Pbind(\instrument, \synth1,
	\freq1, Prand([32,38,35,33], inf),
	\freq2, 1142,
	\lpf, 3200,
	\hpf, 170,
	\hpf2, 210,
	\dec, 0.9,
	\attk, 1.12,
	\amp, 16,
	\dur, 8
)))

Pdef(\sinte1).play(~reloj, quant:1);
Pdef(\sinte1).stop;

// ----------------------- Minimal Synth ----------------------------

(
Pdef(\min_fm, Pbind(\instrument, \minimal_fm,
	\freq1, 320,
	\index, 9,
	\dec, Pseq([
		0.2, 0.5, 0.7, 0.9,
		0.2, 0.7, 1.3, 1.6
	], inf),
	\fre2, Pseq([22, 25, 37, 23], inf),
	\amp, Pseq([0.8], inf),
	\dur, 1.5,
	\sig2, 200,
	\amp,3.3
)
)
)

Pdef(\min_fm).play(~reloj, quant:1);
Pdef(\min_fm).stop;

s.freeAll;
// ------------------------ Synth 2 -------------------------
(
Pdef(\sinte2, Pbind(\instrument, \synth2,
	\freq1, 60,
	\freq2, 220,
	\lpf, Pseq([1444, 2444, 3900, 4500], inf),
	\hpf, 1400,
	\hpf2, 100,
	\dec, 0.3,
	\attk, 1.2,
	\amp, Pseq([0.4, 0.3, 0.3, 0.2]*0.1, inf),
	\dur, 14
)))

Pdef(\sinte2).play(~reloj, quant:1);
Pdef(\sinte2).stop;



// ------------------- Basslines --------------------
(
Pdef(\bass_p,
	Pbind(
		\instrument, \bassline,
		\nota, 26,
		\rel, 0.18,
		\lpf, 450,
		\amp, Pseq([2.3, 1.2, 1.9, 1.9]*0.86, inf),
		\dur, 0.25
	)
);
)
Pdef(\bass_p).play(~reloj, quant:1);
Pdef(\bass_p).stop;


(
Pdef(\bass_2f,
	Pbind(
		\instrument, \bassline,
		\nota, 25,
		\rel, 0.18,
		\lpf, 360,
		\amp, Pseq([2.3, 1.2, 1.9, 1.9]*0.86, inf),
		\dur, 0.25
	)
);
)
Pdef(\bass_2f).play(~reloj, quant:1);
Pdef(\bass_2f).stop;


// --------------------- KICKS -----------------
(
Pdef(\kick_p,
	Pbind(
		\instrument, \kick,
		\freqA, 1840,
		\freqB, 79,
		\freqC, 18,
		\rel, 1,
		\amp, Prand([1,1,1,1] * 0.4, inf),
		\dur, 1/1
	)
);
)

Pdef(\kick_p).play(~reloj, quant:1);
Pdef(\kick_p).stop;


(
Pdef(\kick_2f,
	Pbind(
		\instrument, \kick,
		\freqA, 2440,
		\freqB, 79,
		\freqC, 18,
		\rel, 1,
		\amp, Prand([1,1,1,1] * 0.4, inf),
		\dur, 1/1
	)
);
)


Pdef(\kick_2f).play(~reloj, quant:1);
Pdef(\kick_2f).stop;

// -------------------HATS-------------------

(
Pdef(\cl_hats, Pbind(\instrument, \hats,
	\lop_freq, 1100,
	\hip_freq, 9900,
	\rel, Prand([0.12, 0.13, 0.33, 0.23]+0, inf),
	\amp, Prand([0.7, 1, 1, 0, 0.9]*1.3, inf),
	// \dur, Prand([0.5, 1, 0.25, 0.25], inf)
	\dur, 0,
)
);
)
Pdef(\cl_hats).play(~reloj, quant:1);


(
Pdef(\sinte2).stop;
Pdef(\sinte1).stop;
Pdef(\cl_hats).stop;
Pdef(\bass_p).play(~reloj, quant:1);
)

(
Pdef(\cl_hats).play(~reloj, quant:1);
Pdef(\sinte1).play(~reloj, quant:1);
)

(
Pdef(\kick_p).stop;
Pdef(\bass_p).stop;
Pdef(\cl_hats).stop;

)

(
Pdef(\bass_p).play(~reloj, quant:1);
Pdef(\kick_p).play(~reloj, quant:1);
//Pdef(\cl_hats).play(~reloj, quant:1);
)

(
Pdef(\sinte2).stop;
Pdef(\sinte1).play(~reloj, quant:1);
Pdef(\cl_hats).play(~reloj, quant:1);
)


