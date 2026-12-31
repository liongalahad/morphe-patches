package app.sensibo.morphe.key;

/** Only these labels can appear in stored diagnostics. */
enum LogEvent {
    GEO_IN("Geofence · Arrival enabled"),
    GEO_OUT("Geofence · Departure enabled"),
    GEO_CLEAR("Geofence · Action removed"),
    GEO_WAIT("Geofence · Someone is still home, waiting for a location update"),
    GEO_ENTER("Geofence · Native entry accepted"),
    GEO_EXIT("Geofence · Native exit accepted"),
    GEO_READ_OK("Geofence · Device location and occupancy available"),
    GEO_READ_FAILED("Geofence · API request or location check failed"),
    GEO_SKIPPED("Geofence · Location or occupancy unconfirmed, no change"),
    GEO_ON("Geofence · Climate React On accepted"),
    GEO_OFF("Geofence · Climate React Off accepted"),
    APP_START("App · Sensibo view entered"),
    APP_STOP("App · Sensibo view left"),
    ROUTE_SETTINGS("Navigation · Settings"),
    ROUTE_OTHER("Navigation · Other screen"),
    MORPHE_OPEN("Settings · Morphe opened"),
    LOG_OPEN("Settings · Logs opened"),
    KEY_SET("API key · Saved"),
    KEY_CLEARED("API key · Cleared"),
    KEY_CHANGED("API key · Stored key file changed"),
    KEY_OPEN("API key · Editor opened"),
    KEY_PRESENT("API key · Present"),
    KEY_ABSENT("API key · Missing"),
    NATIVE_READY("Power sync · Native bridge ready"),
    POWER_OPT_ON("Power sync · Enable selected"),
    POWER_OPT_OFF("Power sync · Disable selected"),
    POWER_ON("Power sync · Enabled"),
    POWER_OFF("Power sync · Disabled"),
    POWER_CHECKBOX_STATE("Power sync · Checkbox state read"),
    POWER_PERSIST_FAILED("Power sync · Could not save checkbox"),
    POWER_NEEDS_KEY("Power sync · API key required"),
    POWER_CANCELLED("Power sync · Pending check cancelled"),
    POWER_STREAM_CHANGED("Power sync · Stream signalled a change"),
    POWER_STREAM_UNRELATED("Power sync · Unrelated stream event skipped"),
    POWER_MERGED("Power sync · Event joined a pending check"),
    POWER_HTTP_SUCCESS("Power sync · API returned a success status"),
    POWER_HTTP_CLIENT("Power sync · API rejected a request"),
    POWER_HTTP_SERVER("Power sync · API server returned an error"),
    POWER_HTTP_OTHER("Power sync · API returned an unexpected status"),
    POWER_STOCK_FAILED("Power sync · Native bridge could not initialize"),
    LEGACY_SCHEDULE_ALARM("Phone schedule · Alarm receiver invoked"),
    LEGACY_SCHEDULE_FAILED("Phone schedule · Action failed"),
    LEGACY_SCHEDULE_SAVED("Phone schedule · Saved"),
    LEGACY_SCHEDULE_TOGGLE("Phone schedule · Climate React toggle attempted"),
    POWER_MANUAL("Power sync · Manual power completion queued"),
    POWER_REFRESH("Power sync · Refreshed configuration"),
    STREAM_WAIT("Power sync · Stream unavailable"),
    STREAM_READY("Power sync · Event stream connected"),
    STREAM_BAD("Power sync · Malformed event skipped"),
    POWER_HISTORY("Power sync · Looking for a confirmed manual transition"),
    POWER_NO_ELIGIBLE("Power sync · History entry was ineligible"),
    POWER_NO_NEW("Power sync · No new confirmed transition"),
    POWER_RATE_LIMIT("Power sync · Request rate limited"),
    POWER_FAILED("Power sync · History or toggle request failed"),
    POWER_PUT("Power sync · Climate React toggle sent"),
    POWER_PUT_ON("Power sync · Climate React enable requested"),
    POWER_PUT_OFF("Power sync · Climate React disable requested"),
    POWER_ACCEPTED("Power sync · Climate React toggle accepted"),
    ROUTE_SCHEDULE("Navigation · Schedule editor"),
    SCHEDULE_OPEN("Schedule · Editor opened"),
    SCHEDULE_LOADED("Schedule · Local action loaded"),
    SCHEDULE_TICK("Schedule · Checkbox checked"),
    SCHEDULE_UNTICK("Schedule · Checkbox cleared"),
    SCHEDULE_ON("Schedule · Climate React On selected"),
    SCHEDULE_OFF("Schedule · Climate React Off selected"),
    SCHEDULE_UNSET("Schedule · Climate React choice cleared"),
    SCHEDULE_NO_KEY("Schedule · API key required"),
    SCHEDULE_NO_CHOICE("Schedule · Choose Climate React On or Off"),
    SCHEDULE_SAVE("Schedule · Local draft awaiting stock save confirmation"),
    SCHEDULE_CONVERSION_BLOCKED("Schedule · Unsafe phone-to-AC conversion blocked"),
    SCHEDULE_CONFIRMED("Schedule · Stock save and identity confirmed"),
    SCHEDULE_WAIT_ID("Schedule · Create accepted, checking refreshed list for identity"),
    SCHEDULE_REFRESH_ID("Schedule · New identity confirmed by refreshed list"),
    SCHEDULE_SAVED("Schedule · Local action saved"),
    SCHEDULE_SAVE_FAILED("Schedule · Stock save not confirmed"),
    SCHEDULE_DELETED("Schedule · Local action deleted"),
    SCHEDULE_EDITOR_FAILED("Schedule · Local editor action failed"),
    REFRESH_0("Schedule · Identity hint disagrees with refresh"),
    REFRESH_1("Schedule · Wrong refreshed device"),
    REFRESH_2("Schedule · Expected exactly one additional schedule"),
    REFRESH_3("Schedule · Invalid or duplicate schedule identity"),
    REFRESH_4("Schedule · Schedule name mismatch"),
    REFRESH_5("Schedule · Target time mismatch"),
    REFRESH_6("Schedule · AC power mismatch"),
    REFRESH_7("Schedule · Repeat weekdays mismatch or unsupported list"),
    REFRESH_8("Schedule · Editor changed during save"),
    READ_RESULT("Schedule · Missing or invalid result object or list"),
    READ_ID("Schedule · Missing, different or duplicate schedule ID"),
    READ_OWNER("Schedule · Missing or different podUid"),
    READ_ENABLED("Schedule · Missing or non-boolean isEnabled"),
    READ_TARGET("Schedule · Missing or invalid targetTimeLocal"),
    READ_ZONE("Schedule · Missing or invalid timezone"),
    READ_DAYS("Schedule · Missing or invalid weekday list"),
    READ_NEXT("Schedule · Invalid nextTime or relative timestamp"),
    HTTP_200("Schedule · GET HTTP 200"),
    HTTP_301("Schedule · GET HTTP 301"),
    HTTP_302("Schedule · GET HTTP 302"),
    HTTP_307("Schedule · GET HTTP 307"),
    HTTP_308("Schedule · GET HTTP 308"),
    HTTP_400("Schedule · GET HTTP 400"),
    HTTP_401("Schedule · GET HTTP 401"),
    HTTP_403("Schedule · GET HTTP 403"),
    HTTP_404("Schedule · GET HTTP 404"),
    HTTP_405("Schedule · GET HTTP 405"),
    HTTP_408("Schedule · GET HTTP 408"),
    HTTP_422("Schedule · GET HTTP 422"),
    HTTP_429("Schedule · GET HTTP 429"),
    HTTP_500("Schedule · GET HTTP 500"),
    HTTP_502("Schedule · GET HTTP 502"),
    HTTP_503("Schedule · GET HTTP 503"),
    HTTP_504("Schedule · GET HTTP 504"),
    HTTP_OTHER("Schedule · Unexpected schedule GET status"),
    READ_LIST("Schedule · Checking device schedule list"),
    READ_JSON("Schedule · Invalid JSON returned by schedule GET"),
    READ_IO("Schedule · GET transport failure"),
    READ_STATUS("Schedule · GET returned failure status"),
    READ_NO_NEXT("Schedule · Enabled schedule has no nextTime"),
    SCHEDULE_LOOKUP("Schedule · Reading remote schedule"),
    SCHEDULE_LOOKUP_OK("Schedule · Remote schedule confirmed"),
    SCHEDULE_WAIT("Schedule · Upcoming occurrence planned"),
    SCHEDULE_INACTIVE("Schedule · No active remote occurrence"),
    SCHEDULE_NO_RULE("Schedule · No local action"),
    SCHEDULE_OUT_OF_RANGE("Schedule · Occurrence outside planning window"),
    SCHEDULE_LOOKUP_FAILED("Schedule · Remote schedule lookup failed"),
    SCHEDULE_CHECK("Schedule · Confirming a due occurrence"),
    SCHEDULE_LEGACY_CONFLICT("Schedule · Matching phone schedule takes precedence"),
    SCHEDULE_SKIP("Schedule · Due occurrence skipped after validation"),
    SCHEDULE_PUT_ON("Schedule · Climate React enable requested"),
    SCHEDULE_PUT_OFF("Schedule · Climate React disable requested"),
    SCHEDULE_PUT_OK("Schedule · Climate React toggle accepted"),
    SCHEDULE_PUT_FAILED("Schedule · Attempt not confirmed");

    final String label;
    LogEvent(String label) { this.label = label; }

    static LogEvent refreshFailure(int code) {
        return switch(code) {
            case 1 -> REFRESH_1;
            case 2 -> REFRESH_2;
            case 3 -> REFRESH_3;
            case 4 -> REFRESH_4;
            case 5 -> REFRESH_5;
            case 6 -> REFRESH_6;
            case 7 -> REFRESH_7;
            case 8 -> REFRESH_8;
            default -> REFRESH_0;
        };
    }
    static LogEvent scheduleHttp(int code) {
        return switch(code) {
            case 200 -> HTTP_200;
            case 301 -> HTTP_301;
            case 302 -> HTTP_302;
            case 307 -> HTTP_307;
            case 308 -> HTTP_308;
            case 400 -> HTTP_400;
            case 401 -> HTTP_401;
            case 403 -> HTTP_403;
            case 404 -> HTTP_404;
            case 405 -> HTTP_405;
            case 408 -> HTTP_408;
            case 422 -> HTTP_422;
            case 429 -> HTTP_429;
            case 500 -> HTTP_500;
            case 502 -> HTTP_502;
            case 503 -> HTTP_503;
            case 504 -> HTTP_504;
            default -> HTTP_OTHER;
        };
    }

    static LogEvent powerMessage(String message) {
        if (message == null) return null;
        switch (message) {
            case "Stream unavailable": return STREAM_WAIT;
            case "Event stream ready": return STREAM_READY;
            case "Malformed stream notification ignored": return STREAM_BAD;
            case "Manual power completion queued": return POWER_MANUAL;
            case "History had no eligible manual power transition": return POWER_NO_ELIGIBLE;
            case "History did not expose a new confirmed transition": return POWER_NO_NEW;
            case "History or toggle rate limited": return POWER_RATE_LIMIT;
            case "History or toggle request failed": return POWER_FAILED;
            case "Climate React toggle accepted": return POWER_ACCEPTED;
            case "API key file changed": return KEY_CHANGED;
            case "Native checkbox and manual AC callback ready": return NATIVE_READY;
            case "STREAM skip: missing or invalid device": return POWER_STREAM_UNRELATED;
            case "Server requested stream resync": return POWER_REFRESH;
            case "SKIP unreadable stream data": return STREAM_BAD;
            default: return classifyLegacy(message);
        }
    }

    private static LogEvent classifyLegacy(String text) {
        if (text.length() > 900) return null;
        if (text.startsWith("Schedule restore failed ") || text.startsWith("Scheduled Climate React failed ")) {
            return LEGACY_SCHEDULE_FAILED;
        }
        if (text.startsWith("SCHEDULE Climate React ")) return LEGACY_SCHEDULE_TOGGLE;
        if (text.equals("SCHEDULE MATCH") || text.equals("SCHEDULE HTTP accepted, state unconfirmed")) {
            return SCHEDULE_PUT_OK;
        }
        if (text.equals("SCHEDULE MISMATCH") || text.equals("Schedule missed by more than 15 minutes")) {
            return LEGACY_SCHEDULE_FAILED;
        }
        if (text.startsWith("STREAM Reconfigure ")) return POWER_REFRESH;
        if (text.startsWith("STREAM Connected ")) return STREAM_READY;
        if (text.startsWith("STREAM Limited;")) return POWER_RATE_LIMIT;
        if (text.startsWith("STREAM Closed;") || text.startsWith("STREAM ") && text.contains("; reconnect in ")) {
            return STREAM_WAIT;
        }
        if (text.startsWith("STREAM Native ")) return POWER_STOCK_FAILED;
        if (text.startsWith("CHECKBOX read=")) return POWER_CHECKBOX_STATE;
        if (text.startsWith("CHECKBOX saved=")) return text.startsWith("CHECKBOX saved=ON") ? POWER_ON : POWER_OFF;
        if (text.equals("CHECKBOX persistence failed")) return POWER_PERSIST_FAILED;
        if (text.equals("CHECKBOX rejected: missing key")) return POWER_NEEDS_KEY;
        if (text.endsWith(" HTTP 429")) return POWER_RATE_LIMIT;
        if (text.matches("(STREAM|HISTORY|history|stream|PUT|Climate React) HTTP 2[0-9]{2}")) return POWER_HTTP_SUCCESS;
        if (text.matches("(STREAM|HISTORY|history|stream|PUT|Climate React) HTTP 4[0-9]{2}")) return POWER_HTTP_CLIENT;
        if (text.matches("(STREAM|HISTORY|history|stream|PUT|Climate React) HTTP 5[0-9]{2}")) return POWER_HTTP_SERVER;
        if (text.matches("(STREAM|HISTORY|history|stream|PUT|Climate React) HTTP [0-9]{3}")) return POWER_HTTP_OTHER;
        if (!text.matches("^AC-[a-f0-9]{6} #[0-9]+ r[0-9]+ (stream|manual|reconnect) \\| .*")) return null;
        String decision = text.substring(text.indexOf('|') + 2);
        if (decision.startsWith("changed fields=")) return POWER_STREAM_CHANGED;
        if (decision.equals("Manual tap completed; checking AC history")) return POWER_MANUAL;
        if (decision.startsWith("MERGED into pending ")) return POWER_MERGED;
        if (decision.startsWith("CANCEL ")) return POWER_CANCELLED;
        if (decision.startsWith("SKIP ")) return POWER_NO_ELIGIBLE;
        if (decision.matches("(history|PUT) HTTP 2[0-9]{2}")) return POWER_HTTP_SUCCESS;
        if (decision.matches("(history|PUT) HTTP 4[0-9]{2}")) return POWER_HTTP_CLIENT;
        if (decision.matches("(history|PUT) HTTP 5[0-9]{2}")) return POWER_HTTP_SERVER;
        if (decision.startsWith("PUT sent enabled=")) return POWER_PUT;
        if (decision.startsWith("PUT ") && decision.contains(" requested=")) return POWER_ACCEPTED;
        return null;
    }
}
