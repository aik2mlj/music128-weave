// relays VisionOSC hand landmark messages to Wekinator, and re-relays
// the same raw values to another local process (e.g. main.ck)
//
// get VisionOSC here (and also see the OSC message it sends):
//     https://github.com/LingDong-/VisionOSC/releases/tag/v0.0.1
// VisionOSC must be opened first with its port set to 9527, then
// "Apply OSC" clicked to start streaming.
//
// usage: @import "lib/oscToWek.ck"
//        OscToWek oscToWek;

public class OscToWek {
    // OSC receiver (from VisionOSC)
    OscIn oin;
    OscMsg msg;

    // OSC sender (to Wekinator)
    OscOut xmit;
    // OSC sender (relay raw hand values to another local process)
    OscOut mainXmit;

    // 1 + 64 + 64 = 129 input values for Wekinator
    float hand1[64];
    float hand2[64];
    int handCount;
    int frameWidth; // camera frame dimensions, needed to normalize landmark x/y
    int frameHeight;

    // print every relayed message (noisy; off by default)
    0 => int verbose;

    fun OscToWek() {
        // incoming port (from VisionOSC)
        9527 => oin.port;
        oin.addAddress("/hands/arr");

        // destination: Wekinator (6448 is Wekinator's default input port)
        xmit.dest("localhost", 6448);
        // destination: relay the same raw hand values directly to main.ck
        mainXmit.dest("localhost", 6452);

        <<< "OscToWek: listening for VisionOSC on port", oin.port() >>>;
        spork ~ incoming();
    }

    fun void incoming() {
        while (true) {
            oin => now;

            while (oin.recv(msg)) {
                if (msg.address == "/hands/arr") {
                    msg.getInt(0) => frameWidth;
                    msg.getInt(1) => frameHeight;
                    msg.getInt(2) => handCount;
                    for (0 => int i; i < 64; i++)
                        msg.getFloat(3 + i) => hand1[i];
                    for (0 => int i; i < 64; i++)
                        msg.getFloat(67 + i) => hand2[i];

                    if (verbose)
                        <<< "OscToWek: hands", handCount, "frame", frameWidth, frameHeight >>>;
                }
            }

            send2wek();
            sendToMain();
        }
    }

    // reformat and send to Wekinator
    fun void send2wek() {
        xmit.start("/wek/inputs");
        for (0 => int i; i < 64; i++)
            hand1[i] => xmit.add;
        for (0 => int i; i < 64; i++)
            hand2[i] => xmit.add;
        handCount => xmit.add;
        xmit.send();
    }

    // relay the same raw hand values directly to main.ck
    fun void sendToMain() {
        mainXmit.start("/hands/raw");
        for (0 => int i; i < 64; i++)
            hand1[i] => mainXmit.add;
        for (0 => int i; i < 64; i++)
            hand2[i] => mainXmit.add;
        handCount => mainXmit.add;
        frameWidth => mainXmit.add;
        frameHeight => mainXmit.add;
        mainXmit.send();
    }
}
