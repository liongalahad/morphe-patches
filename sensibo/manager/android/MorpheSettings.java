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
        void appendRows(MorpheSettings owner, LinearLayout list);
        Runnable openLogs(MorpheSettings owner, LinearLayout page);
    }

    static Additions additions;
    private static final String BACKGROUND_PERMISSIONS="Background permissions";
    private View clearKeyRow;
    private View keyRow;
    private TextView keyStatus;
    private Runnable stopLogs;
    private Runnable refreshPermissionRows;
    public static void attach(Activity a){ owner=new WeakReference<>(a); NativeApiKeys.attach(a); }
    public static void requestShow(){ MAIN.post(()->open(owner.get(),"Morphe")); }
    static void open(Activity a,String title) {
        if(a!=null && !a.isDestroyed() && !a.isFinishing())
            a.startActivity(new Intent(a,MorpheSettings.class).putExtra("page",title));
    }
    int dp(int n){return Math.round(n*getResources().getDisplayMetrics().density);}
    TextView text(String label,int size,int color,String weight){
        var view=new TextView(this);
        view.setText(label);view.setTextSize(size);view.setTextColor(color);
        view.setTypeface(Typeface.createFromAsset(getAssets(),"flutter_assets/lib/assets/fonts/Montserrat-"+weight+".ttf"));
        view.setIncludeFontPadding(false);
        return view;
    }
    void press(View v,Runnable click){
        var attr=new android.util.TypedValue();
        if(getTheme().resolveAttribute(android.R.attr.selectableItemBackground,attr,true))v.setBackgroundResource(attr.resourceId);
        v.setFocusable(true);v.setOnClickListener(ignored->click.run());
    }
    LinearLayout row(LinearLayout page,String name,Runnable click){
        return row(page,name,null,click);
    }
    private LinearLayout row(LinearLayout page,String name,TextView status,Runnable click){
        LinearLayout row=new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(20),0,dp(15),0);row.setMinimumHeight(dp(71));
        int mark=name.equals("Sensibo API key")?3:name.equals("Logs")?4:name.equals("App battery usage")?6:name.equals(BACKGROUND_PERMISSIONS)?7:5;
        var glyph=new Mark(mark,GREEN);row.addView(glyph,dp(35),dp(36));
        var space=new Space(this);row.addView(space,dp(11),1);
        var labels=new LinearLayout(this);labels.setOrientation(LinearLayout.VERTICAL);
        labels.setPadding(0,dp(9),0,dp(9));
        labels.addView(text(name,20,INK,"Light"));
        if(status!=null){
            status.setPadding(0,dp(5),0,0);
            labels.addView(status);
        }
        row.addView(labels,new LinearLayout.LayoutParams(0,-2,1));
        row.addView(new Mark(1,0xffc35877),dp(24),dp(32));
        row.setContentDescription(name);row.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_YES);
        for(int i=0;i<row.getChildCount();i++)row.getChildAt(i).setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        press(row,click);var group=new LinearLayout(this);group.setOrientation(LinearLayout.VERTICAL);
        group.addView(row);page.addView(group);
        View divider=new View(this);divider.setBackgroundColor(0xffe9e9e9);
        var rule=new LinearLayout.LayoutParams(-1,dp(1));rule.setMargins(dp(20),dp(6),dp(20),dp(6));
        group.addView(divider,rule);
        return group;
    }
    private final class Mark extends View {
        final int shape; final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
        Mark(int shape,int color){super(MorpheSettings.this);this.shape=shape;paint.setColor(color);
            paint.setStyle(Paint.Style.STROKE);paint.setStrokeWidth(2);paint.setStrokeJoin(Paint.Join.ROUND);}
        @Override protected void onDraw(Canvas c){
            c.translate(getWidth()/2f,getHeight()/2f);c.scale(dp(24)/24f,dp(24)/24f);
            Path p=new Path();
            if(shape==0){paint.setStrokeWidth(3.4f);p.moveTo(5,-13);p.lineTo(-6,-2);p.lineTo(5,9);}
            else if(shape==1){paint.setStrokeWidth(2.5f);p.moveTo(-5,-9);p.lineTo(4,0);p.lineTo(-5,9);}
            else if(shape==3){
                c.scale(1.16f,1.16f);paint.setStrokeWidth(1.8f);p.addCircle(-5,-1,5,Path.Direction.CW);
                p.moveTo(0,-1);p.lineTo(11,-1);p.moveTo(6,-1);p.lineTo(6,3);p.moveTo(10,-1);p.lineTo(10,2);
                p.addCircle(-6,-1,0.8f,Path.Direction.CW);
            } else if(shape==4){
                c.scale(1.12f,1.12f);p.addRoundRect(-8,-10,8,10,2,2,Path.Direction.CW);
                for(int y=-5;y<6;y+=5){p.moveTo(-5,y);p.lineTo(y==5?1:5,y);}
            } else if(shape==6){
                p.addRoundRect(-9,-6,7,6,1.5f,1.5f,Path.Direction.CW);
                p.moveTo(7,-2);p.lineTo(10,-2);p.lineTo(10,2);p.lineTo(7,2);
            } else if(shape==7){
                p.addRoundRect(-10,-7,10,7,2,2,Path.Direction.CW);
                p.moveTo(-5,0);p.lineTo(-1,3);p.lineTo(6,-4);
            } else if(shape==5){
                p.addCircle(0,1,9,Path.Direction.CW);p.moveTo(0,-5);p.lineTo(0,1);p.lineTo(4,4);
            } else {p.moveTo(-4,-8);p.lineTo(-8,-8);p.lineTo(-8,10);p.lineTo(8,10);p.lineTo(8,-8);
                p.lineTo(4,-8);p.addRoundRect(-4,-10,4,-6,1,1,Path.Direction.CW);
                p.moveTo(-4,-1);p.lineTo(4,-1);p.moveTo(-4,4);p.lineTo(2,4);}
            c.drawPath(p,paint);
        }
    }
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
        var page=new LinearLayout(this);page.setOrientation(LinearLayout.VERTICAL);page.setBackgroundColor(SURFACE);
        var toolbar=new LinearLayout(this);toolbar.setGravity(Gravity.CENTER_VERTICAL);toolbar.setBackgroundColor(GREEN);
        toolbar.setElevation(dp(4));
        Mark back=new Mark(0,Color.WHITE);back.setContentDescription("Back");press(back,this::finish);
        toolbar.addView(back,dp(56),dp(80));
        var caption=text(title,20,Color.WHITE,"SemiBold");caption.setAccessibilityHeading(true);
        caption.setGravity(Gravity.CENTER);caption.setSingleLine();caption.setEllipsize(android.text.TextUtils.TruncateAt.END);
        toolbar.addView(caption,new LinearLayout.LayoutParams(0,dp(80),1));
        toolbar.addView(new Space(this),dp(56),dp(80));
        page.addView(toolbar,-1,-2);
        page.setOnApplyWindowInsetsListener((v,in)->{
            var bars=in.getInsets(WindowInsets.Type.systemBars()|WindowInsets.Type.displayCutout()|WindowInsets.Type.ime());
            toolbar.setPadding(bars.left,bars.top,bars.right,0);
            page.setPadding(0,0,0,bars.bottom);
            return in;
        });
        if("Logs".equals(title) && additions!=null)stopLogs=additions.openLogs(this,page);
        else {
            var scroll=new ScrollView(this);var list=new LinearLayout(this);list.setOrientation(LinearLayout.VERTICAL);
            scroll.addView(list);page.addView(scroll,-1,-1);
            if(BACKGROUND_PERMISSIONS.equals(title))addPermissionRows(list);
            else {
                keyStatus=text("",14,0xff5c5c5c,"Regular");
                keyRow=row(list,"Sensibo API key",keyStatus,()->NativeApiKeys.open(this)).getChildAt(0);
                clearKeyRow=row(list,"Clear saved API key",()->NativeApiKeys.clear(this,this::refreshKeyStatus));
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
        clearKeyRow.setVisibility(new CredentialStore(this).isSet()?View.VISIBLE:View.GONE);
    }
    @Override protected void onDestroy(){
        BatteryPrompt.stop(this);
        if(stopLogs!=null)stopLogs.run();
        super.onDestroy();
    }
}
