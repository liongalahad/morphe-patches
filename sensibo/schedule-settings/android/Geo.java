package app.sensibo.morphe.key;

import android.app.Application;
import android.content.*;
import android.os.*;
import android.widget.Toast;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;

/** Native Sensibo owns location permissions, tracking and reporting. This class only
 * evaluates the device's two local switches after a confirmed transition. */
public final class Geo {
    private static volatile Application app;
    private static volatile boolean ready;
    private static final ScheduledExecutorService queue=Executors.newSingleThreadScheduledExecutor(r->{
        Thread t=new Thread(r,"MorpheGeofence");t.setDaemon(true);return t;
    });
    private static final Map<String,Long> pending=new HashMap<>();
    private record Watch(String location,long token,long selectedAt) {}
    private static final Map<String,Watch> waiting=new HashMap<>();
    private static long seq;
    // Reuse the power listener's stream for a household in which this
    // phone left first. A notification is only a cue to fetch fresh state.
    public static synchronized boolean watching(){
        try{return !waiting.isEmpty() && enabled();}catch(RuntimeException ignored){return false;}
    }
    public static synchronized void changed(JSONObject event){
        if(!watching()||event==null)return;
        String id=event.optString("id","");
        JSONArray fields=event.optJSONArray("fields");
        boolean relevant=fields==null||fields.length()==0;
        if(fields!=null)for(int i=0;i<fields.length();i++){
            String f=fields.optString(i,"");
            if(f.equals("location")||f.equals("occupancy")||f.equals("geofenceConfig")||f.startsWith("location."))relevant=true;
        }
        if(!relevant)return;
        for(var it=waiting.entrySet().iterator();it.hasNext();){
            var e=it.next();var w=e.getValue();String pod=e.getKey();
            if(!id.equals(pod)&&!id.equals(w.location()))continue;
            it.remove();
            var targets=new HashMap<String,Long>();targets.put(pod,w.selectedAt());
            queue.schedule(()->execute(w.location(),w.token(),false,targets,0),1,TimeUnit.SECONDS);
        }
    }
    private static synchronized void watch(String id,String loc,long token,long selectedAt){
        if(current(loc,token)&&prefs().getLong("out:"+id,0)==selectedAt){
            waiting.put(id,new Watch(loc,token,selectedAt));
            Telemetry.log(LogEvent.GEO_WAIT,id,null);
        }
    }
    public static void init(Application a){app=a;}
    private static native boolean install();
    static synchronized void flutter(){
        if(ready||app==null)return;
        try{
            System.loadLibrary("morphe_sensibo_sync");
            ready=install();
            if(ready)Telemetry.attach(app);
        }catch(RuntimeException|LinkageError ignored){}
    }
    private static SharedPreferences prefs(){return app.getSharedPreferences("morphe_geofence_v1",0);}
    private static boolean enabled(){return app.getSharedPreferences("FlutterSharedPreferences",0)
            .getBoolean("flutter._isGeofencingEnabled",false);}
    private static void message(String s){
        new Handler(Looper.getMainLooper()).post(()->Toast.makeText(app,s,Toast.LENGTH_LONG).show());
    }
    static synchronized boolean route(int op,String pod,String action,boolean enter){
        if(app==null)return false;
        if(op==33){
            String loc=GeoDecision.location(pod);
            if(loc==null||!("ENTER".equals(action)||"EXIT".equals(action))||!enabled())return false;
            boolean arrival="ENTER".equals(action);
            long token=++seq;pending.put(loc,token);
            waiting.values().removeIf(w->loc.equals(w.location()));
            Map<String,Long> targets=new HashMap<>();
            String prefix=arrival?"in:":"out:";
            for(var e:prefs().getAll().entrySet()){
                if(e.getKey().startsWith(prefix)&&e.getValue() instanceof Long)
                    targets.put(e.getKey().substring(prefix.length()),(Long)e.getValue());
            }
            if(!targets.isEmpty()){
                Telemetry.log(arrival?LogEvent.GEO_ENTER:LogEvent.GEO_EXIT);
                queue.schedule(()->execute(loc,token,arrival,targets,0),1,TimeUnit.SECONDS);
            }
            return false;
        }
        if(!GeoDecision.valid(pod)||pod.length()>32)return false;
        String k=(enter?"in:":"out:")+pod;
        if(op==30)return prefs().contains(k)&&new CredentialStore(app).isSet();
        if(op!=31&&op!=32)return false;
        if(op==31 && !ApiKeyRequirement.require(app)){
            // Previously selected while a different credential was present.
            prefs().edit().remove(k).apply();
            if(!enter) waiting.remove(pod);
            return false;
        }
        SharedPreferences saved=prefs();
        boolean activating=op==31&&!saved.contains(k);
        var edit=saved.edit();
        if(op==31)edit.putLong(k,System.currentTimeMillis());else edit.remove(k);
        if(!edit.commit()){message("Could not save the geofence action.");return false;}
        if(!enter)waiting.remove(pod);
        Telemetry.log(op==32?LogEvent.GEO_CLEAR:enter?LogEvent.GEO_IN:LogEvent.GEO_OUT,pod,null);
        if(activating)BatteryPrompt.activated();
        if(op==31)queue.execute(()->probe(pod));
        return op==31;
    }
    private static void probe(String id){
        try{
            JSONObject loc=GeoDecision.find(new ScheduleTransport(app).locations(),id);
            if(loc!=null&&(loc.has("id")||loc.has("uid"))&&loc.opt("occupancy") instanceof String){
                Telemetry.log(LogEvent.GEO_READ_OK,id,null); return;
            }
        }catch(Exception ignored){}
        Telemetry.log(LogEvent.GEO_READ_FAILED,id,null);
        message("Could not verify this device’s location. Check the Sensibo API key and connection.");
    }
    private static synchronized boolean current(String loc,long token){
        return Objects.equals(pending.get(loc),token)&&enabled()&&new CredentialStore(app).isSet();
    }
    private static void execute(String loc,long token,boolean enter,Map<String,Long> targets,int attempt){
        if(!current(loc,token))return;
        try{
            var transport=new ScheduleTransport(app);
            JSONArray pods=transport.locations();
            for(var it=targets.entrySet().iterator();it.hasNext();){
                var e=it.next();String pod=e.getKey();
                var location=GeoDecision.find(pods,pod);
                if(!GeoDecision.matches(location,loc)){
                    if(location!=null)it.remove();
                    continue;
                }
                if(!enter&&"someone".equalsIgnoreCase(location.optString("occupancy",""))){
                    watch(pod,loc,token,e.getValue());it.remove();continue;
                }
                if(!GeoDecision.confirmed(location,loc,enter))continue;
                if(!current(loc,token))return;
                if(prefs().getLong((enter?"in:":"out:")+pod,0)!=e.getValue()){it.remove();continue;}
                transport.geofenceToggle(pod,enter);
                Telemetry.log(enter?LogEvent.GEO_ON:LogEvent.GEO_OFF,pod,null);
                it.remove();
            }
        }catch(Exception ignored){Telemetry.log(LogEvent.GEO_READ_FAILED);}
        if(!targets.isEmpty()&&attempt<2&&current(loc,token))
            queue.schedule(()->execute(loc,token,enter,targets,attempt+1),attempt==0?3:8,TimeUnit.SECONDS);
        else if(!targets.isEmpty())Telemetry.log(LogEvent.GEO_SKIPPED);
    }
}
