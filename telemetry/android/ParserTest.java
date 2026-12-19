package io.ride.rh02;

import java.util.*;
import java.nio.charset.StandardCharsets;

public class ParserTest {
    static void check(boolean condition) {
        if (!condition) throw new AssertionError();
    }
    public static void main(String[] args) {
        byte[] input="T123456782AABB\rt1231ff\rR000000008\rt0000\r".getBytes(StandardCharsets.US_ASCII);
        for(int size=1;size<=input.length;size++){
            Slcan s=new Slcan();
            List<String> rows=new ArrayList<>();
            for(int i=0;i<input.length;i+=size){
                byte[] part=Arrays.copyOfRange(input,i,Math.min(input.length,i+size));
                s.accept(part,part.length,123,(id,row)->rows.add(row));
            }
            check(rows.equals(Arrays.asList("123,CAN,T,12345678,2,AABB,,,","123,CAN,t,123,1,ff,,,",
                "123,CAN,R,00000000,8,,,,","123,CAN,t,000,0,,,,")));
            check(s.malformed==0);
        }
        Slcan p=new Slcan();
        byte[] bad="t8000\rTFFFFFFFF0\rt1231GZ\rt1239\rt12321F\runknown\r".getBytes(StandardCharsets.US_ASCII);
        p.accept(bad,bad.length,0,(id,row)->check(false));
        check(p.malformed==6);
        try {
            p.accept(new byte[]{7},1,0,(id,row)->check(false));
            throw new AssertionError();
        } catch(IllegalStateException ok){}
        System.out.println("Classic CAN parser passed every chunk size, invalid frames and BEL.");
    }
}
