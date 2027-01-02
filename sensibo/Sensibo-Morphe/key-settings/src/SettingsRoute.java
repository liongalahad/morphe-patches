package app.sensibo.morphe.key;

import org.json.JSONException;
import org.json.JSONObject;

final class SettingsRoute {
    private static final String ROUTE = "/settings";

    private SettingsRoute() {}

    static Boolean status(String payload) {
        try {
            JSONObject message = new JSONObject(payload);
            if (!"routeInformationUpdated".equals(message.optString("method"))) {
                return null;
            }
            JSONObject arguments = message.optJSONObject("args");
            if (arguments == null || !(arguments.opt("uri") instanceof String)) {
                return null;
            }
            return ROUTE.equals(arguments.optString("uri"));
        } catch (JSONException ignored) {
            return null;
        }
    }
}
