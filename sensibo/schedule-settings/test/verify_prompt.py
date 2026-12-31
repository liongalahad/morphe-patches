"""Run the actual post-save prompts against an in-memory Android UI fixture."""
import subprocess
from pathlib import Path
import tempfile

sources = {
'android/R': '''public class R { public static class style {
 public static final int Theme_Material_Dialog_Alert=1,Theme_Material_Light_Dialog_Alert=2;
}}''',
'android/content/res/Configuration': '''public class Configuration {
 public static final int UI_MODE_NIGHT_MASK=48,UI_MODE_NIGHT_YES=32;
 public int uiMode;
 public Configuration getConfiguration(){return this;}
}''',
'android/content/res/AssetManager': 'public class AssetManager {}',
'android/content/ActivityNotFoundException': 'public class ActivityNotFoundException extends RuntimeException {}',
'android/content/Intent': '''public class Intent {
 public final String action;
 public final android.net.Uri data;
 public Intent(String action, android.net.Uri data){this.action=action;this.data=data;}
 public Intent setPackage(String pkg){return this;}
}''',
'android/content/SharedPreferences': '''public class SharedPreferences {
 private final java.util.Map<String,Boolean> offered=new java.util.HashMap<>();
 public boolean getBoolean(String key, boolean fallback){return offered.getOrDefault(key,fallback);}
 public SharedPreferences edit(){return this;}
 public SharedPreferences putBoolean(String key, boolean value){offered.put(key,value);return this;}
 public SharedPreferences remove(String key){offered.remove(key);return this;}
 public void apply(){}
}''',
'android/graphics/Typeface': '''public class Typeface {
 public static Typeface createFromAsset(android.content.res.AssetManager assets, String name){return new Typeface();}
}''',
'android/net/Uri': '''public class Uri {
 public static Uri fromParts(String scheme, String value, String fragment){
  assert scheme.equals("package") && value.equals("com.sensibo.app"); return new Uri();
 }
}''',
'android/os/Looper': 'public class Looper {public static Looper getMainLooper(){return null;}}',
'android/os/Handler': '''public class Handler {
 static java.util.Queue<Runnable> queue=new java.util.ArrayDeque<>();
 public Handler(Looper looper){}
 public boolean post(Runnable action){return queue.add(action);}
 public static void flush(){while(!queue.isEmpty())queue.remove().run();}
}''',
'android/os/PowerManager': '''public class PowerManager {
 public boolean exempt;
 public boolean isIgnoringBatteryOptimizations(String name){return exempt;}
}''',
'android/provider/Settings': '''public class Settings {
 public static final String ACTION_REQUEST_SCHEDULE_EXACT_ALARM="android.settings.REQUEST_SCHEDULE_EXACT_ALARM";
 public static final String ACTION_APPLICATION_DETAILS_SETTINGS="android.settings.APPLICATION_DETAILS_SETTINGS";
}''',
'android/view/ViewTreeObserver': '''public class ViewTreeObserver {
 public interface OnWindowFocusChangeListener {void onWindowFocusChanged(boolean focused);}
 OnWindowFocusChangeListener listener;
 public void addOnWindowFocusChangeListener(OnWindowFocusChangeListener value){listener=value;}
 public void removeOnWindowFocusChangeListener(OnWindowFocusChangeListener value){if(listener==value) listener=null;}
 public void focus(boolean focused){if(listener!=null)listener.onWindowFocusChanged(focused);}
}''',
'android/view/Window': '''public class Window {
 final ViewTreeObserver tree=new ViewTreeObserver();
 public Window getDecorView(){return this;}
 public ViewTreeObserver getViewTreeObserver(){return tree;}
}''',
'android/view/WindowManager': 'public class WindowManager {public static class BadTokenException extends RuntimeException {}}',
'android/widget/Button': '''public class Button {
 public void setAllCaps(boolean value){}
 public void setTextColor(int color){}
 public void setTypeface(android.graphics.Typeface font){}
}''',
'android/widget/Toast': '''public class Toast {
 public static final int LENGTH_LONG=1;
 public static String message;
 public static Toast makeText(Object owner,String text,int duration){message=text;return new Toast();}
 public void show(){}
}''',
'android/app/AlarmManager': '''public class AlarmManager {
 public boolean allowed;
 public boolean canScheduleExactAlarms(){return allowed;}
}''',
'android/app/ActivityManager': '''public class ActivityManager {
 public boolean restricted;
 public boolean isBackgroundRestricted(){return restricted;}
}''',
'android/app/Activity': '''import android.content.*;
public class Activity {
 public static final int MODE_PRIVATE=0;
 public final AlarmManager manager=new AlarmManager();
 public final ActivityManager activity=new ActivityManager();
 public final android.os.PowerManager power=new android.os.PowerManager();
 public SharedPreferences preferences=new SharedPreferences();
 public boolean focus=true, direct=true, fallback=true, windowAvailable=true, services=true, alarmService=true, batteryServices=true;
 public Intent launched;
 private final android.view.Window window=new android.view.Window();
 public android.view.Window getWindow(){return window;}
 public void focus(boolean value){focus=value;window.getViewTreeObserver().focus(value);}
 public boolean isFinishing(){return false;}
 public boolean isDestroyed(){return false;}
 public boolean hasWindowFocus(){return focus;}
 public <T> T getSystemService(Class<T> type){
  Object service=type==AlarmManager.class?manager:type==ActivityManager.class?activity:power;
  boolean available=type==AlarmManager.class?alarmService:batteryServices;
  return services && available ? type.cast(service) : null;
 }
 public android.content.res.Configuration getResources(){return new android.content.res.Configuration();}
 public android.content.res.AssetManager getAssets(){return new android.content.res.AssetManager();}
 public String getPackageName(){return "com.sensibo.app";}
 public SharedPreferences getSharedPreferences(String name,int mode){return preferences;}
 public void startActivity(Intent intent){
  if (intent.action.endsWith("VIEW_ADVANCED_POWER_USAGE_DETAIL") ? !direct : !fallback)
   throw new ActivityNotFoundException();
  launched=intent;
 }
}''',
'android/app/AlertDialog': '''public class AlertDialog {
 public static final int BUTTON_POSITIVE=1, BUTTON_NEGATIVE=2, BUTTON_NEUTRAL=3;
 public static AlertDialog shown; public static int count;
 boolean showing; java.util.function.Consumer<AlertDialog> dismissed;
 public String title,message;
 public java.util.function.BiConsumer<AlertDialog,Integer> positive,negative,neutral;
 private Activity owner;
 public void setOwnerActivity(Activity activity){owner=activity;}
 public Activity getOwnerActivity(){return owner;}
 public void show(){
  if (!owner.windowAvailable) throw new android.view.WindowManager.BadTokenException();
  shown=this;showing=true;count++;
 }
 public boolean isShowing(){return showing;}
 public void dismiss(){showing=false;dismissed.accept(this);}
 public void setOnDismissListener(java.util.function.Consumer<AlertDialog> d){dismissed=d;}
 public android.widget.Button getButton(int position){return new android.widget.Button();}
 public static class Builder {
  AlertDialog dialog=new AlertDialog();
  public Builder(Activity owner,int style){}
  public Builder setTitle(String t){dialog.title=t;return this;}
  public Builder setMessage(String t){dialog.message=t;return this;}
  public Builder setNegativeButton(String text,java.util.function.BiConsumer<AlertDialog,Integer> action){
   assert text.equals("Not now");dialog.negative=action;return this;
  }
  public Builder setPositiveButton(String text,java.util.function.BiConsumer<AlertDialog,Integer> action){
   assert text.equals("Open settings") || text.equals("Battery settings");dialog.positive=action;return this;
  }
  public Builder setNeutralButton(String text,java.util.function.BiConsumer<AlertDialog,Integer> action){
   assert text.equals("Alarms");dialog.neutral=action;return this;
  }
  public AlertDialog create(){return dialog;}
 }
}''',
'app/sensibo/morphe/key/AlarmPermissions': '''class AlarmPermissions {
 static void refresh(android.app.Activity owner){}
 static Boolean exactAlarmsAllowed(android.app.Activity owner){
  var alarm=owner.getSystemService(android.app.AlarmManager.class);
  return alarm==null?null:alarm.canScheduleExactAlarms();
 }
}''',
'app/sensibo/morphe/key/PromptTest': '''import android.app.*;
import android.os.Handler;
import android.widget.Toast;
import static app.sensibo.morphe.key.BatteryPrompt.PermissionIndicator.*;
public class PromptTest {
 static void activate(boolean timed){
  if(timed) BatteryPrompt.timedActivated();
  else BatteryPrompt.activated();
  Handler.flush();
 }
 static void click(){
  var dialog=AlertDialog.shown;
  dialog.positive.accept(dialog,1);
  dialog.dismiss();
 }
 static void notNow(){
  var dialog=AlertDialog.shown;
  dialog.negative.accept(dialog,2);
  dialog.dismiss();
 }
 static void leave(Activity owner){
  owner.focus(false);
  AlarmPrompt.stop();
 }
 static void resume(Activity owner){
  AlarmPrompt.start(owner);
  BatteryPrompt.resume(owner);
  Handler.flush();
  owner.focus(true);
 }
 static void expect(int count,String title){
  assert AlertDialog.count==count : AlertDialog.count+" prompts instead of "+count;
  assert AlertDialog.shown.isShowing() && AlertDialog.shown.title.equals(title);
  assert AlertDialog.shown.neutral==null;
 }
 static void expectNoNew(int count){
  assert AlertDialog.count==count : AlertDialog.count+" prompts instead of "+count;
  assert AlertDialog.shown==null || !AlertDialog.shown.isShowing();
 }
 public static void main(String[] args){
  Activity owner=new Activity();
  AlarmPrompt.start(owner);
  owner.power.exempt=true;
  owner.manager.allowed=true;
  activate(true);
  expectNoNew(0);

  // Both permissions need attention and both older versions already recorded offers.
  owner.preferences.putBoolean("unrestricted_offered",true)
   .putBoolean("unrestricted_offered_v5",true).putBoolean("exact_alarms_offered_v5",true);
  owner.power.exempt=false;
  owner.manager.allowed=false;
  Runnable callback=AlarmPrompt.forActivation();
  callback.run();callback.run();Handler.flush();
  expect(1,"App battery usage");
  assert AlertDialog.shown.message.contains("Unrestricted");
  AlertDialog.shown.dismiss();
  callback.run();Handler.flush();
  leave(owner);
  resume(owner);
  expectNoNew(1);
  callback=AlarmPrompt.forActivation();
  callback.run();Handler.flush();
  expect(2,"App battery usage");
  AlertDialog.shown.dismiss();
  expectNoNew(2);

  // Returning without granting battery access ends this activation.
  activate(true);
  expect(3,"App battery usage");
  click();leave(owner);resume(owner);
  expectNoNew(3);
  owner.power.exempt=true;
  resume(owner);
  expectNoNew(3);

  // Unrestricted Battery can itself grant exact alarms.
  owner.power.exempt=false;
  activate(true);
  expect(4,"App battery usage");
  click();
  assert owner.launched.action.equals("android.settings.VIEW_ADVANCED_POWER_USAGE_DETAIL");
  owner.focus(true);
  expectNoNew(4);
  leave(owner);
  owner.power.exempt=true;
  owner.manager.allowed=true;
  resume(owner);
  expectNoNew(4);

  // Unrestricted without exact access needs the second prompt exactly once.
  owner.activity.restricted=true;
  owner.manager.allowed=false;
  activate(false);
  activate(true);
  expect(5,"App battery usage");
  click();leave(owner);
  owner.activity.restricted=false;
  resume(owner);
  expect(6,"Allow alarms & reminders?");
  click();
  assert owner.launched.action.equals("android.settings.REQUEST_SCHEDULE_EXACT_ALARM");
  leave(owner);resume(owner);
  expectNoNew(6);
  activate(false);
  expectNoNew(6);
  activate(true);
  expect(7,"Allow alarms & reminders?");
  AlertDialog.shown.dismiss();

  // Failing to open Settings and unknown service states both end the flow.
  owner.power.exempt=false;
  owner.direct=false;
  owner.fallback=false;
  activate(true);
  expect(8,"App battery usage");
  click();
  assert Toast.message.contains("Apps");
  leave(owner);
  owner.power.exempt=true;
  resume(owner);
  expectNoNew(8);
  owner.services=false;
  activate(true);
  expectNoNew(8);
  assert BatteryPrompt.batteryState(owner).indicator == UNKNOWN;
  assert forAlarm(BatteryPrompt.exactAlarmsAllowed(owner)) == UNKNOWN;
  owner.services=true;
  owner.batteryServices=false;
  assert forAlarm(BatteryPrompt.exactAlarmsAllowed(owner)) == CROSS;
  activate(true);
  expectNoNew(8);
  owner.batteryServices=true;
  owner.alarmService=false;
  activate(true);
  expectNoNew(8);
  owner.alarmService=true;

  // Untimed activation can offer battery settings only.
  owner.activity.restricted=true;
  owner.fallback=true;
  activate(false);
  expect(9,"App battery usage");
  click();
  assert owner.launched.action.equals("android.settings.APPLICATION_DETAILS_SETTINGS");
  assert Toast.message.contains("Unrestricted");
  leave(owner);
  owner.activity.restricted=false;
  resume(owner);
  expectNoNew(9);

  Runnable stale=AlarmPrompt.forActivation();
  leave(owner);resume(owner);
  stale.run();Handler.flush();
  expectNoNew(9);

  assert BatteryPrompt.batteryState(owner).indicator == CHECK;
  assert forAlarm(BatteryPrompt.exactAlarmsAllowed(owner)) == CROSS;
  owner.manager.allowed=true;
  owner.power.exempt=false;
  owner.windowAvailable=false;
  activate(true);
  expectNoNew(9);
  owner.windowAvailable=true;
  activate(true);
  expect(10,"App battery usage");
  AlertDialog.shown.dismiss();
  owner.activity.restricted=true;
  assert BatteryPrompt.batteryState(owner)==BatteryPrompt.BatteryState.RESTRICTED;
  assert BatteryPrompt.batteryState(owner).indicator == CROSS;
  assert forAlarm(BatteryPrompt.exactAlarmsAllowed(owner)) == CHECK;
  owner.activity.restricted=false;
  assert BatteryPrompt.batteryState(owner)==BatteryPrompt.BatteryState.OPTIMIZED;
  assert BatteryPrompt.batteryState(owner).indicator == CROSS;

  // Explicit Not now suppresses only the matching permission while it stays off.
  owner.manager.allowed=false;
  activate(true);
  expect(11,"App battery usage");
  notNow();
  leave(owner);resume(owner);
  activate(true);
  expectNoNew(11); // Dismissing battery explicitly does not fall back to an alarm prompt.
  owner.power.exempt=true;
  resume(owner);
  expectNoNew(11); // An idle resume observes the change without prompting.
  activate(true);
  expect(12,"Allow alarms & reminders?");
  notNow();
  leave(owner);resume(owner);
  activate(true);
  expectNoNew(12);

  owner.power.exempt=false;
  activate(true);
  expect(13,"App battery usage"); // The earlier Unrestricted observation reset battery suppression.
  AlertDialog.shown.dismiss();
  owner.power.exempt=true;
  owner.manager.allowed=true;
  resume(owner);
  expectNoNew(13);
  owner.manager.allowed=false;
  activate(true);
  expect(14,"Allow alarms & reminders?"); // The earlier exact grant reset alarm suppression.
  AlertDialog.shown.dismiss();
 }
}'''
}
with tempfile.TemporaryDirectory() as directory:
    root=Path(directory)
    for name,body in sources.items():
        path=root/(name+'.java')
        path.parent.mkdir(parents=True,exist_ok=True)
        path.write_text('package '+name.rsplit('/',1)[0].replace('/','.')+';\n'+body)
    subprocess.run(['javac','-d',root,'android/AlarmPrompt.java','../manager/android/BatteryPrompt.java',*root.rglob('*.java')],check=True)
    subprocess.run(['java','-ea','-cp',root,'app.sensibo.morphe.key.PromptTest'],check=True)
print("Post-save prompts passed: battery first, ignored legacy flags, retry on later activation, exact access gating, return, explicit Not now, reset on grant, duplicate callback, and Settings fallback.")
