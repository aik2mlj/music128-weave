// receives Wekinator "/wek/outputs" messages over OSC (5 integers; only
// the first 3 are used) and exposes the latest output parameters, plus
// a "triggered" event fired once a parameter has been continuously at
// value 2 for holdDur (filters classifier jitter within a gesture), and
// is cooled down for triggerColdTime afterward so it can't immediately
// re-fire.
//
// what a trigger should do is left to whatever imports this class
// (see GameTrak.buttonPress for the same pattern with the joystick).
//
// usage: @import "lib/oscBack.ck"
//        OscBack oscBack;
//        while (true) {
//            oscBack.onTrigger => now;
//            <<< "triggered param", oscBack.triggerIdx >>>;
//        }

public class OscBack {
    // OSC receiver (from Wekinator)
    OscIn oin;
    OscMsg msg;

    // Wekinator sends 5 output dimensions, but we only act on the first 3
    5 => int NUM_INPUTS;
    3 => int NUM_PARAMS;

    // latest parameter values
    int params[NUM_PARAMS];
    int lastParams[NUM_PARAMS];

    // fired once a parameter has been continuously at 2 for holdDur;
    // check triggerIdx to see which one
    Event onTrigger;
    int triggerIdx;

    // how long a param must stay at 2 before it counts as a real gesture
    300::ms => dur holdDur;
    time heldSince[NUM_PARAMS];
    int holdArmed[NUM_PARAMS];
    int holdFired[NUM_PARAMS];

    // ignore re-triggers on the same param within this long of its last trigger
    2::second => dur triggerColdTime;
    time lastTriggerTime[NUM_PARAMS];

    fun OscBack() {
        // use port 12000 (default Wekinator output port)
        12000 => oin.port;
        // listen for "/wek/outputs" message with 5 integers coming in
        oin.addAddress("/wek/outputs, iiiii");

        <<< "OscBack: listening for Wekinator on port", oin.port() >>>;
        spork ~ incoming();
        spork ~ holdDetector();
    }

    fun void incoming() {
        int p[NUM_INPUTS];

        while (true) {
            oin => now;

            while (oin.recv(msg)) {
                for (0 => int i; i < NUM_INPUTS; i++)
                    msg.getInt(i) => p[i];
                setParams(p);
            }
        }
    }

    // only the first NUM_PARAMS values are used; the rest are ignored
    fun void setParams(int newParams[]) {
        if (newParams.size() < NUM_PARAMS)
            return;
        for (0 => int i; i < NUM_PARAMS; i++)
            newParams[i] => params[i];
    }

    fun void holdDetector() {
        while (true) {
            for (0 => int i; i < NUM_PARAMS; i++) {
                if (params[i] == 2) {
                    // start hold timer on rising edge
                    if (lastParams[i] != 2) {
                        now => heldSince[i];
                        1 => holdArmed[i];
                        0 => holdFired[i];
                    }

                    // trigger only after holdDur of continuous hold at value 2
                    if (holdArmed[i] && !holdFired[i] && (now - heldSince[i]) >= holdDur &&
                        (now - lastTriggerTime[i]) > triggerColdTime) {
                        i => triggerIdx;
                        onTrigger.broadcast();
                        now => lastTriggerTime[i];
                        1 => holdFired[i];
                    }
                } else {
                    0 => holdArmed[i];
                    0 => holdFired[i];
                }

                params[i] => lastParams[i];
            }

            10::ms => now;
        }
    }
}
