package io.ride.rh02;

import java.util.Locale;

/** Feed only complete extended data frames. Times are USB receipt times. */
final class Telemetry {
    private long modeAt, driveAt, pedalAt;
    private String mode, drive, pedal;

    private static int le(String data,int offset) {
        return Integer.parseInt(data.substring(offset+2,offset+4)+data.substring(offset,offset+2),16);
    }
    private static String level(int code) {
        switch(code) {
            case 0: return "Off";
            case 11: return "1";
            case 13: return "2";
            case 21: return "3";
            case 23: return "4";
            case 3: return "5";
            case 6: return "Walk?";
            default: return String.format(Locale.US,"0x%02X",code);
        }
    }
    synchronized void reset() { mode=drive=pedal=null; }

    synchronized void update(long ms,String id,String data) {
        if(id.equals("03106300") && data.length()==8) {
            int code=Integer.parseInt(data.substring(2,4),16);
            mode=data.startsWith("05")?level(code):String.format(Locale.US,"0x%02X",code);
            modeAt=ms;
        } else if(id.equals("02F83201") && data.length()==16) {
            drive=String.format(Locale.US,"%.2f km/h     %.2f A     %.2f V",
                le(data,0)/100.,le(data,4)/100.,le(data,8)/100.);
            driveAt=ms;
        } else if(id.equals("02F83200") && data.length()==16) {
            pedal=String.format(Locale.US,"Torque raw %d     %d rpm",
                le(data,8),Integer.parseInt(data.substring(6,8),16));
            pedalAt=ms;
        }
    }
    synchronized String display(long now) {
        return "Assist   "+(mode!=null && now-modeAt<600?mode:"--")+
            "\n"+(drive!=null && now-driveAt<1000?drive:"-- km/h     -- A     -- V")+
            "\n"+(pedal!=null && now-pedalAt<3200?pedal:"Torque raw --     -- rpm");
    }
}
