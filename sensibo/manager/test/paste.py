"""Execute the actual paste callback body with a synthetic clipboard and password field."""
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
text=Path('manager/android/MorpheSettings.java').read_text()
body=text.split('press(paste,()->{',1)[1].split('        });',1)[0]
valid=text.split('    static boolean valid(',1)[1].split('\n',1)[0]
assert text.count('getPrimaryClip()')==1 and 'getPrimaryClip()' in body
assert text.index('input.setTransformationMethod(')>text.index('input.setSingleLine()')
assert 'FLAG_SECURE' in text and 'input.setSaveEnabled(false)' in text
assert 'onStop(' not in text and 'onPause(' not in text
java='''
class TestPaste {
 static boolean valid('''+valid+'''
 static class Field {String value="unchanged",err;int cursor;
   void setError(String s){err=s;}void setText(String s){value=s;}void setSelection(int n){cursor=n;}}
 static class ClipData {
   String raw;int count;
   ClipData(String raw,int count){this.raw=raw;this.count=count;}
   int getItemCount(){return count;}ClipData getItemAt(int i){assert i==0;return this;}
   CharSequence getText(){return raw;}}
 static class ClipboardManager {
   int touches;ClipData data;boolean fail;
   ClipData getPrimaryClip(){touches++;if(fail)throw new SecurityException();return data;}}
 static ClipboardManager service=new ClipboardManager();
 static ClipboardManager getSystemService(Class<?> klass){return service;}
 static Field input=new Field();
 static void paste(){'''+body+'''}
 public static void main(String[]args){
  assert service.touches==0;
  for(ClipData d:new ClipData[]{null,new ClipData(" ",1),new ClipData("a b",1),new ClipData(null,1),
       new ClipData("example",2),new ClipData("a".repeat(513),1)}) {
     service.data=d;paste();assert input.value.equals("unchanged")&&input.err!=null;
  }
  service.fail=true;paste();assert input.value.equals("unchanged")&&input.err!=null;
  service.fail=false;service.data=new ClipData("  synthetic-key_1  ",1);paste();
  assert input.value.equals("synthetic-key_1")&&input.cursor==15&&input.err==null;
  assert service.touches==8;
 }
}
'''
with TemporaryDirectory() as tmp:
 f=Path(tmp)/'TestPaste.java';f.write_text(java)
 subprocess.run(['javac',f],check=True)
 subprocess.run(['java','-ea','-cp',tmp,'TestPaste'],check=True)
print('Paste callback passed synthetic key, selection, null, denied, multiple items, whitespace and oversized input.')
