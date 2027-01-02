"""Run the editor, planner, alarm scheduler and grant receiver against in-memory Android fixtures."""
from pathlib import Path
import subprocess, sys, tempfile

sources = {
'android/content/Context': '''import java.util.*;
public class Context {
 public static final int MODE_PRIVATE=0;
 Map<String,SharedPreferences> db=new HashMap<>();
 public Context getApplicationContext(){return this;}
 public SharedPreferences getSharedPreferences(String key,int mode){return db.computeIfAbsent(key,k->new SharedPreferences());}
 public final android.app.AlarmManager alarms=new android.app.AlarmManager();
 public <T>T getSystemService(Class<T> cls){return cls.cast(alarms);}
}''',
'android/content/SharedPreferences': '''import java.util.*;
public class SharedPreferences {
 Map<String,Object> values=new HashMap<>();
 public String getString(String key,String value){return (String)values.getOrDefault(key,value);}
 public long getLong(String key,long value){return (Long)values.getOrDefault(key,value);}
 public Map<String,?> getAll(){return new HashMap<>(values);}
 public boolean contains(String key){return values.containsKey(key);}
 public Editor edit(){return new Editor();}
 public class Editor {
  public Editor putString(String k,String v){if(v==null)return remove(k);values.put(k,v);return this;}
  public Editor putLong(String k,long v){values.put(k,v);return this;}
  public Editor remove(String k){values.remove(k);return this;}
  public boolean commit(){return true;}
  public void apply(){}
 }
}''',
'android/content/BroadcastReceiver': '''public class BroadcastReceiver {
 public static class PendingResult {public void finish(){}}
 public PendingResult goAsync(){return new PendingResult();}
}''',
'android/content/Intent': '''public class Intent {
 public static final String ACTION_BOOT_COMPLETED="boot",ACTION_MY_PACKAGE_REPLACED="package",
 ACTION_TIME_CHANGED="time",ACTION_TIMEZONE_CHANGED="zone";
 String action,id;
 public Intent(String a){action=a;}
 public Intent setClassName(Context c,String name){return this;}
 public Intent setIdentifier(String value){id=value;return this;}
 public String getAction(){return action;}
 public String getIdentifier(){return id;}
}''',
'android/app/Activity': 'public class Activity extends android.content.Context {}',
'android/app/PendingIntent': '''import android.content.*;
public record PendingIntent(String id) {
 public static final int FLAG_IMMUTABLE=1,FLAG_UPDATE_CURRENT=2;
 public static PendingIntent getBroadcast(Context c,int n,Intent i,int flags){return new PendingIntent(i.getIdentifier());}
}''',
'android/app/AlarmManager': '''import java.util.*;
public class AlarmManager {
 public static final String ACTION_SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED="grant";
 public static final int RTC_WAKEUP=1;
 public boolean allowed,fail;
 public Map<String,Long> exact=new HashMap<>(),fallback=new HashMap<>();
 public boolean canScheduleExactAlarms(){return allowed;}
 public void cancel(PendingIntent p){exact.remove(p.id());fallback.remove(p.id());}
 public void setExactAndAllowWhileIdle(int kind,long t,PendingIntent p){assert allowed;cancel(p);exact.put(p.id(),t);}
 public void setAndAllowWhileIdle(int kind,long t,PendingIntent p){
  if(fail)throw new IllegalStateException();
  cancel(p);fallback.put(p.id(),t);
 }
}''',
'android/os/PowerManager': '''public class PowerManager {
 public static final int PARTIAL_WAKE_LOCK=1;
 public WakeLock newWakeLock(int k,String label){throw new AssertionError();}
 public static class WakeLock {public void acquire(long ms){} public boolean isHeld(){return false;} public void release(){}}
}''',
'android/os/Process':'public class Process {public static int myTid(){return 1;}}',
'android/os/SystemClock':'public class SystemClock {public static long elapsedRealtime(){return 100;}}',
'android/os/Looper':'public class Looper {public static Looper getMainLooper(){return null;}}',
'android/os/Handler':'''public class Handler {
 public Handler(Looper l){} public void post(Runnable r){r.run();} public void postDelayed(Runnable r,long ms){}
}''',
'android/widget/Toast':'''public class Toast {
 public static final int LENGTH_SHORT=0;
 public static Toast makeText(Object c,String s,int t){return new Toast();}
 public void show(){}
}''',
'app/sensibo/morphe/key/TimedTest':'''import android.app.*;
import android.content.*;
import app.sensibo.morphe.schedule.*;
import java.time.*;
import java.util.*;
import org.json.JSONObject;
class AlarmPermissions {
 static java.util.function.Consumer<Context> repair;
 static void observe(Context c,java.util.function.Consumer<Context> r){repair=r;}
}
class ReactAlarm {
 static final ArrayList<JSONObject> legacy=new ArrayList<>();
 static ArrayList<JSONObject> list(Context c){return legacy;}
 static void arm(Context c,JSONObject row,boolean recalculate) throws Exception{
  assert !recalculate;ScheduleAlarms.alarm(c,row.getString("key"),row.getLong("due"));
 }
}
class ApiKeyRequirement {
 static boolean available=true;static int requests;
 static boolean require(Context c){if(!available)requests++;return available;}
}
class Telemetry {static void log(LogEvent e,String...ids){} static void attach(Context c){}}
class LegacySchedules {static boolean conflicts(Context c,String id,Instant when){return false;}}
class AlarmPrompt {static int count;static Runnable forActivation(){return ()->count++;}}
class ScheduleTransport implements OccurrenceRunner.Transport {
 static boolean enabled=true,fail;
 ScheduleTransport(Context c){}
 public ScheduleRule.Snapshot readSchedule(String pod,String id){
  if(fail)throw new IllegalStateException();
  return new ScheduleRule.Snapshot(pod,id,enabled,LocalTime.NOON,ZoneId.of("UTC"),List.of(),Instant.now().plusSeconds(3600));
 }
 public void putClimateReactEnabled(String id,boolean b){throw new AssertionError();}
}
public class TimedTest {
 static final Activity app=new Activity();
 static boolean setting(String id,int op){
  assert ScheduleEditor.setting("pod",10);
  return ScheduleEditor.setting(id,op);
 }
 static void choose(String id,int action){
  setting(id,11);
  if(action!=0){assert setting(id,14);assert setting(id,action);}
 }
 static String route(int op,String id,String text,int minute){
  return ScheduleEditor.route(op,"pod",id,text,minute,0)[0];
 }
 static void save(String id,int action){
  choose(id,action);
  int token=Integer.parseInt(route(16,id,"row",0));
  route(6,id,null,token);
  if(id.equals("new")){assert route(15,id,"created",token).equals("1");route(15,id,"created",token);}
 }
 static void broadcast(String action){
  assert ScheduleAlarms.receive(new BroadcastReceiver(),app,new Intent(action))==action.equals("grant");
 }
 public static void main(String[] args) throws Exception {
  assert route(26,"linked",null,1).equals("2");
  ScheduleEditor.attach(app);
  assert route(26,"",null,1).equals("2");
  assert route(26,"new",null,1).equals("2");
  choose("new",0);
  ApiKeyRequirement.available=false;
  assert !setting("new",14) && !setting("new",12);
  assert !setting("new",14) && !setting("new",12);
  assert setting("new",13) && ApiKeyRequirement.requests==2;
  assert route(26,"acOnly",null,1).equals("0") && ApiKeyRequirement.requests==2;
  ApiKeyRequirement.available=true;
  route(2,"new","ac",900);
  choose("new",15);app.alarms.fail=true;
  assert route(2,"new","local",910).equals("2");
  assert AlarmPrompt.count==0;
  app.alarms.fail=false;
  assert route(2,"new","local",910).equals("1");
  String id=ScheduleAlarms.list(app,"pod")[0];
  assert AlarmPrompt.count==1;
  choose(id,16);route(2,id,"edited",915);
  route(4,id,null,0);route(2,id,"disabled",918);
  assert AlarmPrompt.count==1;
  ApiKeyRequirement.available=false;
  assert route(4,id,null,1).equals("2") && !ScheduleAlarms.get(app,"pod",id).enabled();
  assert route(4,id,null,0).equals("1") && ApiKeyRequirement.requests==3;
  ApiKeyRequirement.available=true;
  route(4,id,null,1);route(4,id,null,1);
  assert AlarmPrompt.count==2;
  choose("new",16);int token=Integer.parseInt(route(16,"new","failed",0));
  route(17,"new",null,token);route(6,"new",null,token);
  route(8,"acOnly",null,1);
  assert AlarmPrompt.count==2;
  save("new",15);assert AlarmPrompt.count==3;
  save("created",15);route(8,"created",null,0);
  assert AlarmPrompt.count==3;
  ApiKeyRequirement.available=false;
  assert route(26,"created",null,1).equals("2");
  assert route(26,"created",null,0).equals("0") && ApiKeyRequirement.requests==4;
  ApiKeyRequirement.available=true;
  route(8,"created",null,1);route(8,"created",null,1);
  assert AlarmPrompt.count==4;
  save("existing",16);assert AlarmPrompt.count==5;
  ScheduleTransport.enabled=false;save("disabled",16);
  ScheduleTransport.fail=true;save("failed",15);
  assert AlarmPrompt.count==5;
  ScheduleTransport.fail=false;ScheduleTransport.enabled=true;
  new ScheduleExecutor(app,new SchedulePreferences(app)).refresh("pod","failed");
  route(8,"failed",null,0);
  ScheduleTransport.enabled=false;broadcast("boot");broadcast("grant");
  assert app.alarms.exact.isEmpty();
  var original=new HashMap<>(app.alarms.fallback);
  assert original.keySet().equals(Set.of(id,"pod:created","pod:existing")):original;
  app.alarms.allowed=true;broadcast("grant");
  assert app.alarms.exact.equals(original) && app.alarms.fallback.isEmpty();
  assert AlarmPrompt.count==5;

  var prefs=app.getSharedPreferences("morphe_editor_alarms",0);
  var kept=ScheduleAlarms.get(app,"pod",id);
  long future=System.currentTimeMillis()+700_000;
  long past=System.currentTimeMillis()-500_000;
  var stale=new LocalRow("pod","mr_000000000000000000000001","missed",0,0,true,true,"UTC",past);
  prefs.edit().putString(stale.id(),stale.encode()).apply();
  ReactAlarm.legacy.add(new JSONObject().put("active",true).put("key","legacy").put("due",future));
  ReactAlarm.legacy.add(new JSONObject().put("active",true).put("key","stale").put("due",past));
  ScheduleAlarms.retryPlan(app,"pod","created");
  ScheduleAlarms.observePermissions(app);
  app.alarms.allowed=false;
  AlarmPermissions.repair.accept(app);
  assert app.alarms.exact.isEmpty();
  assert app.alarms.fallback.get("legacy")==future;
  assert app.alarms.fallback.get(id)==kept.due();
  assert !app.alarms.fallback.containsKey("stale") && !app.alarms.fallback.containsKey(stale.id());
  var plan=app.alarms.fallback.get("plan:pod:created");
  assert plan!=null;
  app.alarms.allowed=true;
  AlarmPermissions.repair.accept(app);
  AlarmPermissions.repair.accept(app);
  assert app.alarms.fallback.isEmpty();
  assert app.alarms.exact.get("plan:pod:created").equals(plan);
  assert app.alarms.exact.get(id)==kept.due();
  assert app.alarms.exact.size()==original.size()+2;
  assert AlarmPrompt.count==5;
 }
}'''
}
sources['app/sensibo/morphe/key/Geo'] = "class Geo { static boolean route(int op,String pod,String action,boolean enter){throw new AssertionError();} }"
with tempfile.TemporaryDirectory() as directory:
    root=Path(directory)
    # Execute queued plans synchronously while retaining the production planner and receiver.
    alarms=Path('android/ScheduleAlarms.java').read_text()
    sources['app/sensibo/morphe/key/ScheduleAlarms']=alarms.split(';',1)[1].replace(
        'ExecutorService WORK=Executors.newSingleThreadExecutor()', 'Executor WORK=Runnable::run')
    for name,body in sources.items():
        path=root/(name+'.java')
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_text('package '+name.rsplit('/',1)[0].replace('/','.')+';\n'+body)
    files=[*Path('src').glob('*.java'),'diagnostics/LogEvent.java','android/ScheduleEditor.java',
           'android/ScheduleExecutor.java','android/SchedulePreferences.java',*root.rglob('*.java')]
    subprocess.run(['javac','-cp',sys.argv[1],'-d',root,*files],check=True)
    subprocess.run(['java','-ea','-cp',str(root)+':'+sys.argv[1],'app.sensibo.morphe.key.TimedTest'],check=True)
print("Timed activation, failed saves, duplicate prevention, replan and grant upgrade passed.")
