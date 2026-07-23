//----------------------------------------------------------------------------
// name: oscToWek.ck
// desc: relay VisionOSC hand messages to Wekinator
//
// get VisionOSC here (and also see the OSC message it sends)
//     https://github.com/LingDong-/VisionOSC/releases/tag/v0.0.1
//
// author: Michelle Chen
// date: Spring 2026

// How to:
// Vision Osc is to be opened first, its Port adjusted to 9527. Then the Chuck file can be run.
// Also must click Apply OSC in Vision OSC to trigger messages streaming down
// This is the OSC-IN file. When using in conjunction with the OSC-OUT file, run as chuck oscin.ck
// oscout.ck


// Command: Chuck oscToWek.ck oscBack-Classification.ck
//----------------------------------------------------------------------------

// Use a combination of mouth + hand locations

// First start with experimenting hand position

// 129 input values for Wek


// our OSC receiver (from VisionOSC)
OscIn oin;
// incoming port (from VisionOSC)
9527 => oin.port;
// our OSC message shuttle
OscMsg msg;
// listen for hand message
oin.addAddress("/hands/arr");

// destination host name
"localhost" => string hostname;
// destination port number: 6448 is Wekinator default
6448 => int port;
// our OSC sender (to Wekinator)
OscOut xmit;
// aim the transmitter at destination
xmit.dest(hostname, port);

// second destination: relay the same raw hand values directly to main.ck
"localhost" => string mainHostname;
6452 => int mainPort;
OscOut mainXmit;
mainXmit.dest(mainHostname, mainPort);

// hand parameters
// 1 + 64 + 64 = 129 input values for Wek
float HAND_1ST_0;
float HAND_1ST_1;
float HAND_1ST_2;
float HAND_1ST_3;
float HAND_1ST_4;
float HAND_1ST_5;
float HAND_1ST_6;
float HAND_1ST_7;
float HAND_1ST_8;
float HAND_1ST_9;
float HAND_1ST_10;
float HAND_1ST_11;
float HAND_1ST_12;
float HAND_1ST_13;
float HAND_1ST_14;
float HAND_1ST_15;
float HAND_1ST_16;
float HAND_1ST_17;
float HAND_1ST_18;
float HAND_1ST_19;
float HAND_1ST_20;
float HAND_1ST_21;
float HAND_1ST_22;
float HAND_1ST_23;
float HAND_1ST_24;
float HAND_1ST_25;
float HAND_1ST_26;
float HAND_1ST_27;
float HAND_1ST_28;
float HAND_1ST_29;
float HAND_1ST_30;
float HAND_1ST_31;
float HAND_1ST_32;
float HAND_1ST_33;
float HAND_1ST_34;
float HAND_1ST_35;
float HAND_1ST_36;
float HAND_1ST_37;
float HAND_1ST_38;
float HAND_1ST_39;
float HAND_1ST_40;
float HAND_1ST_41;
float HAND_1ST_42;
float HAND_1ST_43;
float HAND_1ST_44;
float HAND_1ST_45;
float HAND_1ST_46;
float HAND_1ST_47;
float HAND_1ST_48;
float HAND_1ST_49;
float HAND_1ST_50;
float HAND_1ST_51;
float HAND_1ST_52;
float HAND_1ST_53;
float HAND_1ST_54;
float HAND_1ST_55;
float HAND_1ST_56;
float HAND_1ST_57;
float HAND_1ST_58;
float HAND_1ST_59;
float HAND_1ST_60;
float HAND_1ST_61;
float HAND_1ST_62;
float HAND_1ST_63;
float HAND_2ND_0;
float HAND_2ND_1;
float HAND_2ND_2;
float HAND_2ND_3;
float HAND_2ND_4;
float HAND_2ND_5;
float HAND_2ND_6;
float HAND_2ND_7;
float HAND_2ND_8;
float HAND_2ND_9;
float HAND_2ND_10;
float HAND_2ND_11;
float HAND_2ND_12;
float HAND_2ND_13;
float HAND_2ND_14;
float HAND_2ND_15;
float HAND_2ND_16;
float HAND_2ND_17;
float HAND_2ND_18;
float HAND_2ND_19;
float HAND_2ND_20;
float HAND_2ND_21;
float HAND_2ND_22;
float HAND_2ND_23;
float HAND_2ND_24;
float HAND_2ND_25;
float HAND_2ND_26;
float HAND_2ND_27;
float HAND_2ND_28;
float HAND_2ND_29;
float HAND_2ND_30;
float HAND_2ND_31;
float HAND_2ND_32;
float HAND_2ND_33;
float HAND_2ND_34;
float HAND_2ND_35;
float HAND_2ND_36;
float HAND_2ND_37;
float HAND_2ND_38;
float HAND_2ND_39;
float HAND_2ND_40;
float HAND_2ND_41;
float HAND_2ND_42;
float HAND_2ND_43;
float HAND_2ND_44;
float HAND_2ND_45;
float HAND_2ND_46;
float HAND_2ND_47;
float HAND_2ND_48;
float HAND_2ND_49;
float HAND_2ND_50;
float HAND_2ND_51;
float HAND_2ND_52;
float HAND_2ND_53;
float HAND_2ND_54;
float HAND_2ND_55;
float HAND_2ND_56;
float HAND_2ND_57;
float HAND_2ND_58;
float HAND_2ND_59;
float HAND_2ND_60;
float HAND_2ND_61;
float HAND_2ND_62;
float HAND_2ND_63;
int HAND_COUNT;
int FRAME_WIDTH; // camera frame dimensions, needed to normalize landmark x/y
int FRAME_HEIGHT;

// print
cherr <= "listening for messages on port " <= oin.port() <= "..." <= IO.newline();

// spork the listener
spork ~ incoming();

// main shred loop
while (true) {
    // can do things here at a different rate
    // for now, do nothing

    // advance time
    1::second => now;
}

// listener for getting OSC messages from Vision OSC
fun void incoming() {
    // infinite event loop
    while (true) {
        // wait for event to arrive
        oin => now;

        // grab the next message from the queue.
        while (oin.recv(msg)) {
            // print message type
            cherr <= "RECEIVED: \"" <= msg.address <= "\": ";
            // print arguments
            printArgs(msg);

            // handle message
            if (msg.address == "/hands/arr") {
                // save
                msg.getInt(0) => FRAME_WIDTH;
                msg.getInt(1) => FRAME_HEIGHT;
                msg.getInt(2) => HAND_COUNT;
                msg.getFloat(3) => HAND_1ST_0;
                msg.getFloat(4) => HAND_1ST_1;
                msg.getFloat(5) => HAND_1ST_2;
                msg.getFloat(6) => HAND_1ST_3;
                msg.getFloat(7) => HAND_1ST_4;
                msg.getFloat(8) => HAND_1ST_5;
                msg.getFloat(9) => HAND_1ST_6;
                msg.getFloat(10) => HAND_1ST_7;
                msg.getFloat(11) => HAND_1ST_8;
                msg.getFloat(12) => HAND_1ST_9;
                msg.getFloat(13) => HAND_1ST_10;
                msg.getFloat(14) => HAND_1ST_11;
                msg.getFloat(15) => HAND_1ST_12;
                msg.getFloat(16) => HAND_1ST_13;
                msg.getFloat(17) => HAND_1ST_14;
                msg.getFloat(18) => HAND_1ST_15;
                msg.getFloat(19) => HAND_1ST_16;
                msg.getFloat(20) => HAND_1ST_17;
                msg.getFloat(21) => HAND_1ST_18;
                msg.getFloat(22) => HAND_1ST_19;
                msg.getFloat(23) => HAND_1ST_20;
                msg.getFloat(24) => HAND_1ST_21;
                msg.getFloat(25) => HAND_1ST_22;
                msg.getFloat(26) => HAND_1ST_23;
                msg.getFloat(27) => HAND_1ST_24;
                msg.getFloat(28) => HAND_1ST_25;
                msg.getFloat(29) => HAND_1ST_26;
                msg.getFloat(30) => HAND_1ST_27;
                msg.getFloat(31) => HAND_1ST_28;
                msg.getFloat(32) => HAND_1ST_29;
                msg.getFloat(33) => HAND_1ST_30;
                msg.getFloat(34) => HAND_1ST_31;
                msg.getFloat(35) => HAND_1ST_32;
                msg.getFloat(36) => HAND_1ST_33;
                msg.getFloat(37) => HAND_1ST_34;
                msg.getFloat(38) => HAND_1ST_35;
                msg.getFloat(39) => HAND_1ST_36;
                msg.getFloat(40) => HAND_1ST_37;
                msg.getFloat(41) => HAND_1ST_38;
                msg.getFloat(42) => HAND_1ST_39;
                msg.getFloat(43) => HAND_1ST_40;
                msg.getFloat(44) => HAND_1ST_41;
                msg.getFloat(45) => HAND_1ST_42;
                msg.getFloat(46) => HAND_1ST_43;
                msg.getFloat(47) => HAND_1ST_44;
                msg.getFloat(48) => HAND_1ST_45;
                msg.getFloat(49) => HAND_1ST_46;
                msg.getFloat(50) => HAND_1ST_47;
                msg.getFloat(51) => HAND_1ST_48;
                msg.getFloat(52) => HAND_1ST_49;
                msg.getFloat(53) => HAND_1ST_50;
                msg.getFloat(54) => HAND_1ST_51;
                msg.getFloat(55) => HAND_1ST_52;
                msg.getFloat(56) => HAND_1ST_53;
                msg.getFloat(57) => HAND_1ST_54;
                msg.getFloat(58) => HAND_1ST_55;
                msg.getFloat(59) => HAND_1ST_56;
                msg.getFloat(60) => HAND_1ST_57;
                msg.getFloat(61) => HAND_1ST_58;
                msg.getFloat(62) => HAND_1ST_59;
                msg.getFloat(63) => HAND_1ST_60;
                msg.getFloat(64) => HAND_1ST_61;
                msg.getFloat(65) => HAND_1ST_62;
                msg.getFloat(66) => HAND_1ST_63;
                msg.getFloat(67) => HAND_2ND_0;
                msg.getFloat(68) => HAND_2ND_1;
                msg.getFloat(69) => HAND_2ND_2;
                msg.getFloat(70) => HAND_2ND_3;
                msg.getFloat(71) => HAND_2ND_4;
                msg.getFloat(72) => HAND_2ND_5;
                msg.getFloat(73) => HAND_2ND_6;
                msg.getFloat(74) => HAND_2ND_7;
                msg.getFloat(75) => HAND_2ND_8;
                msg.getFloat(76) => HAND_2ND_9;
                msg.getFloat(77) => HAND_2ND_10;
                msg.getFloat(78) => HAND_2ND_11;
                msg.getFloat(79) => HAND_2ND_12;
                msg.getFloat(80) => HAND_2ND_13;
                msg.getFloat(81) => HAND_2ND_14;
                msg.getFloat(82) => HAND_2ND_15;
                msg.getFloat(83) => HAND_2ND_16;
                msg.getFloat(84) => HAND_2ND_17;
                msg.getFloat(85) => HAND_2ND_18;
                msg.getFloat(86) => HAND_2ND_19;
                msg.getFloat(87) => HAND_2ND_20;
                msg.getFloat(88) => HAND_2ND_21;
                msg.getFloat(89) => HAND_2ND_22;
                msg.getFloat(90) => HAND_2ND_23;
                msg.getFloat(91) => HAND_2ND_24;
                msg.getFloat(92) => HAND_2ND_25;
                msg.getFloat(93) => HAND_2ND_26;
                msg.getFloat(94) => HAND_2ND_27;
                msg.getFloat(95) => HAND_2ND_28;
                msg.getFloat(96) => HAND_2ND_29;
                msg.getFloat(97) => HAND_2ND_30;
                msg.getFloat(98) => HAND_2ND_31;
                msg.getFloat(99) => HAND_2ND_32;
                msg.getFloat(100) => HAND_2ND_33;
                msg.getFloat(101) => HAND_2ND_34;
                msg.getFloat(102) => HAND_2ND_35;
                msg.getFloat(103) => HAND_2ND_36;
                msg.getFloat(104) => HAND_2ND_37;
                msg.getFloat(105) => HAND_2ND_38;
                msg.getFloat(106) => HAND_2ND_39;
                msg.getFloat(107) => HAND_2ND_40;
                msg.getFloat(108) => HAND_2ND_41;
                msg.getFloat(109) => HAND_2ND_42;
                msg.getFloat(110) => HAND_2ND_43;
                msg.getFloat(111) => HAND_2ND_44;
                msg.getFloat(112) => HAND_2ND_45;
                msg.getFloat(113) => HAND_2ND_46;
                msg.getFloat(114) => HAND_2ND_47;
                msg.getFloat(115) => HAND_2ND_48;
                msg.getFloat(116) => HAND_2ND_49;
                msg.getFloat(117) => HAND_2ND_50;
                msg.getFloat(118) => HAND_2ND_51;
                msg.getFloat(119) => HAND_2ND_52;
                msg.getFloat(120) => HAND_2ND_53;
                msg.getFloat(121) => HAND_2ND_54;
                msg.getFloat(122) => HAND_2ND_55;
                msg.getFloat(123) => HAND_2ND_56;
                msg.getFloat(124) => HAND_2ND_57;
                msg.getFloat(125) => HAND_2ND_58;
                msg.getFloat(126) => HAND_2ND_59;
                msg.getFloat(127) => HAND_2ND_60;
                msg.getFloat(128) => HAND_2ND_61;
                msg.getFloat(129) => HAND_2ND_62;
                msg.getFloat(130) => HAND_2ND_63;
            }
        }

        // reformat and relay message to Wekinator
        send2wek();
        // also relay the raw values straight to main.ck
        sendToMain();
    }
}

// reformat and send to Wekinator
fun void send2wek() {
    // start the message...
    xmit.start("/wek/inputs");

    // print
    cherr <= "  *** SENDING: \"/wek/inputs/\": " <= HAND_1ST_0 <= " " <= HAND_1ST_1 <= " " <=
        HAND_1ST_2 <= " " <= HAND_1ST_3 <= " " <= HAND_1ST_4 <= " " <= HAND_1ST_5 <= " " <=
        HAND_1ST_6 <= " " <= HAND_1ST_7 <= " " <= HAND_1ST_8 <= " " <= HAND_1ST_9 <= " " <=
        HAND_1ST_10 <= " " <= HAND_1ST_11 <= " " <= HAND_1ST_12 <= " " <= HAND_1ST_13 <= " " <=
        HAND_1ST_14 <= " " <= HAND_1ST_15 <= " " <= HAND_1ST_16 <= " " <= HAND_1ST_17 <= " " <=
        HAND_1ST_18 <= " " <= HAND_1ST_19 <= " " <= HAND_1ST_20 <= " " <= HAND_1ST_21 <= " " <=
        HAND_1ST_22 <= " " <= HAND_1ST_23 <= " " <= HAND_1ST_24 <= " " <= HAND_1ST_25 <= " " <=
        HAND_1ST_26 <= " " <= HAND_1ST_27 <= " " <= HAND_1ST_28 <= " " <= HAND_1ST_29 <= " " <=
        HAND_1ST_30 <= " " <= HAND_1ST_31 <= " " <= HAND_1ST_32 <= " " <= HAND_1ST_33 <= " " <=
        HAND_1ST_34 <= " " <= HAND_1ST_35 <= " " <= HAND_1ST_36 <= " " <= HAND_1ST_37 <= " " <=
        HAND_1ST_38 <= " " <= HAND_1ST_39 <= " " <= HAND_1ST_40 <= " " <= HAND_1ST_41 <= " " <=
        HAND_1ST_42 <= " " <= HAND_1ST_43 <= " " <= HAND_1ST_44 <= " " <= HAND_1ST_45 <= " " <=
        HAND_1ST_46 <= " " <= HAND_1ST_47 <= " " <= HAND_1ST_48 <= " " <= HAND_1ST_49 <= " " <=
        HAND_1ST_50 <= " " <= HAND_1ST_51 <= " " <= HAND_1ST_52 <= " " <= HAND_1ST_53 <= " " <=
        HAND_1ST_54 <= " " <= HAND_1ST_55 <= " " <= HAND_1ST_56 <= " " <= HAND_1ST_57 <= " " <=
        HAND_1ST_58 <= " " <= HAND_1ST_59 <= " " <= HAND_1ST_60 <= " " <= HAND_1ST_61 <= " " <=
        HAND_1ST_62 <= " " <= HAND_1ST_63 <= " " <= HAND_2ND_0 <= " " <= HAND_2ND_1 <= " " <=
        HAND_2ND_2 <= " " <= HAND_2ND_3 <= " " <= HAND_2ND_4 <= " " <= HAND_2ND_5 <= " " <=
        HAND_2ND_6 <= " " <= HAND_2ND_7 <= " " <= HAND_2ND_8 <= " " <= HAND_2ND_9 <= " " <=
        HAND_2ND_10 <= " " <= HAND_2ND_11 <= " " <= HAND_2ND_12 <= " " <= HAND_2ND_13 <= " " <=
        HAND_2ND_14 <= " " <= HAND_2ND_15 <= " " <= HAND_2ND_16 <= " " <= HAND_2ND_17 <= " " <=
        HAND_2ND_18 <= " " <= HAND_2ND_19 <= " " <= HAND_2ND_20 <= " " <= HAND_2ND_21 <= " " <=
        HAND_2ND_22 <= " " <= HAND_2ND_23 <= " " <= HAND_2ND_24 <= " " <= HAND_2ND_25 <= " " <=
        HAND_2ND_26 <= " " <= HAND_2ND_27 <= " " <= HAND_2ND_28 <= " " <= HAND_2ND_29 <= " " <=
        HAND_2ND_30 <= " " <= HAND_2ND_31 <= " " <= HAND_2ND_32 <= " " <= HAND_2ND_33 <= " " <=
        HAND_2ND_34 <= " " <= HAND_2ND_35 <= " " <= HAND_2ND_36 <= " " <= HAND_2ND_37 <= " " <=
        HAND_2ND_38 <= " " <= HAND_2ND_39 <= " " <= HAND_2ND_40 <= " " <= HAND_2ND_41 <= " " <=
        HAND_2ND_42 <= " " <= HAND_2ND_43 <= " " <= HAND_2ND_44 <= " " <= HAND_2ND_45 <= " " <=
        HAND_2ND_46 <= " " <= HAND_2ND_47 <= " " <= HAND_2ND_48 <= " " <= HAND_2ND_49 <= " " <=
        HAND_2ND_50 <= " " <= HAND_2ND_51 <= " " <= HAND_2ND_52 <= " " <= HAND_2ND_53 <= " " <=
        HAND_2ND_54 <= " " <= HAND_2ND_55 <= " " <= HAND_2ND_56 <= " " <= HAND_2ND_57 <= " " <=
        HAND_2ND_58 <= " " <= HAND_2ND_59 <= " " <= HAND_2ND_60 <= " " <= HAND_2ND_61 <= " " <=
        HAND_2ND_62 <= " " <= HAND_2ND_63 <= " " <= HAND_COUNT <= IO.newline();

    // add each for sending
    HAND_1ST_0 => xmit.add;
    HAND_1ST_1 => xmit.add;
    HAND_1ST_2 => xmit.add;
    HAND_1ST_3 => xmit.add;
    HAND_1ST_4 => xmit.add;
    HAND_1ST_5 => xmit.add;
    HAND_1ST_6 => xmit.add;
    HAND_1ST_7 => xmit.add;
    HAND_1ST_8 => xmit.add;
    HAND_1ST_9 => xmit.add;
    HAND_1ST_10 => xmit.add;
    HAND_1ST_11 => xmit.add;
    HAND_1ST_12 => xmit.add;
    HAND_1ST_13 => xmit.add;
    HAND_1ST_14 => xmit.add;
    HAND_1ST_15 => xmit.add;
    HAND_1ST_16 => xmit.add;
    HAND_1ST_17 => xmit.add;
    HAND_1ST_18 => xmit.add;
    HAND_1ST_19 => xmit.add;
    HAND_1ST_20 => xmit.add;
    HAND_1ST_21 => xmit.add;
    HAND_1ST_22 => xmit.add;
    HAND_1ST_23 => xmit.add;
    HAND_1ST_24 => xmit.add;
    HAND_1ST_25 => xmit.add;
    HAND_1ST_26 => xmit.add;
    HAND_1ST_27 => xmit.add;
    HAND_1ST_28 => xmit.add;
    HAND_1ST_29 => xmit.add;
    HAND_1ST_30 => xmit.add;
    HAND_1ST_31 => xmit.add;
    HAND_1ST_32 => xmit.add;
    HAND_1ST_33 => xmit.add;
    HAND_1ST_34 => xmit.add;
    HAND_1ST_35 => xmit.add;
    HAND_1ST_36 => xmit.add;
    HAND_1ST_37 => xmit.add;
    HAND_1ST_38 => xmit.add;
    HAND_1ST_39 => xmit.add;
    HAND_1ST_40 => xmit.add;
    HAND_1ST_41 => xmit.add;
    HAND_1ST_42 => xmit.add;
    HAND_1ST_43 => xmit.add;
    HAND_1ST_44 => xmit.add;
    HAND_1ST_45 => xmit.add;
    HAND_1ST_46 => xmit.add;
    HAND_1ST_47 => xmit.add;
    HAND_1ST_48 => xmit.add;
    HAND_1ST_49 => xmit.add;
    HAND_1ST_50 => xmit.add;
    HAND_1ST_51 => xmit.add;
    HAND_1ST_52 => xmit.add;
    HAND_1ST_53 => xmit.add;
    HAND_1ST_54 => xmit.add;
    HAND_1ST_55 => xmit.add;
    HAND_1ST_56 => xmit.add;
    HAND_1ST_57 => xmit.add;
    HAND_1ST_58 => xmit.add;
    HAND_1ST_59 => xmit.add;
    HAND_1ST_60 => xmit.add;
    HAND_1ST_61 => xmit.add;
    HAND_1ST_62 => xmit.add;
    HAND_1ST_63 => xmit.add;
    HAND_2ND_0 => xmit.add;
    HAND_2ND_1 => xmit.add;
    HAND_2ND_2 => xmit.add;
    HAND_2ND_3 => xmit.add;
    HAND_2ND_4 => xmit.add;
    HAND_2ND_5 => xmit.add;
    HAND_2ND_6 => xmit.add;
    HAND_2ND_7 => xmit.add;
    HAND_2ND_8 => xmit.add;
    HAND_2ND_9 => xmit.add;
    HAND_2ND_10 => xmit.add;
    HAND_2ND_11 => xmit.add;
    HAND_2ND_12 => xmit.add;
    HAND_2ND_13 => xmit.add;
    HAND_2ND_14 => xmit.add;
    HAND_2ND_15 => xmit.add;
    HAND_2ND_16 => xmit.add;
    HAND_2ND_17 => xmit.add;
    HAND_2ND_18 => xmit.add;
    HAND_2ND_19 => xmit.add;
    HAND_2ND_20 => xmit.add;
    HAND_2ND_21 => xmit.add;
    HAND_2ND_22 => xmit.add;
    HAND_2ND_23 => xmit.add;
    HAND_2ND_24 => xmit.add;
    HAND_2ND_25 => xmit.add;
    HAND_2ND_26 => xmit.add;
    HAND_2ND_27 => xmit.add;
    HAND_2ND_28 => xmit.add;
    HAND_2ND_29 => xmit.add;
    HAND_2ND_30 => xmit.add;
    HAND_2ND_31 => xmit.add;
    HAND_2ND_32 => xmit.add;
    HAND_2ND_33 => xmit.add;
    HAND_2ND_34 => xmit.add;
    HAND_2ND_35 => xmit.add;
    HAND_2ND_36 => xmit.add;
    HAND_2ND_37 => xmit.add;
    HAND_2ND_38 => xmit.add;
    HAND_2ND_39 => xmit.add;
    HAND_2ND_40 => xmit.add;
    HAND_2ND_41 => xmit.add;
    HAND_2ND_42 => xmit.add;
    HAND_2ND_43 => xmit.add;
    HAND_2ND_44 => xmit.add;
    HAND_2ND_45 => xmit.add;
    HAND_2ND_46 => xmit.add;
    HAND_2ND_47 => xmit.add;
    HAND_2ND_48 => xmit.add;
    HAND_2ND_49 => xmit.add;
    HAND_2ND_50 => xmit.add;
    HAND_2ND_51 => xmit.add;
    HAND_2ND_52 => xmit.add;
    HAND_2ND_53 => xmit.add;
    HAND_2ND_54 => xmit.add;
    HAND_2ND_55 => xmit.add;
    HAND_2ND_56 => xmit.add;
    HAND_2ND_57 => xmit.add;
    HAND_2ND_58 => xmit.add;
    HAND_2ND_59 => xmit.add;
    HAND_2ND_60 => xmit.add;
    HAND_2ND_61 => xmit.add;
    HAND_2ND_62 => xmit.add;
    HAND_2ND_63 => xmit.add;
    HAND_COUNT => xmit.add;

    // send it
    xmit.send();
}

// relay the same 129 raw hand values directly to main.ck
fun void sendToMain() {
    // start the message...
    mainXmit.start("/hands/raw");

    HAND_1ST_0 => mainXmit.add;
    HAND_1ST_1 => mainXmit.add;
    HAND_1ST_2 => mainXmit.add;
    HAND_1ST_3 => mainXmit.add;
    HAND_1ST_4 => mainXmit.add;
    HAND_1ST_5 => mainXmit.add;
    HAND_1ST_6 => mainXmit.add;
    HAND_1ST_7 => mainXmit.add;
    HAND_1ST_8 => mainXmit.add;
    HAND_1ST_9 => mainXmit.add;
    HAND_1ST_10 => mainXmit.add;
    HAND_1ST_11 => mainXmit.add;
    HAND_1ST_12 => mainXmit.add;
    HAND_1ST_13 => mainXmit.add;
    HAND_1ST_14 => mainXmit.add;
    HAND_1ST_15 => mainXmit.add;
    HAND_1ST_16 => mainXmit.add;
    HAND_1ST_17 => mainXmit.add;
    HAND_1ST_18 => mainXmit.add;
    HAND_1ST_19 => mainXmit.add;
    HAND_1ST_20 => mainXmit.add;
    HAND_1ST_21 => mainXmit.add;
    HAND_1ST_22 => mainXmit.add;
    HAND_1ST_23 => mainXmit.add;
    HAND_1ST_24 => mainXmit.add;
    HAND_1ST_25 => mainXmit.add;
    HAND_1ST_26 => mainXmit.add;
    HAND_1ST_27 => mainXmit.add;
    HAND_1ST_28 => mainXmit.add;
    HAND_1ST_29 => mainXmit.add;
    HAND_1ST_30 => mainXmit.add;
    HAND_1ST_31 => mainXmit.add;
    HAND_1ST_32 => mainXmit.add;
    HAND_1ST_33 => mainXmit.add;
    HAND_1ST_34 => mainXmit.add;
    HAND_1ST_35 => mainXmit.add;
    HAND_1ST_36 => mainXmit.add;
    HAND_1ST_37 => mainXmit.add;
    HAND_1ST_38 => mainXmit.add;
    HAND_1ST_39 => mainXmit.add;
    HAND_1ST_40 => mainXmit.add;
    HAND_1ST_41 => mainXmit.add;
    HAND_1ST_42 => mainXmit.add;
    HAND_1ST_43 => mainXmit.add;
    HAND_1ST_44 => mainXmit.add;
    HAND_1ST_45 => mainXmit.add;
    HAND_1ST_46 => mainXmit.add;
    HAND_1ST_47 => mainXmit.add;
    HAND_1ST_48 => mainXmit.add;
    HAND_1ST_49 => mainXmit.add;
    HAND_1ST_50 => mainXmit.add;
    HAND_1ST_51 => mainXmit.add;
    HAND_1ST_52 => mainXmit.add;
    HAND_1ST_53 => mainXmit.add;
    HAND_1ST_54 => mainXmit.add;
    HAND_1ST_55 => mainXmit.add;
    HAND_1ST_56 => mainXmit.add;
    HAND_1ST_57 => mainXmit.add;
    HAND_1ST_58 => mainXmit.add;
    HAND_1ST_59 => mainXmit.add;
    HAND_1ST_60 => mainXmit.add;
    HAND_1ST_61 => mainXmit.add;
    HAND_1ST_62 => mainXmit.add;
    HAND_1ST_63 => mainXmit.add;
    HAND_2ND_0 => mainXmit.add;
    HAND_2ND_1 => mainXmit.add;
    HAND_2ND_2 => mainXmit.add;
    HAND_2ND_3 => mainXmit.add;
    HAND_2ND_4 => mainXmit.add;
    HAND_2ND_5 => mainXmit.add;
    HAND_2ND_6 => mainXmit.add;
    HAND_2ND_7 => mainXmit.add;
    HAND_2ND_8 => mainXmit.add;
    HAND_2ND_9 => mainXmit.add;
    HAND_2ND_10 => mainXmit.add;
    HAND_2ND_11 => mainXmit.add;
    HAND_2ND_12 => mainXmit.add;
    HAND_2ND_13 => mainXmit.add;
    HAND_2ND_14 => mainXmit.add;
    HAND_2ND_15 => mainXmit.add;
    HAND_2ND_16 => mainXmit.add;
    HAND_2ND_17 => mainXmit.add;
    HAND_2ND_18 => mainXmit.add;
    HAND_2ND_19 => mainXmit.add;
    HAND_2ND_20 => mainXmit.add;
    HAND_2ND_21 => mainXmit.add;
    HAND_2ND_22 => mainXmit.add;
    HAND_2ND_23 => mainXmit.add;
    HAND_2ND_24 => mainXmit.add;
    HAND_2ND_25 => mainXmit.add;
    HAND_2ND_26 => mainXmit.add;
    HAND_2ND_27 => mainXmit.add;
    HAND_2ND_28 => mainXmit.add;
    HAND_2ND_29 => mainXmit.add;
    HAND_2ND_30 => mainXmit.add;
    HAND_2ND_31 => mainXmit.add;
    HAND_2ND_32 => mainXmit.add;
    HAND_2ND_33 => mainXmit.add;
    HAND_2ND_34 => mainXmit.add;
    HAND_2ND_35 => mainXmit.add;
    HAND_2ND_36 => mainXmit.add;
    HAND_2ND_37 => mainXmit.add;
    HAND_2ND_38 => mainXmit.add;
    HAND_2ND_39 => mainXmit.add;
    HAND_2ND_40 => mainXmit.add;
    HAND_2ND_41 => mainXmit.add;
    HAND_2ND_42 => mainXmit.add;
    HAND_2ND_43 => mainXmit.add;
    HAND_2ND_44 => mainXmit.add;
    HAND_2ND_45 => mainXmit.add;
    HAND_2ND_46 => mainXmit.add;
    HAND_2ND_47 => mainXmit.add;
    HAND_2ND_48 => mainXmit.add;
    HAND_2ND_49 => mainXmit.add;
    HAND_2ND_50 => mainXmit.add;
    HAND_2ND_51 => mainXmit.add;
    HAND_2ND_52 => mainXmit.add;
    HAND_2ND_53 => mainXmit.add;
    HAND_2ND_54 => mainXmit.add;
    HAND_2ND_55 => mainXmit.add;
    HAND_2ND_56 => mainXmit.add;
    HAND_2ND_57 => mainXmit.add;
    HAND_2ND_58 => mainXmit.add;
    HAND_2ND_59 => mainXmit.add;
    HAND_2ND_60 => mainXmit.add;
    HAND_2ND_61 => mainXmit.add;
    HAND_2ND_62 => mainXmit.add;
    HAND_2ND_63 => mainXmit.add;
    HAND_COUNT => mainXmit.add;
    FRAME_WIDTH => mainXmit.add;
    FRAME_HEIGHT => mainXmit.add;

    // send it
    mainXmit.send();
}

// print argument
fun void printArgs(OscMsg msg) {
    // iterate over
    for (int i; i < msg.numArgs(); i++) {
        if (msg.typetag.charAt(i) == 'f') // float
        {
            cherr <= msg.getFloat(i) <= " ";
        } else if (msg.typetag.charAt(i) == 'i') // int
        {
            cherr <= msg.getInt(i) <= " ";
        } else if (msg.typetag.charAt(i) == 's') // string
        {
            cherr <= msg.getString(i) <= " ";
        }
    }

    // new line
    cherr <= IO.newline();
}
