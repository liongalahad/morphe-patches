package app.sensibo.morphe.key;

import android.content.Context;
import app.sensibo.morphe.schedule.OccurrenceRunner;
import app.sensibo.morphe.schedule.ScheduleRule;
import app.sensibo.morphe.schedule.ScheduleResponse;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.util.Arrays;
import java.util.zip.GZIPInputStream;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONException;
import org.json.JSONObject;

public final class ScheduleTransport implements OccurrenceRunner.Transport {
    // Stock getScheduleRequest at 0xccaaa8 uses v1. Smartmode remains on v2.
    private static final String API = "https://home.sensibo.com/api/";
    private final CredentialStore credentials;

    public ScheduleTransport(Context context) {
        credentials = new CredentialStore(context);
    }

    @Override public ScheduleRule.Snapshot readSchedule(String device, String id) throws IOException, JSONException {
        // Validate path segments before using them. The IDs are also verified in the result.
        new ScheduleRule(device, id, ScheduleRule.Action.USE_EXISTING);
        Telemetry.log(LogEvent.SCHEDULE_LOOKUP, device, id);
        String path="v1/pods/"+device+"/schedules/";
        try {
            return read(device,id,path+id);
        } catch(HttpFailure failure) {
            if(failure.code!=404 && failure.code!=405 && failure.code!=400 && (failure.code<300 || failure.code>=400)) throw failure;
        } catch(ScheduleResponse.Invalid | JSONException invalid) {
            // A successful detail GET may contain an incomplete schedule.
        }
        Telemetry.log(LogEvent.READ_LIST,device,id);
        return read(device,id,path);
    }

    private ScheduleRule.Snapshot read(String device,String id,String endpoint) throws IOException,JSONException {
        try {
            JSONObject response=request(endpoint,null);
            ScheduleRule.Snapshot snapshot=ScheduleResponse.parse(response,device,id,java.time.Instant.now());
            if(snapshot.enabled() && snapshot.nextTime()==null) Telemetry.log(LogEvent.READ_NO_NEXT,device,id);
            Telemetry.log(LogEvent.SCHEDULE_LOOKUP_OK,device,id);
            return snapshot;
        } catch(ScheduleResponse.Invalid invalid) {
            Telemetry.log(LogEvent.valueOf("READ_"+invalid.problem.name()),device,id);
            throw invalid;
        } catch(JSONException invalid) {
            Telemetry.log(LogEvent.READ_JSON,device,id);
            throw invalid;
        } catch(IOException failed) {
            if(!(failed instanceof HttpFailure)) Telemetry.log(LogEvent.READ_IO,device,id);
            throw failed;
        }
    }

    private static final class HttpFailure extends IOException {
        final int code;
        HttpFailure(int code) { this.code=code; }
    }

    @Override public void putClimateReactEnabled(String device, boolean enabled) throws IOException, JSONException {
        new ScheduleRule(device, "placeholder", ScheduleRule.Action.USE_EXISTING);
        Telemetry.log(enabled ? LogEvent.SCHEDULE_PUT_ON : LogEvent.SCHEDULE_PUT_OFF, device, null);
        request("v2/pods/" + device + "/smartmode", ScheduleRule.toggleJson(enabled));
        Telemetry.log(LogEvent.SCHEDULE_PUT_OK, device, null);
    }

    org.json.JSONArray locations() throws IOException,JSONException {
        return request("v2/users/me/pods?fields=id,location",null).getJSONArray("result");
    }
    void geofenceToggle(String device,boolean enabled) throws IOException,JSONException {
        new ScheduleRule(device,"placeholder",ScheduleRule.Action.USE_EXISTING);
        request("v2/pods/"+device+"/smartmode", ScheduleRule.toggleJson(enabled));
    }

    private JSONObject request(String endpoint, String json) throws IOException, JSONException {
        byte[] key;
        try {
            key = credentials.read();
        } catch (GeneralSecurityException failure) {
            throw new IOException("The saved Sensibo API key could not be decrypted");
        }
        HttpsURLConnection connection = null;
        try {
            connection = (HttpsURLConnection) new URL(API + endpoint).openConnection();
            connection.setInstanceFollowRedirects(false);
            connection.setConnectTimeout(5_000);
            connection.setReadTimeout(5_000);
            connection.setRequestProperty("X-Api-Key", new String(key, StandardCharsets.US_ASCII));
            connection.setRequestProperty("Accept", "application/json");
            connection.setRequestProperty("Accept-Encoding", "gzip");
            if (json != null) {
                byte[] bytes = json.getBytes(StandardCharsets.UTF_8);
                connection.setRequestMethod("PUT");
                connection.setRequestProperty("Content-Type", "application/json");
                connection.setFixedLengthStreamingMode(bytes.length);
                connection.setDoOutput(true);
                try (var body = connection.getOutputStream()) {
                    body.write(bytes);
                }
            }
            int code=connection.getResponseCode();
            if(json==null && endpoint.startsWith("v1/")) Telemetry.log(LogEvent.scheduleHttp(code));
            if(code!=200) throw new HttpFailure(code);
            try (var raw = connection.getInputStream();
                    var content = "gzip".equalsIgnoreCase(connection.getContentEncoding())
                            ? new GZIPInputStream(raw) : raw) {
                var body = new ByteArrayOutputStream();
                byte[] buffer = new byte[2048];
                int count;
                while ((count = content.read(buffer)) != -1) {
                    if (body.size() + count > 128_000) throw new IOException("Sensibo response too large");
                    body.write(buffer, 0, count);
                }
                if (json != null && body.size() == 0) return new JSONObject();
                JSONObject response = new JSONObject(body.toString("UTF-8"));
                if ("failure".equalsIgnoreCase(response.optString("status"))) {
                    if(json==null) {
                        Telemetry.log(LogEvent.READ_STATUS);
                        throw new ScheduleResponse.Invalid(ScheduleResponse.Problem.RESULT);
                    }
                    throw new IOException("Sensibo reported a failed schedule operation");
                }
                return response;
            }
        } finally {
            Arrays.fill(key, (byte) 0);
            if (connection != null) connection.disconnect();
        }
    }
}
