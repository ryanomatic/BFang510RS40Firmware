package io.ride.rh02;

import java.io.*;
import java.nio.charset.StandardCharsets;

public class ReplayTest {
    public static void main(String[] args) throws Exception {
        Slcan parser=new Slcan();
        Telemetry dash=new Telemetry();
        parser.telemetry=dash;
        int[] received={0};
        long last=0;
        boolean high=false, idle=false, fifth=false;
        try(BufferedReader in=new BufferedReader(new FileReader(args[0]))){
            for(String line;(line=in.readLine())!=null;){
                String[] f=line.split(",",-1);
                if(!"CAN".equals(f[1])) continue;
                last=Long.parseLong(f[0]);
                byte[] raw=(f[2]+f[3]+f[4]+f[5]+"\r").getBytes(StandardCharsets.US_ASCII);
                parser.accept(raw,raw.length,last,(id,row)->{
                    if(!row.equals(lineCopy(f))) throw new AssertionError("raw frame changed");
                    received[0]++;
                });
                String view=dash.display(last/1000000);
                high|=view.contains("3.13 A");
                idle|=view.contains("Torque raw 750 ");
                fifth|=view.startsWith("Assist   5\n");
            }
        }
        if(received[0]!=13717 || parser.malformed!=0 || !high || !idle || !fifth ||
           !dash.display(last/1000000+4000).equals(new Telemetry().display(0)))
            throw new AssertionError("Alpha replay failed");
        System.out.println("Replayed "+received[0]+" frames. Verified values and stale-data clearing.");
    }
    static String lineCopy(String[] fields){return String.join(",",fields);}
}
