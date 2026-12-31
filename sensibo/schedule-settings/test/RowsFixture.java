public final class RowsFixture {
    static native void verify();
    public static void main(String[] args) { System.load(args[0]); verify(); }
    static String[] route(int op,String device,String id,String text,int minute,int days) {
        assert device.equals("pod_1");
        if(op==1) return new String[]{"mr_0123456789abcdef01234567","Night 🌠","23:45","65","UTC","1","1"};
        if(op==2 && id.equals("remote1")) {
            if(days==-3) return new String[]{"2"};
            assert (days&127)==65 && minute==1425;
            return new String[]{(days&128)==0?"3":"5"};
        }
        if(op==19) return new String[]{"4"};
        if(op==20) {
            assert days==(1425<<8|65);
            return new String[]{Integer.toString(10+4*days+2),"AC Off","Save and enable","Cancel"};
        }
        if(op==2 && minute==-12) return new String[]{"4"};
        if(op==2 && minute==-1) return new String[]{"4"};
        if(op==2) { assert text.equals("evening") && minute==1425 && days==65; }
        if(op==13) return new String[]{id.equals("remote1")?"0":"1"};
        if(op==4) assert minute==0;
        if(op==14) return new String[]{minute==1425 && days==65 && "evening".equals(text)?"1":"3"};
        if(op==16 || op==18) {
            assert "evening".equals(text) && days==(1425<<8|65);
            if(op==16) return new String[]{"123456789"};
            assert minute==123456789;
            return new String[]{"1"};
        }
        if(op==17) { assert minute==123456789; return new String[]{"2"}; }
        if(op==6||op==15) assert minute==123456789;
        if(op==6||op==15) assert text==null || text.equals("confirmed_id");
        if(op==6||op==15) return new String[]{"confirmed_id".equals(text)?"1":"0"};
        return new String[]{"1"};
    }
}
