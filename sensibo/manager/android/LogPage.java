package app.sensibo.morphe.key;

import android.app.Activity;
import android.app.AlertDialog;
import android.view.View;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.PersistableBundle;
import android.view.Gravity;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

final class LogPage {
    private LogPage() {}

    static void addRow(Activity activity, LinearLayout page) {
        boolean night = (activity.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        addRow(activity, page, "Logs", night, () -> show(activity, night));
        // Use the same list as the legacy manager, including disabled rules.
        // Native schedule rows are stored separately and never appear here.
        LinearLayout legacy = ReactAlarm.list(activity).isEmpty() ? null :
                addRow(activity, page, "Phone schedules", night, () -> new Morphe(activity, night).schedules());
        if (legacy != null) page.getViewTreeObserver().addOnWindowFocusChangeListener(focused -> {
            if (focused && ReactAlarm.list(activity).isEmpty()) legacy.setVisibility(View.GONE);
        });
    }

    private static LinearLayout addRow(Activity activity, LinearLayout page, String title, boolean night, Runnable action) {
        return ((MorpheSettings)activity).row(page,title,action);
    }
    static void show(Activity activity){MorpheSettings.open(activity,"Logs");}
    private static void show(Activity activity,boolean night){show(activity);}
    static Runnable content(MorpheSettings a,LinearLayout page){
        Telemetry.log(LogEvent.LOG_OPEN);
        var body=a.text("Loading logs…",13,MorpheSettings.INK,"Regular");
        body.setTextIsSelectable(true);body.setPadding(a.dp(16),a.dp(16),a.dp(16),a.dp(16));
        var scroll=new ScrollView(a);scroll.addView(body);
        page.addView(scroll,new LinearLayout.LayoutParams(-1,0,1));
        var buttons=new LinearLayout(a);page.addView(buttons);
        var copy=a.button(buttons,"Copy",()->{
            var item=ClipData.newPlainText("Morphe Logs",body.getText());
            var flags=new PersistableBundle();flags.putBoolean("android.content.extra.IS_SENSITIVE",true);
            item.getDescription().setExtras(flags);
            a.getSystemService(ClipboardManager.class).setPrimaryClip(item);
            Toast.makeText(a,"Logs copied",Toast.LENGTH_SHORT).show();
        });
        copy.setEnabled(false);
        java.util.function.Consumer<String> render=text->{
            if(a.isDestroyed()||a.isFinishing())return;
            copy.setEnabled(text!=null&&!text.isEmpty());
            String display=text==null?"Logs are unavailable.":text.isEmpty()?"No entries yet.":text;
            if(display.contentEquals(body.getText()))return;
            boolean follow=!scroll.canScrollVertically(1);
            body.setText(display);if(follow)scroll.post(()->scroll.scrollTo(0,body.getHeight()));
        };
        a.button(buttons,"Clear",()->new AlertDialog.Builder(a).setTitle("Clear logs?")
            .setNegativeButton("Cancel",null).setPositiveButton("Clear",(d,w)->Telemetry.clear(render)).show());
        Handler updates=new Handler(Looper.getMainLooper());
        Runnable refresh=new Runnable(){public void run(){
            if(!a.isDestroyed()&&!a.isFinishing()){
                if(!a.isChangingConfigurations())Telemetry.read(render);
                updates.postDelayed(this,2000);
            }
        }};
        refresh.run();
        return ()->updates.removeCallbacks(refresh);
    }
}
