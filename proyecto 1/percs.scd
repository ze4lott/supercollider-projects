/*

Zealott Live Coding 2026 !!

Dark Psy rules !

Psycho perros !

*/


// Kick, Bass n' percs


// ============ Kick ===============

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

// ============== Bass ==============

(
SynthDef(\bassline, {
	arg nota=30, rel=1, lpf=900, amp=0.8;
	var sig, env, envGen, lowpass;
	env = Env.perc(0.0, rel);
	envGen = EnvGen.ar(env, doneAction:Done.freeSelf);
	sig = Saw.ar(nota.midicps, 1);
	sig = envGen*sig;
	lowpass = LPF.ar(sig, lpf);
	Out.ar(0, lowpass*amp);
}).add;
)

// ============== Closed Hats ===============

(
SynthDef(\hats, {
	arg lop_freq, hip_freq=700, amp, rel=1;
	var sig, lop, hip, env, envGen;
	env =  Env.perc(0.01, rel);
	envGen = EnvGen.ar(env, doneAction:Done.freeSelf);
	sig = WhiteNoise.ar(2, 0);
	sig = envGen*sig;
	lop = LPF.ar(sig, lop_freq);
	hip = HPF.ar(lop, hip_freq);
	Out.ar(0, hip*amp);
}).add;
)