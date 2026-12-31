package app.sensibo.morphe.schedule;
import java.time.Instant;
public final class LocalRowTest {
    public static void main(String[] args) throws Exception {
        Instant now=Instant.parse("2026-12-30T12:34:00Z");
        long due=LocalRow.next(12*60+35,0,"UTC",now);
        assert due==now.plusSeconds(60).toEpochMilli();
        var once=new LocalRow("pod1","mr_0123456789abcdef01234567","냉방 🌡",755,0,true,true,"UTC",due);
        assert LocalRow.decode(once.encode()).equals(once);
        assert !once.afterFire(Instant.ofEpochMilli(due)).enabled();
        assert once.enabled(true,Instant.ofEpochMilli(due)).due()==due+86400000L;
        assert LocalRow.next(755,4,"UTC",Instant.ofEpochMilli(due))==due+7*86400000L;
        assert LocalRow.next(755,1,"UTC",now)==Instant.parse("2027-01-04T12:35:00Z").toEpochMilli();
        assert LocalRow.next(150,64,"Europe/Paris",Instant.parse("2026-03-28T18:00:00Z"))==
                Instant.parse("2026-03-29T01:30:00Z").toEpochMilli();
        var wednesday=new LocalRow("pod1",once.id(),"Wednesday",755,4,false,true,"UTC",due);
        var disabled=LocalRow.decode(wednesday.enabled(false,now).encode());
        assert !disabled.enabled() && disabled.fields()[5].equals("0") && !disabled.on();
        var rearmed=LocalRow.decode(disabled.enabled(true,Instant.ofEpochMilli(due)).encode());
        assert rearmed.enabled() && rearmed.fields()[5].equals("1") && !rearmed.on();
        assert rearmed.due()==due+7*86400000L && rearmed.id().equals(wednesday.id());
        assert wednesday.matchesEditor("Wednesday",755,4);
        assert !wednesday.matchesEditor("Wednesday",756,4);
        assert !wednesday.matchesEditor("Wednesday",755,5);
        assert !wednesday.matchesEditor("Edited",755,4);
        assert once.fields()[2].equals("12:35");
        assert new LocalRow("pod1",once.id(),"",970,0,true,false,"UTC",due).fields()[2].equals("16:10");
        System.out.println("Local time, weekday, one-time, DST and Unicode round-trip passed.");
    }
}
