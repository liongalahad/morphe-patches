package app.sensibo.morphe.key;

import org.json.JSONArray;
import org.json.JSONObject;
import java.util.Locale;
import java.util.regex.Pattern;

/** No location coordinates are collected by this extension. */
final class GeoDecision {
    private static final Pattern ID=Pattern.compile("[A-Za-z0-9_-]{1,96}");
    static boolean valid(String value){return value!=null && ID.matcher(value).matches();}
    static String location(String fence){
        if(fence==null || fence.length()>120)return null;
        int sep=fence.lastIndexOf('_');
        if(sep<1 || !fence.substring(sep+1).matches("[0-9]{1,7}(?:[.]0+)?"))return null;
        String id=fence.substring(0,sep);
        return valid(id)?id:null;
    }
    static JSONObject find(JSONArray pods,String id){
        if(pods==null||!valid(id))return null;
        JSONObject loc=null;
        for(int j=0;j<pods.length();j++){
            var p=pods.optJSONObject(j);
            if(p==null||!id.equals(p.opt("id")))continue;
            if(loc!=null)return null;
            loc=p.optJSONObject("location");
            if(loc==null)return null;
        }
        return loc;
    }
    static boolean matches(JSONObject loc,String expected){
        return loc!=null&&valid(expected)&&expected.equals(loc.isNull("id")?loc.opt("uid"):loc.opt("id"));
    }
    static boolean confirmed(JSONObject loc,String expected,boolean entering){
        if(!matches(loc,expected))return false;
        String occupancy=loc.optString("occupancy","").toLowerCase(Locale.ROOT);
        // Unknown, unavailable or occupied by another member must never turn it off.
        return entering ? occupancy.equals("me") :
                occupancy.equals("none") || occupancy.equals("empty") || occupancy.equals("nobody") || occupancy.equals("no one");
    }
}
