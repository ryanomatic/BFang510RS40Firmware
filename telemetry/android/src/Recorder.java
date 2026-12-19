package io.ride.rh02;

import android.app.*;
import android.content.*;
import android.content.pm.ServiceInfo;
import android.hardware.*;
import android.hardware.usb.*;
import android.location.*;
import android.net.Uri;
import android.os.*;
import android.provider.MediaStore;
import java.io.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;

public class Recorder extends Service implements SensorEventListener, LocationListener {
    final Telemetry telemetry=new Telemetry();
    static volatile Recorder active;
    static volatile String status="Ready", file="", gps="Off";
    static volatile long frames, started, last, errors, malformed, accel;
    static volatile int ids;
    static final AtomicLong dropped=new AtomicLong();
    private final ArrayBlockingQueue<String> rows=new ArrayBlockingQueue<>(16384);
    private final HashSet<String> seen=new HashSet<>();
    private volatile boolean stop, finished;
    private volatile String failure;
    private SensorManager sensors;
    private LocationManager locations;
    private PowerManager.WakeLock wake;
    private Uri record;
    private void add(String row){ if(!rows.offer(row)) dropped.incrementAndGet(); }
    public IBinder onBind(Intent i){ return null; }
    public int onStartCommand(Intent i,int flags,int id) {
        if(active!=null) return START_NOT_STICKY;
        boolean useGPS=i.getBooleanExtra("gps",false);
        NotificationManager nm=getSystemService(NotificationManager.class);
        nm.createNotificationChannel(new NotificationChannel("ride","Recording",NotificationManager.IMPORTANCE_LOW));
        Notification note=new Notification.Builder(this,"ride").setSmallIcon(android.R.drawable.ic_menu_save)
            .setContentTitle("Ride Trace is running").setContentText("Tap for recording status and stop")
            .setContentIntent(PendingIntent.getActivity(this,0,new Intent(this,Home.class),PendingIntent.FLAG_IMMUTABLE))
            .setOngoing(true).build();
        try {
            startForeground(1,note,ServiceInfo.FOREGROUND_SERVICE_TYPE_CONNECTED_DEVICE |
                (useGPS?ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION:0));
        } catch(RuntimeException e){ status="Cannot start. Check USB and location permissions."; stopSelf(); return START_NOT_STICKY; }
        active=this;
        frames=last=errors=malformed=accel=0; ids=0; dropped.set(0);
        started=SystemClock.elapsedRealtime();
        status="Checking RH02"; gps="Off";
        file="Ride_"+System.currentTimeMillis()+"_"+i.getStringExtra("label")+".csv";
        wake=getSystemService(PowerManager.class).newWakeLock(PowerManager.PARTIAL_WAKE_LOCK,"RideTrace:USB");
        wake.acquire();
        sensors=getSystemService(SensorManager.class);
        Sensor sensor=sensors.getDefaultSensor(Sensor.TYPE_ACCELEROMETER);
        if(sensor!=null) sensors.registerListener(this,sensor,20000);
        locations=getSystemService(LocationManager.class);
        if(useGPS) {
            gps="Waiting for fix";
            try { locations.requestLocationUpdates(LocationManager.GPS_PROVIDER,1000,0,this); }
            catch(RuntimeException ex){ gps="Unavailable"; }
        }
        new Thread(this::run,"RH02").start();
        return START_NOT_STICKY;
    }
    void requestStop(){ stop=true; status="Saving"; }
    private void write() {
        try {
            ContentValues v=new ContentValues();
            v.put(MediaStore.MediaColumns.DISPLAY_NAME,file);
            v.put(MediaStore.MediaColumns.MIME_TYPE,"text/csv");
            v.put(MediaStore.MediaColumns.RELATIVE_PATH,"Download/RideTrace");
            record=getContentResolver().insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI,v);
            if(record==null) throw new IOException("Cannot create CSV");
            try(BufferedWriter w=new BufferedWriter(new OutputStreamWriter(getContentResolver().openOutputStream(record),"UTF-8"),65536)){
                w.write("elapsed_ns,event,type,id_hex,dlc,payload_hex,x,y,z\n");
                long flushed=0;
                while(!finished || !rows.isEmpty()){
                    String row=rows.poll(250,TimeUnit.MILLISECONDS);
                    if(row!=null){ w.write(row); w.newLine(); }
                    if(SystemClock.elapsedRealtime()-flushed>=1000){ w.flush(); flushed=SystemClock.elapsedRealtime(); }
                }
                w.write(SystemClock.elapsedRealtimeNanos()+",END,,,,,"+frames+","+dropped.get()+","+malformed+"\n");
            }
        } catch(Exception e){ failure="Save failed: "+e.getMessage(); stop=true; }
    }
    private void run(){
        Thread writer=new Thread(this::write,"CSV");
        writer.start();
        add(SystemClock.elapsedRealtimeNanos()+",START,,,,,"+System.currentTimeMillis()+",,");
        UsbManager m=getSystemService(UsbManager.class);
        byte[] buffer=new byte[4096];
        Slcan.Sink sink=(key,row)->{
            if(seen.add(key)) ids=seen.size();
            frames++; last=SystemClock.elapsedRealtime(); add(row);
        };
        try {
            while(!stop) {
                UsbDevice d=Rh02.find(m);
                if(d==null||!m.hasPermission(d)){
                    status=d==null?"USB disconnected":"Tap Allow USB to reconnect";
                    SystemClock.sleep(400); continue;
                }
                try(Rh02 adapter=new Rh02()){
                    adapter.open(m,d);
                    Slcan parser=new Slcan();
                    telemetry.reset();
                    parser.telemetry=telemetry;
                    status="Silent capture"; last=0;
                    add(SystemClock.elapsedRealtimeNanos()+",OPEN,,,,,,,");
                    long check=0;
                    while(!stop){
                        int n=adapter.read(buffer);
                        if(n>0){
                            int prior=parser.malformed;
                            parser.accept(buffer,n,SystemClock.elapsedRealtimeNanos(),sink);
                            malformed+=parser.malformed-prior;
                        }
                        if(SystemClock.elapsedRealtime()-check>500){
                            check=SystemClock.elapsedRealtime();
                            if(!d.equals(Rh02.find(m))) {
                                telemetry.reset(); errors++; add(SystemClock.elapsedRealtimeNanos()+",DISCONNECT,,,,,,,"); break;
                            }
                        }
                        if(n<=0) SystemClock.sleep(5);
                    }
                }
            }
        } catch(Exception e){ errors++; if(failure==null) failure="USB stopped: "+e.getMessage(); }
        finally {
            stop=true; finished=true;
            try { writer.join(); } catch(InterruptedException ex){Thread.currentThread().interrupt();}
            new Handler(getMainLooper()).post(()->{
                sensors.unregisterListener(this);
                locations.removeUpdates(this);
                if(wake.isHeld()) wake.release();
                status=failure!=null?failure:(frames==0?"Saved without CAN frames":"Saved");
                active=null; stopForeground(STOP_FOREGROUND_REMOVE); stopSelf();
            });
        }
    }
    public void onDestroy(){ stop=true; super.onDestroy(); }
    public void onSensorChanged(SensorEvent e){
        if(!stop){ accel++; add(e.timestamp+",ACCEL,,,,,"+e.values[0]+","+e.values[1]+","+e.values[2]); }
    }
    public void onAccuracyChanged(Sensor s,int a){}
    public void onLocationChanged(Location l){
        if(stop) return;
        gps="Fix +/- "+Math.round(l.getAccuracy())+" m";
        add(l.getElapsedRealtimeNanos()+",GPS,,,,,"+l.getLatitude()+","+l.getLongitude()+","+(l.hasSpeed()?l.getSpeed():""));
        add(l.getElapsedRealtimeNanos()+",GPS_META,,,,,"+l.getAccuracy()+","+(l.hasAltitude()?l.getAltitude():"")+","+l.getTime());
    }
    public void onProviderDisabled(String p){gps="GPS disabled";}
    public void onProviderEnabled(String p){gps="Waiting for fix";}
    public void onStatusChanged(String p,int s,Bundle b){}
}
