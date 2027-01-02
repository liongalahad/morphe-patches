package app.sensibo.morphe.key;

import java.time.Instant;
import java.time.ZoneId;
import org.json.JSONObject;

public final class DiagnosticsTest {
    public static void main(String[] args) throws Exception {
        String secret = "sample-secret-never-to-render-9817";
        assert LogEvent.powerMessage("credential=" + secret) == null;
        assert LogEvent.powerMessage("https://example.invalid/?apiKey=" + secret) == null;
        assert LogEvent.powerMessage("App failed with " + secret) == null;
        assert LogEvent.powerMessage("Native checkbox and manual AC callback ready") == LogEvent.NATIVE_READY;
        assert LogEvent.powerMessage("STREAM HTTP 429") == LogEvent.POWER_RATE_LIMIT;
        assert LogEvent.powerMessage("AC-1234ab #10 r2 manual | history HTTP 200") == LogEvent.POWER_HTTP_SUCCESS;
        assert LogEvent.powerMessage("AC-1234ab #10 r2 manual | PUT HTTP 403") == LogEvent.POWER_HTTP_CLIENT;
        assert LogEvent.powerMessage("AC-1234ab #10 r2 manual | PUT HTTP 500") == LogEvent.POWER_HTTP_SERVER;
        LogEvent redacted = LogEvent.powerMessage("AC-1234ab #10 r2 stream | SKIP " + secret);
        assert redacted == LogEvent.POWER_NO_ELIGIBLE;
        assert !redacted.label.contains(secret);
        assert !redacted.label.contains("1234ab");
        assert LogEvent.powerMessage(secret.repeat(100)) == null;

        ZoneId local = ZoneId.of("Asia/Seoul");
        Instant tue0900 = Instant.parse("2026-12-29T00:00:00Z");
        JSONObject regular = new JSONObject().put("id", "podA").put("days", 2)
                .put("active", true).put("minute", 9 * 60);
        assert PhoneScheduleWindow.matches(regular, "podA", tue0900, local);
        assert !PhoneScheduleWindow.matches(regular, "podA", tue0900.plusSeconds(60), local);
        assert !PhoneScheduleWindow.matches(regular, "podA", tue0900.plusSeconds(86400), local);
        assert !PhoneScheduleWindow.matches(regular, "podB", tue0900, local);
        assert !PhoneScheduleWindow.matches(regular.put("active", false), "podA", tue0900, local);

        JSONObject claimedOneShot = new JSONObject().put("id", "podA").put("days", 0)
                .put("due", tue0900.toEpochMilli()).put("active", false);
        assert PhoneScheduleWindow.matches(claimedOneShot, "podA", tue0900, local);
        assert !PhoneScheduleWindow.matches(claimedOneShot, "podA", tue0900.plusSeconds(86400), local);
        System.out.println("Diagnostic allowlist and legacy occurrence fixtures passed.");
    }
}
