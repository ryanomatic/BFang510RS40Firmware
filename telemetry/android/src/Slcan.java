package io.ride.rh02;

import java.util.Locale;

final class Slcan {
    interface Sink { void frame(String id, String row); }
    private final StringBuilder line = new StringBuilder();
    private boolean overflow;
    int malformed;
    Telemetry telemetry;
    void accept(byte[] data, int count, long ns, Sink sink) {
        for (int i=0; i<count; i++) {
            int c=data[i]&255;
            if(c==7) throw new IllegalStateException("RH02 reported a command error");
            if(c==13) {
                String raw=line.toString();
                line.setLength(0);
                if(overflow) malformed++;
                else if(!raw.isEmpty()) parse(raw,ns,sink);
                overflow=false;
            } else if(line.length()<40) line.append((char)c);
            else overflow=true;
        }
    }
    private void parse(String s,long ns,Sink sink) {
        if(s.startsWith("#")) throw new IllegalStateException("Adapter status "+s);
        char kind=s.charAt(0);
        int end=Character.isUpperCase(kind)?9:4;
        if("tTrR".indexOf(kind)<0 || s.length()<=end) { malformed++; return; }
        for(int i=1;i<s.length();i++) if(Character.digit(s.charAt(i),16)<0) { malformed++; return; }
        int dlc=Character.digit(s.charAt(end),16);
        String id=s.substring(1,end).toUpperCase(Locale.ROOT);
        int bytes=kind=='r'||kind=='R'?0:dlc;
        if(dlc>8 || Long.parseLong(id,16)>(end==9?0x1fffffff:0x7ff) || s.length()!=end+1+2*bytes) {
            malformed++; return;
        }
        if (kind=='T' && telemetry!=null) telemetry.update(ns/1000000,id,s.substring(end+1));
        sink.frame(id,ns+",CAN,"+kind+","+id+","+dlc+","+s.substring(end+1)+",,,");
    }
}
