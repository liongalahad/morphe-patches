package app.sensibo.morphe.key;

import android.app.Activity;
import android.content.*;
import android.graphics.*;
import android.graphics.drawable.Drawable;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.lang.ref.WeakReference;

public final class MorpheSettings extends Activity {
    static final int GREEN=0xff21c1a2, INK=0xff212121, SURFACE=0xfffafafa;
    private static final Handler MAIN=new Handler(Looper.getMainLooper());
    private static WeakReference<Activity> owner=new WeakReference<>(null);
    interface Additions {
        void appendRows(Activity owner, LinearLayout list);
        Runnable openLogs(MorpheSettings owner, LinearLayout page);
    }

    static Additions additions;
    private static final String BACKGROUND_PERMISSIONS="Background permissions";
    private View keyRow;
    private TextView keyStatus;
    private Runnable stopLogs;
    private Runnable refreshPermissionRows;
    public static void attach(Activity a){ owner=new WeakReference<>(a); NativeApiKeys.attach(a); }
    public static void requestShow(){ MAIN.post(()->MorpheRoot.open(owner.get())); }
    static void open(Activity a,String title) {
        if(a!=null && !a.isDestroyed() && !a.isFinishing())
            a.startActivity(new Intent(a,MorpheSettings.class).putExtra("page",title));
    }
    private MorpheUi ui;
    int dp(int n){return ui.dp(n);}
    TextView text(String value,int size,int color,String weight){return ui.text(value,size,color,weight);}
    void press(View view,Runnable action){ui.press(view,action);}
    LinearLayout row(LinearLayout list,String name,Runnable action){return ui.row(list,name,action);}
    private LinearLayout row(LinearLayout list,String name,TextView status,Runnable action){return ui.row(list,name,status,action);}
    @Override public void onCreate(Bundle state){
        super.onCreate(state);
        String title=getIntent().getStringExtra("page");
        if(title==null)title="Morphe";
        getWindow().setDecorFitsSystemWindows(false);
        getWindow().setStatusBarColor(Color.TRANSPARENT);
        getWindow().setNavigationBarColor(Color.TRANSPARENT);
        if("Sensibo API key".equals(title)){
            NativeApiKeys.open(this);
            finish();
            return;
        }
        ui=new MorpheUi(this);
        var page=ui.page(title,this::finish);
        if("Logs".equals(title) && additions!=null)stopLogs=additions.openLogs(this,page);
        else {
            var scroll=new ScrollView(this);var list=new LinearLayout(this);list.setOrientation(LinearLayout.VERTICAL);
            scroll.addView(list);page.addView(scroll,-1,-1);
            if(BACKGROUND_PERMISSIONS.equals(title))addPermissionRows(list);
            else {
                keyStatus=text("",14,0xff5c5c5c,"Regular");
                keyRow=row(list,"Sensibo API key",keyStatus,()->NativeApiKeys.open(this)).getChildAt(0);
                row(list,BACKGROUND_PERMISSIONS,()->open(this,BACKGROUND_PERMISSIONS));
                if(additions!=null)additions.appendRows(this,list);
            }
        }
        setContentView(page);
        getWindow().getInsetsController().setSystemBarsAppearance(WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS,WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS);
        page.requestApplyInsets();
    }
    private void addPermissionRows(LinearLayout list){
        var battery=text("",14,0xff5c5c5c,"Regular");
        var alarms=text("",14,0xff5c5c5c,"Regular");
        var batteryRow=permissionRow(list,"App battery usage",battery,()->BatteryPrompt.openBatterySettings(this));
        var alarmRow=permissionRow(list,"Alarms & reminders",alarms,()->BatteryPrompt.openAlarmSettings(this));
        refreshPermissionRows=()->{
            var batteryState = BatteryPrompt.batteryState(this);
            var alarmIndicator = BatteryPrompt.PermissionIndicator.forAlarm(BatteryPrompt.exactAlarmsAllowed(this));
            String alarmState = switch (alarmIndicator) {
                case CHECK -> "Allowed";
                case CROSS -> "Not allowed";
                case UNKNOWN -> "Status unavailable";
            };
            showPermissionStatus(batteryRow, battery, "App battery usage", batteryState.label, batteryState.indicator);
            showPermissionStatus(alarmRow, alarms, "Alarms & reminders", alarmState, alarmIndicator);
        };
    }
    private View permissionRow(LinearLayout list,String title,TextView status,Runnable click){
        return row(list,title,status,click).getChildAt(0);
    }

    private void showPermissionStatus(View row, TextView status, String title, String label,
                                      BatteryPrompt.PermissionIndicator indicator) {
        status.setText(label);
        var icon = new PermissionIcon(indicator);
        icon.setBounds(0, 0, dp(18), dp(18));
        status.setCompoundDrawablePadding(dp(6));
        status.setCompoundDrawablesRelative(icon, null, null, null);
        row.setContentDescription(title + ", " + label);
    }

    private static final class PermissionIcon extends Drawable {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path symbol = new Path();

        PermissionIcon(BatteryPrompt.PermissionIndicator indicator) {
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(1.7f);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            switch (indicator) {
                case CHECK -> {
                    paint.setColor(0xff14734d);
                    symbol.moveTo(5, 9);
                    symbol.lineTo(8, 12);
                    symbol.lineTo(13, 6);
                }
                case CROSS -> {
                    paint.setColor(0xffb52838);
                    symbol.moveTo(6, 6);
                    symbol.lineTo(12, 12);
                    symbol.moveTo(12, 6);
                    symbol.lineTo(6, 12);
                }
                case UNKNOWN -> {
                    paint.setColor(0xff616161);
                    symbol.moveTo(6, 9);
                    symbol.lineTo(12, 9);
                }
            }
        }

        @Override public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            int saved = canvas.save();
            canvas.translate(bounds.left, bounds.top);
            canvas.scale(bounds.width() / 18f, bounds.height() / 18f);
            canvas.drawCircle(9, 9, 7.8f, paint);
            canvas.drawPath(symbol, paint);
            canvas.restoreToCount(saved);
        }

        @Override public void setAlpha(int alpha) {
            paint.setAlpha(alpha);
            invalidateSelf();
        }

        @Override public void setColorFilter(ColorFilter filter) {
            paint.setColorFilter(filter);
            invalidateSelf();
        }

        @Override public int getOpacity() {
            return PixelFormat.TRANSLUCENT;
        }
    }
    @Override protected void onResume(){
        super.onResume();
        AlarmPermissions.refresh(this);
        refreshKeyStatus();
        if(refreshPermissionRows!=null)refreshPermissionRows.run();
    }
    @Override public void onWindowFocusChanged(boolean focused){
        super.onWindowFocusChanged(focused);
        if(focused&&refreshPermissionRows!=null)refreshPermissionRows.run();
    }
    TextView button(LinearLayout parent,String name,Runnable action){
        TextView button=text(name,15,0xff007d68,"SemiBold");
        button.setGravity(Gravity.CENTER);
        press(button,action);
        parent.addView(button,new LinearLayout.LayoutParams(0,dp(52),1));
        return button;
    }
    private void refreshKeyStatus(){
        if(keyRow==null)return;
        String status=ActiveKey.refresh(this);
        keyStatus.setText(status);
        keyRow.setContentDescription("Sensibo API key, "+status);
    }
    @Override protected void onDestroy(){
        BatteryPrompt.stop(this);
        if(stopLogs!=null)stopLogs.run();
        super.onDestroy();
    }
}
