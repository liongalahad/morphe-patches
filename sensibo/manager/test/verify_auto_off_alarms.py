"""Exercise the actual coordinator and Auto Off alarm store without any network."""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
sources = {
    "android/content/Context": """import java.util.*;
public class Context {
 public static final int MODE_PRIVATE=0, RECEIVER_NOT_EXPORTED=4;
 private final Map<String,SharedPreferences> db=new HashMap<>();
 public final android.app.AlarmManager alarms=new android.app.AlarmManager();
 public BroadcastReceiver listener;
 public Context getApplicationContext(){return this;}
 public Context getContentResolver(){return this;}
 public SharedPreferences getSharedPreferences(String key,int mode){return db.computeIfAbsent(key,k->new SharedPreferences());}
 public <T>T getSystemService(Class<T> cls){return cls.cast(alarms);}
 public void registerReceiver(BroadcastReceiver r,IntentFilter f){listener=r;}
 public void registerReceiver(BroadcastReceiver r,IntentFilter f,int flag){assert flag==RECEIVER_NOT_EXPORTED;listener=r;}
}""",
    "android/content/SharedPreferences": """import java.util.*;
public class SharedPreferences {
 private final Map<String,Object> data=new HashMap<>();
 public synchronized Map<String,?> getAll(){return new HashMap<>(data);}
 public int getInt(String k,int d){return (Integer)data.getOrDefault(k,d);}
 public long getLong(String k,long d){return (Long)data.getOrDefault(k,d);}
 public boolean getBoolean(String k,boolean d){return (Boolean)data.getOrDefault(k,d);}
 public Editor edit(){return new Editor();}
 public final class Editor {
  public Editor putInt(String k,int v){data.put(k,v);return this;}
  public Editor putLong(String k,long v){data.put(k,v);return this;}
  public Editor putBoolean(String k,boolean v){data.put(k,v);return this;}
  public Editor remove(String k){data.remove(k);return this;}
  public boolean commit(){return true;}
  public void apply(){}
 }
}""",
    "android/content/BroadcastReceiver": """public abstract class BroadcastReceiver {
 public abstract void onReceive(Context owner, Intent intent);
 public static class PendingResult {public void finish(){}}
 public PendingResult goAsync(){return new PendingResult();}
}""",
    "android/content/Intent": """public class Intent {
 public android.net.Uri data; public String action;
 public Intent(Context c,Class<?> cls){}
 public Intent setAction(String a){action=a;return this;}
 public Intent setData(android.net.Uri u){data=u;return this;}
 public String getAction(){return action;}
 public android.net.Uri getData(){return data;}
}""",
    "android/content/IntentFilter": """public record IntentFilter(String action){
 public IntentFilter{assert action.equals("android.os.action.POWER_SAVE_WHITELIST_CHANGED");}
}""",
    "android/app/Activity": """public class Activity extends android.content.Context {
 public boolean isFinishing(){return false;}
 public boolean isDestroyed(){return false;}
}""",
    "android/app/AlarmManager": """import java.util.*;
public class AlarmManager {
 public static final int ELAPSED_REALTIME_WAKEUP=2;
 public boolean exact, race;
 public final Map<PendingIntent,Long> pending=new HashMap<>();
 public final Set<PendingIntent> exactAlarms=new HashSet<>();
 public boolean canScheduleExactAlarms(){return exact;}
 public void cancel(PendingIntent p){pending.remove(p);exactAlarms.remove(p);}
 public void setExactAndAllowWhileIdle(int kind,long due,PendingIntent p){
  assert kind==ELAPSED_REALTIME_WAKEUP;
  if(race)throw new SecurityException();
  pending.put(p,due);exactAlarms.add(p);
 }
 public void setAndAllowWhileIdle(int kind,long due,PendingIntent p){
  assert kind==ELAPSED_REALTIME_WAKEUP;
  pending.put(p,due);exactAlarms.remove(p);
 }
}""",
    "android/app/PendingIntent": """import android.content.*;
public record PendingIntent(android.net.Uri data) {
 public static final int FLAG_IMMUTABLE=1;
 public static PendingIntent getBroadcast(Context c,int code,Intent i,int flags){return new PendingIntent(i.getData());}
}""",
    "android/net/Uri": """public record Uri(String value) {
 public static Uri fromParts(String scheme,String value,String fragment){return new Uri(value);}
 public String getSchemeSpecificPart(){return value;}
}""",
    "android/util/Log": "public class Log {public static int w(String tag,String message){return 0;}}",
    "android/os/Build": "public class Build {public static class VERSION{public static int SDK_INT=36;}}",
    "android/os/SystemClock": "public class SystemClock {public static long now=10_000;public static long elapsedRealtime(){return now;}}",
    "android/os/Looper": "public class Looper {public static Looper getMainLooper(){return null;}}",
    "android/os/Handler": """public class Handler {
 public Handler(Looper l){} public void post(Runnable r){r.run();} public void postDelayed(Runnable r,long ms){}
}""",
    "android/provider/Settings": """public class Settings {public static class Global {
 public static final String BOOT_COUNT="boot_count";
 public static int boot=3;
 public static int getInt(Object resolver,String name,int fallback){return boot;}
}}""",
    "app/sensibo/morphe/key/AutoOffAlarmTest": """import android.app.*;
import android.content.*;
import android.os.SystemClock;
import android.provider.Settings;
class ApiKeyRequirement {
 static boolean available=true;static int requests;
 static boolean require(Context c){if(!available)requests++;return available;}
}
class CredentialStore {
 CredentialStore(Context ctx){}
 boolean isSet(){return true;}
 byte[] read(){throw new AssertionError("Permission repair tried to read the credential");}
}
class MorpheSettings {static void requestShow(){throw new AssertionError();}}
class BatteryPrompt {static int offers;static void timedActivated(){offers++;}}
class AutoOffApi implements AutoOffCycle.Commands {
 AutoOffApi(String id,byte[] secret){throw new AssertionError("Permission repair made a request");}
 public org.json.JSONArray history(){throw new AssertionError();}
 public void disableClimateReact(){throw new AssertionError();}
 public void powerOff(){throw new AssertionError();}
}
public class AutoOffAlarmTest {
 static long due(Activity owner){
  assert owner.alarms.pending.size()==1:owner.alarms.pending;
  return owner.alarms.pending.values().iterator().next();
 }
 public static void main(String[] args) {
  Activity owner=new Activity();
  PhoneAutoOff.attach(owner);
  var prefs=owner.getSharedPreferences("morphe_phone_auto_off",0);
  assert owner.alarms.pending.isEmpty();
  ApiKeyRequirement.available=false;
  assert PhoneAutoOff.dispatch("pod",1,2048)==8192;
  assert PhoneAutoOff.dispatch("pod",1,2048|20)==8192;
  assert PhoneAutoOff.dispatch("pod",0,0)==0 && ApiKeyRequirement.requests==2;
  assert owner.alarms.pending.isEmpty() && BatteryPrompt.offers==0;
  ApiKeyRequirement.available=true;
  assert PhoneAutoOff.dispatch("pod",1,2048|20)==(2048|20);
  long initial=due(owner);
  assert initial==SystemClock.now+1_000 && BatteryPrompt.offers==1;
  assert owner.alarms.exactAlarms.isEmpty();
  owner.alarms.exact=true;
  AlarmPermissions.observe(owner, ignored -> {throw new IllegalStateException();});
  owner.listener.onReceive(owner,new Intent(owner,PhoneAutoOff.class));
  assert due(owner)==initial && owner.alarms.exactAlarms.size()==1;
  owner.alarms.race=true;
  AlarmPermissions.refresh(owner);
  assert due(owner)==initial && owner.alarms.exactAlarms.isEmpty();
  owner.alarms.race=false;
  AlarmPermissions.refresh(owner);
  SystemClock.now=initial+10;
  owner.alarms.exact=false;
  owner.alarms.pending.clear();
  AlarmPermissions.refresh(owner);
  long restored=due(owner);
  assert restored==SystemClock.now+5*AutoOffCycle.MINUTE;
  assert prefs.getLong("skip_due_pod",0)>0;
  assert BatteryPrompt.offers==1;
  Settings.Global.boot++;
  SystemClock.now=2_000;
  AlarmPermissions.refresh(owner);
  assert due(owner)==SystemClock.now+5*AutoOffCycle.MINUTE;
  ApiKeyRequirement.available=false;
  assert PhoneAutoOff.dispatch("pod",1,2048|40)==(8192|20);
  assert ApiKeyRequirement.requests==3 && owner.alarms.pending.isEmpty();
  assert PhoneAutoOff.dispatch("pod",1,20)==20;
  ApiKeyRequirement.available=true;
  assert PhoneAutoOff.dispatch("pod",0,0)==20;
  assert ApiKeyRequirement.requests==3;
  AlarmPermissions.refresh(owner);
  assert owner.alarms.pending.isEmpty();
  assert BatteryPrompt.offers==1;
 }
}""",
}
with tempfile.TemporaryDirectory() as directory:
    work = Path(directory)
    for name, text in sources.items():
        path = work / (name + ".java")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f"package {name.rsplit('/', 1)[0].replace('/', '.')};\n{text}")
    coordinator = root / "android/AlarmPermissions.java"
    (work / coordinator.name).write_text(coordinator.read_text().replace(
        "java.util.concurrent.ExecutorService WORK = Executors.newSingleThreadExecutor()",
        "java.util.concurrent.Executor WORK = Runnable::run",
    ))
    subprocess.run([
        "javac", "-cp", sys.argv[1], "-d", work,
        root / "auto-off/PhoneAutoOff.java", root / "auto-off/AutoOffCycle.java", *work.rglob("*.java"),
    ], check=True)
    subprocess.run([
        "java", "-ea", "-cp", f"{work}:{sys.argv[1]}", "app.sensibo.morphe.key.AutoOffAlarmTest",
    ], check=True)
print("Auto Off permissions passed: same check identity, stable due time, grant race, missed poll recovery, reboot and disable.")
