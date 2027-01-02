package app.sensibo.morphe.schedule;

import java.util.Locale;

/** The confirmation belongs to one Flutter dialog. No pending authorization is persisted. */
public final class EnableConfirmation {
    private EnableConfirmation() {}
    public static String[] labels(int fields,ScheduleRule.Action action) {
        if(fields<0 || fields>>>8>=1440) throw new IllegalArgumentException();
        int minute=fields>>>8;
        String power=(fields&128)!=0?"On":"Off";
        int hour=minute/60;
        String time=String.format(Locale.ROOT,"%d:%02d %s",
                hour%12==0?12:hour%12,minute%60,hour<12?"AM":"PM");
        StringBuilder days=new StringBuilder();
        String[] names={"Mon","Tue","Wed","Thu","Fri","Sat","Sun"};
        for(int d=0;d<7;d++) if((fields&(1<<d))!=0) {
            if(days.length()>0) days.append(", ");
            days.append(names[d]);
        }
        if(days.length()==0) days.append("Once");
        int marker=10+fields*4+action.ordinal();
        return new String[]{Integer.toString(marker),
                "Save and enable schedule?\nAC "+power+" at "+time+" · "+days,
                "Save and enable","Cancel"};
    }
    public static boolean approved(int code, ScheduleRule.Action action) {
        return code==-10-action.ordinal();
    }
}
