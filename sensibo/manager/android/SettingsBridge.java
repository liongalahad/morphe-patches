package app.sensibo.morphe.key;
import android.app.Activity;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
public final class SettingsBridge {
    public static void attach(Activity a){
        MorpheSettings.additions=new MorpheSettings.Additions() {
            @Override public void keyEditor(MorpheSettings owner){Telemetry.keyEditor(owner);}
            @Override public void appendRows(MorpheSettings owner, android.widget.LinearLayout list){
                Telemetry.addMorpheRow(owner,list);
            }
            @Override public Runnable openLogs(MorpheSettings owner, android.widget.LinearLayout page){
                return LogPage.content(owner,page);
            }
        };
    }
    public static void onStart(Activity a){Telemetry.appStart(a);ScheduleEditor.attach(a);ScheduleAlarms.observePermissions(a);}
    public static void onStop(Activity a){Telemetry.appStop();}
    public static void showDialog(Activity a){MorpheSettings.open(a,"Sensibo API key");}
    public static void onMessage(String channel, ByteBuffer data){
        Geo.flutter();
        if(!"flutter/navigation".equals(channel)||data==null||data.remaining()>32768)return;
        try{
            String json=StandardCharsets.UTF_8.decode(data.asReadOnlyBuffer()).toString();
            Boolean settings=SettingsRoute.status(json);
            if(settings!=null)Telemetry.route(settings,json.contains("/manage_schedule"));
        }catch(RuntimeException ignored){}
    }
}
