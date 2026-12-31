"""Test the actual Java event dispatcher using a fake location API, clock and settings."""
import tempfile,subprocess,sys
from pathlib import Path
src=Path("schedule-settings")
scope={}
exec((src/"test/verify_timed.py").read_text().split("with tempfile.TemporaryDirectory()")[0],scope)
stubs={k:v for k,v in scope['sources'].items() if k=='android/content/SharedPreferences'}
stubs['android/content/SharedPreferences']=stubs['android/content/SharedPreferences'].replace(' public Editor edit()', ''' public boolean getBoolean(String k,boolean d){return (boolean)values.getOrDefault(k,d);}
 public void status(boolean value){values.put("flutter._isGeofencingEnabled",value);}
 public Editor edit()''')
stubs.update({
'android/app/Application':'''import java.util.*;import android.content.*;
public class Application {
 private Map<String,SharedPreferences> files=new HashMap<>();
 public SharedPreferences getSharedPreferences(String name,int mode){return files.computeIfAbsent(name,x->new SharedPreferences());}
}''',
'android/os/Handler':'public class Handler {public Handler(Looper l){} public void post(Runnable r){r.run();}}',
'android/os/Looper':'public class Looper {public static Looper getMainLooper(){return null;}}',
'android/widget/Toast':'public class Toast {public static final int LENGTH_LONG=1;public static Toast makeText(Object a,String s,int d){return new Toast();}public void show(){}}',
'app/sensibo/morphe/key/Flow':'''import android.app.Application;
import java.util.*;
import org.json.*;
class BatteryPrompt {static int activations;static void activated(){activations++;}}
class ApiKeyRequirement {static int requests;static boolean require(Application a){if(!CredentialStore.key)requests++;return CredentialStore.key;}}
class CredentialStore {static boolean key;CredentialStore(Application a){}boolean isSet(){return key;}}
class Telemetry { static void attach(Application a){} static void log(LogEvent e,String...args){} }
class ScheduleTransport {
 static List<String> writes=new java.util.concurrent.CopyOnWriteArrayList<>();
 static volatile String occupancy="me";ScheduleTransport(Application a){}
 JSONArray locations()throws Exception{return new JSONArray().put(new JSONObject().put("id","ac1").put("location",new JSONObject().put("id","house_1").put("occupancy",occupancy)));}
 void geofenceToggle(String id, boolean flag){writes.add(id+flag);}
}
class Flow {
 static void event(String s){Geo.route(33,"house_1_100.0",s,false);}
 static void waitFor(int n)throws Exception{
  for(int i=0;i<40 && ScheduleTransport.writes.size()<n;i++)Thread.sleep(100);
  assert ScheduleTransport.writes.size()==n:ScheduleTransport.writes;
 }
 public static void main(String[]a)throws Exception{
  assert GeoDecision.location("house_1_100.0").equals("house_1");
  for(String bad:List.of("","a","bad_","a_b","_123","a_12.5","a/1_100"))assert GeoDecision.location(bad)==null;
  for(String occupied:List.of("me","someone","n/a","", "unknown","other")){
    var l=new JSONObject().put("id","house_1").put("occupancy",occupied);
    assert !GeoDecision.confirmed(l,"house_1",false);
    assert !GeoDecision.confirmed(l,"other",true);
  }
  var app=new Application();Geo.init(app);
  var enabled=app.getSharedPreferences("FlutterSharedPreferences",0);
  assert !Geo.route(31,"ac1","",true) && BatteryPrompt.activations==0;
  assert !Geo.route(31,"ac1","",false) && ApiKeyRequirement.requests==2;
  assert !Geo.route(30,"ac1","",true) && ApiKeyRequirement.requests==2;
  CredentialStore.key=true;
  assert !Geo.route(30,"ac1","",false);
  assert Geo.route(31,"ac1","",true) && BatteryPrompt.activations==1;
  assert Geo.route(31,"ac1","",true) && BatteryPrompt.activations==1;
  assert Geo.route(30,"ac1","",true)&&!Geo.route(30,"ac1","",false);
  assert Geo.route(31,"ac1","",false) && BatteryPrompt.activations==2;
  assert !Geo.route(30,"ac2","",true);
  event("ENTER");enabled.status(true);event("DWELL");Thread.sleep(1200);waitFor(0);
  event("ENTER");event("ENTER");waitFor(1);assert ScheduleTransport.writes.get(0).equals("ac1true");
  ScheduleTransport.occupancy="someone";event("EXIT");Thread.sleep(1200);waitFor(1);
  assert Geo.watching();
  ScheduleTransport.occupancy="none";
  Geo.changed(new JSONObject().put("id","ac1").put("fields",new JSONArray().put("temperature")));
  assert Geo.watching();
  Geo.changed(new JSONObject().put("id","ac1").put("fields",new JSONArray().put("location")));
  waitFor(2);assert !Geo.watching();
  assert ScheduleTransport.writes.get(1).equals("ac1false");
  ScheduleTransport.occupancy="me";event("ENTER");Geo.route(32,"ac1","",true);Thread.sleep(1200);
  assert !Geo.route(30,"ac1","",true)&&Geo.route(30,"ac1","",false);waitFor(2);
  assert BatteryPrompt.activations==2;
  ScheduleTransport.occupancy="none";event("EXIT");enabled.status(false);Thread.sleep(1200);waitFor(2);
  System.out.println("Geofence flow passed: credential, native master switch, direction, cancellation, occupancy, repeated event and exact device.");
 }
}'''})
with tempfile.TemporaryDirectory() as tmp:
 root=Path(tmp)
 for k,s in stubs.items():
  f=root/(k+'.java');f.parent.mkdir(parents=True,exist_ok=True);f.write_text("package "+k.rsplit('/',1)[0].replace('/','.')+";\n"+s)
 subprocess.run(['javac','-cp',sys.argv[1],'-d',root,*root.rglob('*.java'),src/'src/GeoDecision.java',src/'android/Geo.java',src/'diagnostics/LogEvent.java'],check=True)
 subprocess.run(['java','-ea','-cp',tmp+':'+sys.argv[1],'app.sensibo.morphe.key.Flow'],check=True)
