package app.sensibo.morphe.schedule;

import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/** Owned by the synchronized editor. Tokens fit a compressed Dart Smi. */
public final class PendingSaves {
    public static final long TIMEOUT = 60_000;
    private final Map<String, Request> pending = new HashMap<>();
    private int next = 10; // 0..4 are ordinary bridge results, including errors.

    public static final class Request {
        public final int token;
        public final ScheduleRule.Action action;
        public final boolean create;
        private final long deadline;
        private final String name;
        private final int fields;
        private boolean waiting;
        private String hint;

        private Request(int token, ScheduleRule.Action action, boolean create,
                        String name, int fields, long now) {
            this.token=token;
            this.action=action;
            this.create=create;
            this.name=name;
            this.fields=fields;
            deadline=now+TIMEOUT;
        }
        public boolean waiting() { return waiting; }
        public boolean sameEditor(String currentName,int currentFields) {
            return waiting && fields>=0 && fields==currentFields && Objects.equals(name,currentName);
        }
    }

    public boolean busy(String key,long now) {
        Request r=pending.get(key);
        if(r!=null && now>=r.deadline) pending.remove(key);
        return pending.containsKey(key);
    }
    public int start(String key,ScheduleRule.Action action,boolean create,String name,int fields,long now) {
        if(busy(key,now) || next>999_999_999) return 0;
        int token=next++;
        pending.put(key,new Request(token,action,create,name,fields,now));
        return token;
    }
    public Request find(String key,int token,long now) {
        if(!busy(key,now)) return null;
        Request r=pending.get(key);
        return r.token==token?r:null;
    }
    public boolean cancel(String key,int token) {
        Request r=pending.get(key);
        if(r==null || r.token!=token) return false;
        pending.remove(key);
        return true;
    }
    // Only a verified success advances to refresh. A structured ID is a
    // constraint on the next GET, never evidence that a create is complete.
    public boolean await(String key,int token,String hint,long now) {
        Request r=find(key,token,now);
        if(r==null || !r.create || r.waiting) return false;
        r.waiting=true;
        r.hint=hint;
        return true;
    }
    public boolean finish(String key,int token,String candidate,long now) {
        Request r=find(key,token,now);
        if(r==null || !r.waiting) return false;
        pending.remove(key);
        return candidate!=null && candidate.matches("[A-Za-z0-9_-]{1,64}")
                && !candidate.equals("new") && !candidate.matches("mr_[0-9a-f]{24}")
                && (r.hint==null || r.hint.equals(candidate));
    }
}
