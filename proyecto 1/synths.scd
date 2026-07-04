/*

Zealott Live Coding 2026 !!

Dark Psy rules !

Psycho perros !

*/


// Psy synths

// ========================= Psy Synth 0 =======================

(
SynthDef(\synth0, {
	arg freq1,index, dec=0.3, attk=0.01, amp, lpf, hpf, hpf2;
	var sig1, env, lop, hip, hip2;
	sig1 = Saw.ar(freq1, 1, 0);
	env  = EnvGen.kr(Env.perc(attk, dec));
	sig1 = sig1*env;
	lop = LPF.ar(sig1, lpf);
	hip = LPF.ar(lop, hpf);
	hip2 = HPF.ar(hip, hpf2);
	Out.ar(0, hip2*amp)
}).add;
)

// ========================= Psy Synth 1 =======================

(
SynthDef(\synth1, {
	arg freq1, freq2, index, dec=0.3, attk=0.01, amp, lpf, hpf, hpf2;
	var sig1, sig2, env, lop, hip, hip2;
	sig1 = Saw.ar(freq1, 1, 0);
	sig2 = Saw.ar(freq2, sig1, 0);
	env  = EnvGen.kr(Env.perc(attk, dec));
	sig2 = sig2*env;
	lop = LPF.ar(sig2, lpf);
	hip = LPF.ar(lop, hpf);
	hip2 = HPF.ar(hip, hpf2);
	Out.ar(0, hip2*amp)
}).add;
)

// ================= Psy Synth 2 ======================
(
SynthDef(\synth2, {
	arg freq1, freq2, index, dec=0.3, attk=0.01, amp, lpf, hpf, hpf2;
	var sig1, sig2, env, lop, hip, hip2;
	sig1 = SinOsc.ar(freq1,0, 1, 0);
	sig2 = Saw.ar(freq2, sig1, 0);
	env  = EnvGen.kr(Env.perc(attk, dec));
	sig2 = sig2*env;
	lop = LPF.ar(sig2, lpf);
	hip = LPF.ar(lop, hpf);
	hip2 = HPF.ar(hip, hpf2);
	Out.ar(0, hip2*amp)
}).add;
)

// ================== Minimal Synth ===================
(
SynthDef(\minimal_fm, {
	arg freq1, index, dec, amp, fre2;
	var sig1, sig2, env, lop, hip;
	sig1 = SinOsc.ar(freq1, 0, index, 0);
	sig2 = SinOsc.ar(fre2, 0, sig1, 0);
	env = EnvGen.kr(Env.perc(0.01, dec));
	sig2 = env*sig2;
	lop = LPF.ar(sig2, 4400);
	hip = HPF.ar(lop, 4350);
	Out.ar(0, hip*amp)
}).add;
)

)
