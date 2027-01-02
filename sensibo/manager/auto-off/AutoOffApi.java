package app.sensibo.morphe.key;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.zip.GZIPInputStream;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

final class AutoOffApi implements AutoOffCycle.Commands {
    private static final String BASE = "https://home.sensibo.com/api/v2/pods/";
    private final String device;
    private final byte[] key;

    AutoOffApi(String device, byte[] key) {
        if (!PhoneAutoOff.validId(device)) throw new IllegalArgumentException("Invalid device ID");
        this.device = device;
        this.key = key;
    }

    @Override public JSONArray history() throws IOException, JSONException {
        return request("GET", "/acStates?limit=20", null).getJSONArray("result");
    }

    @Override public void disableClimateReact() throws IOException, JSONException {
        request("PUT", "/smartmode", "{\"enabled\":false}");
    }

    @Override public void powerOff() throws IOException, JSONException {
        request("POST", "/acStates", "{\"acState\":{\"on\":false}}");
    }

    private JSONObject request(String method, String path, String json) throws IOException, JSONException {
        var connection = (HttpsURLConnection) new URL(BASE + device + path).openConnection();
        try {
            connection.setInstanceFollowRedirects(false);
            connection.setConnectTimeout(2500);
            connection.setReadTimeout(2500);
            connection.setRequestMethod(method);
            connection.setRequestProperty("X-Api-Key", new String(key, StandardCharsets.US_ASCII));
            connection.setRequestProperty("Accept", "application/json");
            connection.setRequestProperty("Accept-Encoding", "gzip");
            if (json != null) {
                byte[] bytes = json.getBytes(StandardCharsets.UTF_8);
                connection.setRequestProperty("Content-Type", "application/json");
                connection.setFixedLengthStreamingMode(bytes.length);
                connection.setDoOutput(true);
                try (var body = connection.getOutputStream()) {
                    body.write(bytes);
                }
            }
            int status = connection.getResponseCode();
            if (status == 204 && json != null) return new JSONObject();
            if (status != 200 && !("POST".equals(method) && status == 201)) throw new IOException("Auto Off request returned " + status);
            try (var raw = connection.getInputStream();
                    var input = "gzip".equalsIgnoreCase(connection.getContentEncoding())
                            ? new GZIPInputStream(raw) : raw) {
                var out = new ByteArrayOutputStream();
                byte[] buffer = new byte[2048];
                int count;
                while ((count = input.read(buffer)) != -1) {
                    if (out.size() + count > 128_000) throw new IOException("Auto Off response too large");
                    out.write(buffer, 0, count);
                }
                if (out.size() == 0 && json != null) return new JSONObject();
                JSONObject result = new JSONObject(out.toString("UTF-8"));
                String state = result.isNull("status") ? "" : result.optString("status", "");
                if (Boolean.FALSE.equals(result.opt("success")) || !result.isNull("error")
                        || !state.isEmpty() && !state.equalsIgnoreCase("success") && !state.equalsIgnoreCase("ok")) {
                    throw new IOException("Sensibo rejected the Auto Off request");
                }
                return result;
            }
        } finally {
            connection.disconnect();
        }
    }
}
