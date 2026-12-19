package io.ride.rh02;

import android.hardware.usb.*;
import android.os.SystemClock;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;

final class Rh02 implements AutoCloseable {
    static UsbDevice find(UsbManager m) {
        UsbDevice match=null;
        for(UsbDevice d:m.getDeviceList().values()) {
            if(d.getVendorId()==0x16d0 && d.getProductId()==0x117e) {
                if(match!=null) return null;
                match=d;
            }
        }
        return match;
    }
    private UsbDeviceConnection conn;
    private UsbEndpoint in,out;
    private boolean verified;
    private final byte[] buf=new byte[4096];
    private int n,pos;

    void open(UsbManager manager,UsbDevice device) throws IOException {
        UsbInterface ctrl=null, data=null;
        for(int i=0;i<device.getInterfaceCount();i++){
            UsbInterface f=device.getInterface(i);
            if(f.getInterfaceClass()==2) ctrl=f;
            if(f.getInterfaceClass()==10) data=f;
        }
        if(ctrl==null||data==null) throw new IOException("No CDC serial interface");
        for(int i=0;i<data.getEndpointCount();i++){
            UsbEndpoint e=data.getEndpoint(i);
            if(e.getType()!=UsbConstants.USB_ENDPOINT_XFER_BULK) continue;
            if(e.getDirection()==UsbConstants.USB_DIR_IN) in=e; else out=e;
        }
        conn=manager.openDevice(device);
        if(in==null||out==null||conn==null||!conn.claimInterface(ctrl,true)||!conn.claimInterface(data,true))
            throw new IOException("Cannot claim USB interface. Close other USB apps.");
        byte[] baud={0,(byte)194,1,0,0,0,8};
        if(conn.controlTransfer(0x21,32,0,ctrl.getId(),baud,7,1000)!=7)
            throw new IOException("USB line setup failed");
        conn.controlTransfer(0x21,34,3,ctrl.getId(),null,0,500);
        send("V");
        String info=reply();
        if(!Arrays.asList(info.split("\t")).containsAll(Arrays.asList("+Board: Jhoinrch","MCU: STM32G431","Slcan: 100")))
            throw new IOException("Unexpected firmware. RH02 SLCAN 100 required.");
        verified=true;
        send("C");
        SystemClock.sleep(60);
        pos=n=0;
        for(int i=0;i<4 && conn.bulkTransfer(in,buf,buf.length,30)>0;i++) {}
        for(String cmd:new String[]{"MF","S5","OS"}) {
            send(cmd);
            if(!reply().equals("#")) throw new IOException("RH02 rejected "+cmd);
        }
    }
    private void send(String value) throws IOException {
        byte[] bytes=(value+"\r").getBytes(StandardCharsets.US_ASCII);
        if(conn.bulkTransfer(out,bytes,bytes.length,500)!=bytes.length) throw new IOException("USB write failed");
    }
    private String reply() throws IOException {
        StringBuilder s=new StringBuilder();
        long deadline=SystemClock.elapsedRealtime()+1500;
        while(SystemClock.elapsedRealtime()<deadline && s.length()<1024) {
            if(pos>=n){ n=conn.bulkTransfer(in,buf,buf.length,150); pos=0; if(n<=0) continue; }
            char c=(char)buf[pos++];
            if(c==13) return s.toString();
            if(c==7) throw new IOException("RH02 rejected command");
            s.append(c);
        }
        throw new IOException("No USB acknowledgement");
    }
    int read(byte[] dst) {
        if(pos<n) {
            int len=n-pos;
            System.arraycopy(buf,pos,dst,0,len);
            pos=n;
            return len;
        }
        return conn.bulkTransfer(in,dst,dst.length,200);
    }
    public void close() {
        if(conn==null) return;
        try { if(verified) send("C"); } catch(IOException ignored) {}
        finally { conn.close(); }
    }
}
