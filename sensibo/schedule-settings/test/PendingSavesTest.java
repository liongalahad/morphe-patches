package app.sensibo.morphe.schedule;

import static app.sensibo.morphe.schedule.ScheduleRule.Action.*;

public final class PendingSavesTest {
    static void verify() {
        PendingSaves saves=new PendingSaves();
        for(String key:new String[]{"pod:new","pod:mr_0123456789abcdef01234567"}) {
            int old=saves.start(key,TURN_ON,true,"Tuesday",123,0);
            assert old>=10;
            assert saves.start(key,TURN_OFF,true,"Wednesday",456,1)==0;
            assert !saves.finish(key,old,"id",2); // GET before a verified success
            assert saves.await(key,old,null,3);
            assert !saves.await(key,old,"replacement",4);
            assert saves.find(key,old,5).sameEditor("Tuesday",123);
            assert !saves.find(key,old,5).sameEditor("Wednesday",123);
            assert !saves.find(key,old,5).sameEditor("Tuesday",456);
            assert !saves.busy(key,PendingSaves.TIMEOUT);
            long now=PendingSaves.TIMEOUT+1;
            int fresh=saves.start(key,TURN_OFF,true,"Wednesday",456,now);
            assert fresh>old;
            assert !saves.cancel(key,old);
            assert !saves.await(key,old,null,now);
            assert saves.await(key,fresh,"confirmed",now);
            assert !saves.finish(key,old,"confirmed",now);
            assert saves.find(key,fresh,now).action==TURN_OFF;
            assert !saves.finish(key,fresh,"unrelated",now);
            assert !saves.busy(key,now);
            int failed=saves.start(key,TURN_OFF,true,null,456,now);
            assert saves.await(key,failed,null,now);
            assert saves.cancel(key,failed);
            assert !saves.finish(key,failed,"late",now);
            int next=saves.start(key,TURN_ON,true,null,456,now);
            assert saves.await(key,next,null,now);
            assert saves.finish(key,next,"confirmed",now);
            assert !saves.finish(key,next,"confirmed",now);
        }
        System.out.println("Pending saves reject overlapping, stale, expired, duplicate and mismatched callbacks.");
    }
}
