/*

Zealott Live Coding 2025 template

A Dark Psy music template in SuperCollider which contains a Kick/Bass, percs
and other SynthDefs declared, part of the Zealott Live Coding 2025

*/


// Server boot & clock

s.boot;




// Kick &  Bass
(
SynthDef(\kick, {
	arg freqA=1000, freqB=50, freqC=10, freqDur1=0.01, freqDur2=0.2, freqC1=1, freqC2=(-1),
	atk=0.01, rel=1, c1=1, c2=(-12), amp=0.8, pan=0, out=0, hip=70;
	var sig, env, freqSweep, hipass;

	freqSweep = EnvGen.ar(Env([freqA, freqB, freqC], [freqDur1, freqDur2], [freqC1, freqC2]));
	env = EnvGen.kr(Env([0, 1, 0], [atk, rel], [c1, c2]), doneAction: 2);

	sig = SinOsc.ar(freqSweep, pi/2);
	sig = sig * env;
	sig = Pan2.ar(sig, pan, amp);
	hipass = HPF.ar(sig, hip);
	Out.ar(out, hipass);
}).add;
)

(
SynthDef(\bassline, {
	arg nota=30, rel=1, lpf=900, amp=0.8;
	var sig, env, envGen, lowpass;
	env = Env.perc(0.01, rel);
	envGen = EnvGen.ar(env, doneAction:Done.freeSelf);
	sig = Saw.ar(nota.midicps, 1);
	sig = envGen*sig;
	lowpass = LPF.ar(sig, lpf);
	Out.ar(0, lowpass*amp);
}).add;
)

(
SynthDef(\synth1, {
	arg freq1, freq2, index, dec=0.3, attk=0.01, amp;
	var sig1, sig2, env;
	sig1 = Saw.ar(freq1.midicps, 1, 0);
	sig2 = Saw.ar(freq2, sig1, 0);
	env  = EnvGen.kr(Env.perc(attk, dec));
	sig2 = sig2*env;
	//lop = LPF.ar(sig2, lpf);
	Out.ar(0, sig2*amp)
}).add;
)

// Patterns
(
~synth1 = Pdef(\sinte1, Pbind(\instrument, \synth1,
	\freq1, Prand([50, 50, 15, 48], inf),
	\freq2, Prand([400, 500, 900, 600], inf),
	\lpf, Prand([130, 200, 340, 400], inf),
	\dec, Prand([0.2, 0.13, 0.18, 0.1],inf),
	\attk, Prand([0.01, 0.03, 0.01, 0.08], inf),
	\amp, 0.145,
	\dur, 0.25
)))
(
(
~bass = Pdef(\bass_p, Pbind(\instrument, \bassline,
	\nota, Pseq([23, 23, 26, 23], inf),
	\rel, 0.29,
	\lpf, 2400,
	\amp, Pseq([0, 0.54, 0.6, 0.58], inf),
	\dur, 0.25
)
));
~kick = Pdef(\kick_p, Pbind(\instrument, \kick,
	\freqA, 3740,
	\freqB, 110,
	\freqC, 5,
	\rel, 0.4,
	\amp, Pseq([0.5], inf),
	\dur, 1
)
)
)

(
t = TempoClock.new;
t.tempo_(150/60);
)

~synth1.play(t, quant:1);
~synth1.stop;

~kick.play(t, quant:1);
~kick.stop;

~bass.play(t, quant:1);