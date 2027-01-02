"""Exercise the real Android key confirmation controller with synthetic keys only."""
from pathlib import Path
import subprocess
import tempfile

sources = {
    "android/content/Context": """public class Context {
 public static final int MODE_PRIVATE=0;
 public boolean attached;
 public final SharedPreferences prefs=new SharedPreferences();
 public SharedPreferences getSharedPreferences(String n,int m){if(!attached)throw new AssertionError("Context accessed before attachBaseContext");return prefs;}
}""",
    "android/content/SharedPreferences": """public class SharedPreferences {
 private final java.util.HashMap<String,String> values=new java.util.HashMap<>();
 public boolean contains(String k){return values.containsKey(k);}
 public String getString(String k,String d){return values.getOrDefault(k,d);}
 public Editor edit(){return new Editor();}
 public class Editor {
  public Editor clear(){values.clear();return this;}
  public Editor putString(String k,String s){values.put(k,s);return this;}
  public void apply(){}
 }
}""",
    "android/util/Base64": """public class Base64 {
 public static final int NO_WRAP=2;
 public static String encodeToString(byte[] b,int f){return java.util.Base64.getEncoder().encodeToString(b);}
}""",
    "android/content/Intent": """public class Intent {
 public static final String ACTION_VIEW="view";
 public static final int FLAG_ACTIVITY_REORDER_TO_FRONT=1,FLAG_ACTIVITY_SINGLE_TOP=2;
 public Intent(android.app.Activity owner,Class<?> destination){assert destination.getSimpleName().equals("MorpheSettings");}
 public Intent(String action,android.net.Uri route){assert route.toString().equals("sensibo:///deeplink/api_keys");}
 public Intent setClassName(Object owner,String name){assert name.equals("com.sensibo.app.MainActivity");return this;}
 public Intent addFlags(int flags){assert flags==3;return this;}
}""",
    "android/content/ActivityNotFoundException": "public class ActivityNotFoundException extends RuntimeException {}",
    "android/net/Uri": """public record Uri(String value){
 public static Uri parse(String value){return new Uri(value);}
 public String toString(){return value;}
}""",
    "android/os/Build": "public class Build {public static class VERSION {public static int SDK_INT=36;}}",
    "android/window/OnBackInvokedCallback": "public interface OnBackInvokedCallback {void onBackInvoked();}",
    "android/window/OnBackInvokedDispatcher": """public class OnBackInvokedDispatcher {
 public static final int PRIORITY_OVERLAY=1000000;
 public OnBackInvokedCallback current;
 public void registerOnBackInvokedCallback(int priority, OnBackInvokedCallback c){assert priority==PRIORITY_OVERLAY;current=c;}
 public void unregisterOnBackInvokedCallback(OnBackInvokedCallback c){assert current==c;current=null;}
}""",
    "android/os/Handler": """public class Handler {
 private static Runnable pending;
 public Handler(Looper looper){}
 public boolean post(Runnable task){pending=task;return true;}
 public void postDelayed(Runnable task,long time){throw new AssertionError();}
 public static void run(){Runnable task=pending;pending=null;task.run();}
}""",
    "android/os/Looper": "public class Looper {public static Looper getMainLooper(){return null;}}",
    "android/view/WindowManager": """public class WindowManager {
 public static class LayoutParams {public static final int FLAG_SECURE=1;}
 public static class BadTokenException extends RuntimeException {}
}""",
    "android/app/Activity": """public class Activity extends android.content.Context {
 final android.window.OnBackInvokedDispatcher dispatcher=new android.window.OnBackInvokedDispatcher();
 public android.window.OnBackInvokedDispatcher getOnBackInvokedDispatcher(){return dispatcher;}
 public boolean focused=true,started;
 public boolean isFinishing(){return false;}
 public boolean isDestroyed(){return false;}
 public boolean hasWindowFocus(){return focused;}
 public boolean popped;
 public void onBackPressed(){popped=true;}
 public void startActivity(android.content.Intent intent){started=true;}
}""",
    "android/app/AlertDialog": """import java.util.function.*;
public class AlertDialog {
 public static AlertDialog shown;
 public CharSequence message;
 public String positive;
 public boolean secure;
 private Activity owner;
 private Consumer<AlertDialog> dismissed;
 private BiConsumer<AlertDialog,Integer> allowed;
 public void setOwnerActivity(Activity activity){owner=activity;}
 public Activity getOwnerActivity(){return owner;}
 public void setOnDismissListener(Consumer<AlertDialog> callback){dismissed=callback;}
 public boolean isShowing(){return shown==this;}
 public void show(){shown=this;}
 public void dismiss(){shown=null;if(dismissed!=null)dismissed.accept(this);}
 public void confirm(){if(allowed!=null)allowed.accept(this,0);dismiss();}
 public AlertDialog getWindow(){return this;}
 public void addFlags(int flags){assert flags==1;secure=true;}
 public static class Builder {
  private final AlertDialog dialog=new AlertDialog();
  public Builder(Activity owner){}
  public Builder setTitle(String s){return this;}
  public Builder setMessage(CharSequence s){dialog.message=s;return this;}
  public Builder setNegativeButton(String s,Object o){return this;}
  public Builder setPositiveButton(String s,BiConsumer<AlertDialog,Integer> callback){dialog.positive=s;dialog.allowed=callback;return this;}
  public AlertDialog create(){return dialog;}
  public AlertDialog show(){dialog.show();return dialog;}
 }
}""",
    "app/sensibo/morphe/key/MorpheRoot": """import android.app.Activity;
class MorpheRoot {
 final Activity owner;
 MorpheRoot(Activity a){owner=a;}
 int dispatches, displays, hides;
 Runnable drawn;
 void show(){displays++;}
 static boolean enterFromDialog(Activity owner,android.app.AlertDialog source){return false;}
 void hide(){hides++;}
 void afterDraw(Runnable action){drawn=action;}
 void afterPickerFrame(Runnable action){action.run();}
 void dispatch(android.content.Intent intent) throws ReflectiveOperationException {dispatches++;}
}""",
    "app/sensibo/morphe/key/MorpheSettings": """import android.app.Activity;
class MorpheSettings extends Activity {
 static int returns;
 boolean movedToFront;
 void returnFromPicker(Activity from){movedToFront=true;}
 static void open(Activity owner,String title) {assert title.equals("Morphe");returns++;}
}""",
    "app/sensibo/morphe/key/KeyPickerFooter": """import android.app.Activity;
class KeyPickerFooter {
 static Runnable action;
 static KeyPickerFooter show(Activity owner,Runnable clear) {assert action==null;action=clear;return new KeyPickerFooter();}
 void remove(){assert action!=null;action=null;}
}""",
    "app/sensibo/morphe/key/KeyDialog": """import android.app.*;
class KeyDialog {
 static AlertDialog create(Activity owner,String title,CharSequence message,String action,Runnable accept,boolean cancel) {
  assert cancel==!action.equals("Hide");
  var builder=new AlertDialog.Builder(owner).setTitle(title).setMessage(message)
     .setPositiveButton(action,(dialog,which)->{if(accept!=null)accept.run();});
  if(cancel)builder.setNegativeButton("Cancel",null);
  var dialog=builder.create();
  dialog.setOwnerActivity(owner);
  return dialog;
 }
}""",
    "android/widget/Toast": """public class Toast {
 public static final int LENGTH_SHORT=0;
 public static Toast makeText(Object owner,String message,int duration){return new Toast();}
 public void show(){}
}""",
    "app/sensibo/morphe/key/ApiKeyFixture": """import android.app.*;
import android.os.Handler;
import java.util.Arrays;
class CredentialStore {
 static byte[] saved=new byte[]{'o'};
 static boolean fail;
 CredentialStore(android.content.Context a){if(!a.attached)throw new AssertionError("Credential storage accessed in Activity constructor");}
 boolean isSet(){return saved!=null;}
 byte[] encryptedRecord(){return saved.clone();}
 byte[] decryptRecord(byte[] record){return record.clone();}
 void save(byte[] key) throws Exception {
  if(fail)throw new IllegalStateException();
  saved=key.clone();
 }
 void clear(){saved=null;}
}
public class ApiKeyFixture {
 static boolean wiped(byte[] key){for(byte value:key)if(value!=0)return false;return true;}
 static void offer(byte[] key) throws Exception {
  dispatch(key,false);
 }
 static void dispatch(byte[] key,boolean reveal) throws Exception {
  var selection=NativeApiKeys.class.getDeclaredMethod("offer",byte[].class,boolean.class,String.class);
  selection.setAccessible(true);
  selection.invoke(null,key,reveal,"Bedroom");
 }
 static int beforePop() throws Exception {
  var intercept=NativeApiKeys.class.getDeclaredMethod("beforePickerPop");intercept.setAccessible(true);
  return (int)intercept.invoke(null);
 }
 static void route(int event) throws Exception {
  var changed=NativeApiKeys.class.getDeclaredMethod("routeChanged",int.class);
  changed.setAccessible(true);changed.invoke(null,event);Handler.run();
 }
 public static void main(String[] args) throws Exception {
  var owner=new Activity();
  NativeApiKeys.attach(owner); // Called from constructor before ContextWrapper has a base.
  owner.attached=true;
  NativeApiKeys.resume(owner);
  Handler.run(); // No native bridge in this host fixture.
  NativeApiKeys.open(owner);
  assert owner.started;
  assert beforePop()==0;
  route(3);assert KeyPickerFooter.action!=null;
  route(6);assert KeyPickerFooter.action==null;
  route(7);assert KeyPickerFooter.action!=null;
  route(5);assert KeyPickerFooter.action==null && MorpheSettings.returns==0;
  var settings=new MorpheRoot(owner);
  var installed=NativeApiKeys.class.getDeclaredField("installed");installed.setAccessible(true);installed.setBoolean(null,true);
  NativeApiKeys.enter(settings);NativeApiKeys.enter(settings);assert settings.dispatches==1;
  route(3);assert settings.hides==0;
  route(9);assert settings.hides==1;
  assert owner.getOnBackInvokedDispatcher().current!=null;
  route(6);assert owner.getOnBackInvokedDispatcher().current==null;
  route(7);assert owner.getOnBackInvokedDispatcher().current!=null;

  byte[] fake={'a','b','c'};
  byte[] invalid={'a',' ','b'};
  offer(invalid);
  assert wiped(invalid) && AlertDialog.shown==null && CredentialStore.saved[0]=='o';

  byte[] dismissal=fake.clone();
  offer(dismissal); Handler.run();
  assert AlertDialog.shown!=null && CredentialStore.saved[0]=='o';
  NativeApiKeys.stop(owner);
  assert wiped(dismissal) && AlertDialog.shown==null && CredentialStore.saved[0]=='o';

  NativeApiKeys.resume(owner);
  CredentialStore.fail=true;
  byte[] failed=fake.clone();
  offer(failed); Handler.run(); AlertDialog.shown.confirm();
  assert wiped(failed) && CredentialStore.saved[0]=='o';
  CredentialStore.fail=false;
  byte[] selected=fake.clone();
  offer(selected); Handler.run(); AlertDialog.shown.confirm();
  assert wiped(selected) && Arrays.equals(fake,CredentialStore.saved);
  assert ActiveKey.refresh(owner).equals("In use: Bedroom");
  Handler.run(); // Refresh the stock picker after a successful save.
  assert owner.popped;
  route(5);assert MorpheSettings.returns==0;route(3);
  assert !ActiveKey.match(owner, new byte[]{'z'}, "Bedroom");
  // A cold start reuses the label only with the exact encrypted record.
  var reset=ActiveKey.class.getDeclaredMethod("reset",String.class);reset.setAccessible(true);
  reset.invoke(null,"");
  assert ActiveKey.refresh(owner).equals("In use: Bedroom");
  CredentialStore.saved="legacy-key-9876".getBytes();
  assert ActiveKey.refresh(owner).equals("In use: ••••9876");
  assert !ActiveKey.match(owner,fake,"Bedroom");
  assert ActiveKey.match(owner,CredentialStore.saved,"Recovered name");
  assert ActiveKey.refresh(owner).equals("In use: Recovered name");
  offer(fake.clone());Handler.run();AlertDialog.shown.confirm();Handler.run();
  assert ActiveKey.refresh(owner).equals("In use: Bedroom");
  route(5);route(3);
  assert ActiveKey.match(owner, fake, "Renamed");
  assert ActiveKey.refresh(owner).equals("In use: Renamed");
  assert ActiveKey.match(owner, fake, "name abc");
  assert ActiveKey.refresh(owner).equals("In use: ••••");
  assert ActiveKey.mask("synthetic-secret-1234".getBytes()).equals("••••1234");
  assert ActiveKey.safeName("Søvn 旅行 💤",fake).equals("Søvn 旅行 💤");
  String longName="🔥".repeat(512);
  assert ActiveKey.safeName(longName,fake).codePointCount(0,ActiveKey.safeName(longName,fake).length())==128;
  assert ActiveKey.safeName(longName+"abc",fake).isEmpty();

  // Each explicit preview is independent. Hide, Back and leaving the app
  // dismiss and zero its display buffer while preserving the local selection.
  for(int closing=0;closing<3;closing++) {
   byte[] preview = new byte[512]; Arrays.fill(preview, (byte)'z');
   dispatch(preview,true); Handler.run();
   AlertDialog dialog=AlertDialog.shown;
   assert dialog!=null && dialog.secure && dialog.positive.equals("Hide");
   CharSequence display=dialog.message;
   assert display.length()==512 && wiped(preview);
   for(int i=0;i<display.length();i++)assert display.charAt(i)=='z';
   if(closing==0) dialog.confirm();
   else if(closing==1) dialog.dismiss();
   else NativeApiKeys.stop(owner);
   assert AlertDialog.shown==null && Arrays.equals(fake,CredentialStore.saved);
   for(int i=0;i<display.length();i++)assert display.charAt(i)==0;
  }
  NativeApiKeys.resume(owner);
  KeyPickerFooter.action.run(); AlertDialog.shown.dismiss();
  assert Arrays.equals(fake,CredentialStore.saved) && KeyPickerFooter.action!=null;
  KeyPickerFooter.action.run(); AlertDialog.shown.confirm(); Handler.run();
  assert CredentialStore.saved==null && KeyPickerFooter.action==null;
  route(5);route(3);
  assert MorpheSettings.returns==0 && KeyPickerFooter.action==null;
  // Claim Back before Flutter can expose its earlier route. The original
  // Activity is reordered, and duplicate Back during the transition is inert.
  owner.popped=false;
  assert owner.getOnBackInvokedDispatcher().current!=null;
  owner.getOnBackInvokedDispatcher().current.onBackInvoked();assert beforePop()==1;
  assert !owner.popped;
  Handler.run();
  assert settings.displays==1 && !owner.popped;
  NativeApiKeys.enter(settings);
  settings.drawn.run();assert owner.popped && beforePop()==2;
  route(5);assert settings.dispatches==2;
  route(9);assert settings.hides==1;
  route(3);assert settings.hides==2 && owner.getOnBackInvokedDispatcher().current!=null;
  assert beforePop()==1;Handler.run();settings.drawn.run();assert beforePop()==2;
  route(5);assert NativeApiKeys.canCloseParent(settings);
  for (int cycle=0;cycle<5;cycle++){
    CredentialStore.saved=fake.clone();
    NativeApiKeys.enter(settings);
    if(cycle%2==0){route(3);route(9);}else{route(9);route(3);}
    assert KeyPickerFooter.action!=null && !NativeApiKeys.canCloseParent(settings);
    if(cycle%2==0)owner.getOnBackInvokedDispatcher().current.onBackInvoked();else assert beforePop()==1;
    Handler.run();settings.drawn.run();assert beforePop()==2;
    route(5);assert KeyPickerFooter.action==null && NativeApiKeys.canCloseParent(settings);
  }
  CredentialStore.saved=null;
  assert ActiveKey.refresh(owner).equals("No key selected");
  for (int attempt=0;attempt<3;attempt++) {
    assert !ApiKeyRequirement.require(owner); Handler.run();
    var prompt=AlertDialog.shown;
    assert prompt!=null && prompt.positive.equals("Open API key settings");
    assert prompt.message.toString().contains("If no keys are available, tap +");
    assert !ApiKeyRequirement.require(owner); Handler.run(); assert AlertDialog.shown==prompt;
    if(attempt==2){owner.started=false;prompt.confirm();assert owner.started;}
    else prompt.dismiss();
    assert AlertDialog.shown==null && CredentialStore.saved==null;
  }
  NativeApiKeys.stop(owner);
  assert !ApiKeyRequirement.require(owner); Handler.run(); assert AlertDialog.shown==null;
  NativeApiKeys.resume(owner);
  CredentialStore.saved=fake.clone();
  assert ApiKeyRequirement.require(owner) && AlertDialog.shown==null;
 }
}""",
}

with tempfile.TemporaryDirectory() as directory:
    root = Path(directory)
    for name, body in sources.items():
        path = root / (name + ".java")
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(f"package {name.rsplit('/', 1)[0].replace('/', '.')};\n{body}")
    controller = Path(__file__).resolve().parents[1] / "android/NativeApiKeys.java"
    subprocess.run(["javac", "-d", root, controller, controller.with_name("ActiveKey.java"), controller.with_name("ApiKeyRequirement.java"), *root.rglob("*.java")], check=True)
    subprocess.run(["java", "-ea", "-cp", root, "app.sensibo.morphe.key.ApiKeyFixture"], check=True)
print("Native key controller: select, cancel, save failure, secure handoff, legacy matching, named status, switch, restart, redaction, reveal and clear passed.")
