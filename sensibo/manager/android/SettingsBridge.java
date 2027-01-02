package app.sensibo.morphe.key;
import android.app.Activity;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
public final class SettingsBridge {
    public static void attach(Activity a){
        MorpheSettings.additions=new MorpheSettings.Additions() {
            @Override public void appendRows(Activity owner, android.widget.LinearLayout list){
                Telemetry.addMorpheRow(owner,list);
            }
            @Override public Runnable openLogs(MorpheSettings owner, android.widget.LinearLayout page){
                return LogPage.content(owner,page);
            }
        };
    }
    static void watchLegacySwitch(android.widget.CheckBox enabled, android.app.AlertDialog source,
                                  org.json.JSONObject rule) {
        enabled.setOnCheckedChangeListener((button, checked) -> {
            if (checked) requireLegacy(enabled, source, rule);
        });
    }
    static boolean requireLegacy(android.widget.CheckBox enabled, android.app.AlertDialog source,
                                 org.json.JSONObject rule) {
        var context = enabled.getContext();
        if (ApiKeyRequirement.require(context, source)) return true;
        enabled.setChecked(false);
        // Reuse the retained legacy scheduler to cancel this rule while
        // preserving its room, action, time and recurrence.
        if (rule != null && rule.optBoolean("active")) {
            try {
                for (var current : ReactAlarm.list(context)) {
                    if (!current.getString("key").equals(rule.getString("key"))) continue;
                    if (current.optBoolean("active")) ReactAlarm.arm(context, current.put("active", false), false);
                    rule.put("active", false);
                    break;
                }
            } catch (Exception failed) {
                android.widget.Toast.makeText(context, "Could not disable this phone schedule.",
                        android.widget.Toast.LENGTH_SHORT).show();
            }
        }
        return false;
    }
    public static void onStart(Activity a){Telemetry.appStart(a);ScheduleEditor.attach(a);ScheduleAlarms.observePermissions(a);}
    public static void onStop(Activity a){Telemetry.appStop();}
    public static void showDialog(Activity a){NativeApiKeys.open(a);}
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
