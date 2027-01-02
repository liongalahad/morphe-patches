package app.sensibo.morphe.key;
import android.content.*;
import android.graphics.*;
import android.view.*;
import android.widget.*;
import static app.sensibo.morphe.key.MorpheSettings.*;
final class MorpheUi extends ContextWrapper {
    MorpheUi(Context context){super(context);}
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
    LinearLayout row(LinearLayout page,String name,TextView status,Runnable click){
        LinearLayout row=new LinearLayout(this);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(20),0,dp(15),0);row.setMinimumHeight(dp(71));
        int mark=name.equals("Sensibo API key")?3:name.equals("Logs")?4:name.equals("App battery usage")?6:name.equals("Background permissions")?7:5;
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
    final class Mark extends View {
        final int shape; final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
        Mark(int shape,int color){super(MorpheUi.this);this.shape=shape;paint.setColor(color);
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
    LinearLayout page(String title,Runnable exit){
        var page=new LinearLayout(this);page.setOrientation(LinearLayout.VERTICAL);page.setBackgroundColor(SURFACE);
        var toolbar=new LinearLayout(this);toolbar.setGravity(Gravity.CENTER_VERTICAL);toolbar.setBackgroundColor(GREEN);
        toolbar.setElevation(dp(4));
        Mark back=new Mark(0,Color.WHITE);back.setContentDescription("Back");press(back,exit);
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
        return page;
    }
}
