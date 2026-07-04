/*

Zealott Live Coding 2026
Space State Engine

*/

(
~space = (
    moonPhase: 0.0,
    solarActivity: 0.0,
    solarWind: 300,
    mode: \dormant
);
)

(
~loadSpaceState = {

    var path;
    var file;
    var content;
    var json;

    path = thisProcess.nowExecutingPath.dirname
        ++ "/data/space.json";

    file = File(path, "r");

    if(file.notNil) {

        content = file.readAllString;
        file.close;

        json = JSON.parse(content);

        ~space.moonPhase =
            json["moon_phase"];

        ~space.solarActivity =
            json["solar_activity"];

        ~space.solarWind =
            json["solar_wind"];

        ~space.mode =
            json["mode"].asSymbol;

        ("SPACE STATE => " ++ ~space).postln;

    };

};
)


(
~applySpaceMode = {

    switch(~space.mode,

        \dormant, {

            Pdef(\kick_p).play(~reloj);
            Pdef(\bass_p).play(~reloj);

            Pdef(\cl_hats).stop;
            Pdef(\sinte1).stop;
            Pdef(\sinte2).stop;

        },

        \active, {

            Pdef(\kick_p).play(~reloj);
            Pdef(\bass_p).play(~reloj);
            Pdef(\cl_hats).play(~reloj);

            Pdef(\sinte1).stop;
            Pdef(\sinte2).stop;

        },

        \storm, {

            Pdef(\kick_p).play(~reloj);
            Pdef(\bass_p).play(~reloj);
            Pdef(\cl_hats).play(~reloj);
            Pdef(\sinte1).play(~reloj);

            Pdef(\sinte2).stop;

        },

        \chaotic, {

            Pdef(\kick_p).play(~reloj);
            Pdef(\bass_p).play(~reloj);
            Pdef(\cl_hats).play(~reloj);
            Pdef(\sinte1).play(~reloj);
            Pdef(\sinte2).play(~reloj);

        }
    );

};
)

(
~updateSpaceParameters = {

    var bassFilter;
    var kickFreq;

    bassFilter =
        ~space.solarWind.linlin(
            250,
            800,
            250,
            3000
        );

    kickFreq =
        ~space.solarActivity.linlin(
            0,
            1,
            1800,
            4000
        );

    Pdef(\bass_p).set(
        \lpf,
        bassFilter
    );

    Pdef(\kick_p).set(
        \freqA,
        kickFreq
    );

};
)

(
~spaceRoutine = Routine({

    loop {

        ~loadSpaceState.();

        ~updateSpaceParameters.();

        ~applySpaceMode.();

        60.wait;

    };

}).play;
)


//================= DEBUG =================
~space

~loadSpaceState.()

~applySpaceMode.()

~updateSpaceParameters.()