package io.ride.rh02;

import android.Manifest;
import android.app.*;
import android.content.*;
import android.content.pm.PackageManager;
import android.graphics.*;
import android.hardware.usb.*;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.util.Locale;

public class Home extends Activity {
    final int mint=0xff70ead0, muted=0xffabc2ce, bg=0xff0a151e;
    LinearLayout page;
    TextView adapter,state,total,stats,path,dash;
    Button action,allow,share;
    CheckBox gps;
    EditText label;
    UsbManager usb;
    Handler handler=new Handler(Looper.getMainLooper());
    long prev,prevTime;
    int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
    <T extends View> T put(T v,int margin){
        LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(-1,-2);
        p.topMargin=dp(margin); page.addView(v,p); return v;
    }
    TextView text(String value,int size,int color,int margin){
        TextView t=put(new TextView(this),margin);
        t.setText(value); t.setTextSize(size); t.setTextColor(color); return t;
    }
    Button button(String name,int color){
        Button b=put(new Button(this),12); b.setText(name); b.setTextColor(bg);
        b.setBackgroundColor(color); b.setMinHeight(dp(54)); return b;
    }
    boolean granted(String permission){return checkSelfPermission(permission)==PackageManager.PERMISSION_GRANTED;}
    protected void onCreate(Bundle b){
        super.onCreate(b);
        usb=getSystemService(UsbManager.class);
        ScrollView view=new ScrollView(this);
        view.setBackgroundColor(bg);
        view.setOnApplyWindowInsetsListener((v,in)->{
            v.setPadding(0,in.getSystemWindowInsetTop(),0,in.getSystemWindowInsetBottom()); return in;
        });
        page=new LinearLayout(this); page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(22),dp(20),dp(22),dp(28)); view.addView(page); setContentView(view);
        text("RIDE TRACE     /     M510 RS     1.1",14,mint,0).setLetterSpacing(.12f);
        adapter=text("",15,muted,12);
        state=text("",23,Color.WHITE,18);
        text("LIVE   /   Estimated from CAN",13,muted,12);
        dash=text("",19,mint,4);
        dash.setLineSpacing(dp(5),1);
        total=text("",20,Color.WHITE,10);
        stats=text("",15,Color.WHITE,10);
        stats.setTypeface(Typeface.MONOSPACE); stats.setLineSpacing(dp(4),1);
        stats.setBackgroundColor(0xff142938); stats.setPadding(dp(14),dp(12),dp(14),dp(12));
        text("Firmware / test label",14,muted,18);
        label=put(new EditText(this),0); label.setSingleLine(); label.setText(getPreferences(0).getString("label","baseline"));
        label.setId(101);
        gps=put(new CheckBox(this),4); gps.setText("Include GPS coordinates in CSV");
        gps.setOnClickListener(v->{
            if(gps.isChecked()&&!granted(Manifest.permission.ACCESS_FINE_LOCATION)){
                gps.setChecked(false);
                requestPermissions(new String[]{Manifest.permission.ACCESS_COARSE_LOCATION,Manifest.permission.ACCESS_FINE_LOCATION},2);
            }
        });
        allow=button("Allow USB",0xffa9c6dc);
        allow.setOnClickListener(v->{
            UsbDevice d=Rh02.find(usb);
            if(d!=null) usb.requestPermission(d,PendingIntent.getBroadcast(this,0,
                new Intent("io.ride.rh02.PERMISSION").setPackage(getPackageName()),PendingIntent.FLAG_IMMUTABLE));
        });
        action=button("Start recording",mint);
        action.setOnClickListener(v->{
            Recorder r=Recorder.active;
            if(r!=null){r.requestStop(); return;}
            UsbDevice d=Rh02.find(usb);
            if(d==null||!usb.hasPermission(d)) return;
            String name=label.getText().toString().replaceAll("[^a-zA-Z0-9._-]","_");
            getPreferences(0).edit().putString("label",name).apply();
            startForegroundService(new Intent(this,Recorder.class).putExtra("label",name.substring(0,Math.min(40,name.length())))
                .putExtra("gps",gps.isChecked()&&granted(Manifest.permission.ACCESS_FINE_LOCATION)));
            action.setEnabled(false);
        });
        share=button("Share saved ride",0xffa9c6dc);
        share.setOnClickListener(v->RideFiles.choose(this));
        path=text("",14,muted,16);
        text("Listen only   /   250 kbit/s   /   Classic CAN",13,mint,8);
        text("Set up while stationary. GPS logs contain precise locations. Share only with trusted recipients.",13,muted,8);
        if(Build.VERSION.SDK_INT>=33 && !granted(Manifest.permission.POST_NOTIFICATIONS) && b==null)
            requestPermissions(new String[]{Manifest.permission.POST_NOTIFICATIONS},1);
    }
    public void onRequestPermissionsResult(int code,String[] p,int[] res){
        super.onRequestPermissionsResult(code,p,res);
        if(code==2) gps.setChecked(granted(Manifest.permission.ACCESS_FINE_LOCATION));
    }
    Runnable refresh=new Runnable(){
        public void run(){
            long now=SystemClock.elapsedRealtime(),n=Recorder.frames;
            Recorder session=Recorder.active;
            boolean live=session!=null;
            share.setEnabled(!live);
            dash.setText(live?session.telemetry.display(now):"Start recording for live data");
            UsbDevice d=Rh02.find(usb);
            boolean ok=d!=null&&usb.hasPermission(d);
            adapter.setText(d==null?"Connect one RH02 Elite":ok?"RH02 Elite   /   USB authorized":"RH02 Elite   /   Permission needed");
            allow.setVisibility(d!=null&&!ok?View.VISIBLE:View.GONE);
            action.setEnabled(live||ok); action.setText(live?"Stop and save":"Start recording");
            action.setBackgroundColor(live?0xffffb478:mint);
            label.setEnabled(!live); gps.setEnabled(!live);
            state.setText(Recorder.status);
            total.setText(String.format(Locale.US,"%,d frames",n));
            long rate=live&&prevTime>0&&n>=prev?(n-prev)*1000/Math.max(1,now-prevTime):0;
            prevTime=now; prev=n;
            String age=Recorder.last==0?"no frames":(now-Recorder.last)+" ms ago";
            stats.setText((live?((now-Recorder.started)/1000)+" s   "+rate+" fps   "+age:"Session overview")+
                "\nIDs "+Recorder.ids+"   Drops "+Recorder.dropped+"   USB "+Recorder.errors+
                "\nMalformed "+Recorder.malformed+"   IMU "+Recorder.accel+"\nGPS "+Recorder.gps);
            path.setText("Downloads / RideTrace\n"+Recorder.file);
            handler.postDelayed(this,live?250:1000);
        }
    };
    protected void onResume(){super.onResume(); refresh.run();}
    protected void onPause(){handler.removeCallbacks(refresh);super.onPause();}
}
