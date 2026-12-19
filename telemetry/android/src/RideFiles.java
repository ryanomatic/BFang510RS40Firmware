package io.ride.rh02;

import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.provider.MediaStore;
import android.widget.Toast;
import java.util.ArrayList;

final class RideFiles {
    static void choose(Activity activity) {
        ArrayList<Uri> files=new ArrayList<>();
        ArrayList<String> names=new ArrayList<>();
        Uri downloads=MediaStore.Downloads.EXTERNAL_CONTENT_URI;
        try(Cursor c=activity.getContentResolver().query(downloads,
                new String[]{"_id","_display_name"},
                "relative_path=? AND owner_package_name=?",
                new String[]{"Download/RideTrace/",activity.getPackageName()},"date_added DESC")) {
            while(c!=null && c.moveToNext()) {
                String name=c.getString(1);
                if(name==null || !name.startsWith("Ride_") || !name.endsWith(".csv")) continue;
                names.add(name);
                files.add(ContentUris.withAppendedId(downloads,c.getLong(0)));
            }
        } catch(RuntimeException ex) {
            Toast.makeText(activity,"Use Files > Downloads > RideTrace to share.",Toast.LENGTH_LONG).show();
            return;
        }
        if(names.isEmpty()){
            Toast.makeText(activity,"No saved rides found.",Toast.LENGTH_SHORT).show();
            return;
        }
        new AlertDialog.Builder(activity).setTitle("Share CSV  /  May include GPS")
            .setItems(names.toArray(new String[0]),(dialog,i)->{
                Uri uri=files.get(i);
                Intent send=new Intent(Intent.ACTION_SEND).setType("text/csv")
                    .putExtra(Intent.EXTRA_STREAM,uri)
                    .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                send.setClipData(ClipData.newRawUri("Ride CSV",uri));
                activity.startActivity(Intent.createChooser(send,"Send ride via Quick Share or another app"));
            }).setNegativeButton("Cancel",null).show();
    }
}
