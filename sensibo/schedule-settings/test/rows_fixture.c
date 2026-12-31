/* Linux/ARM64 fixture for the exact production C/JNI adapter. No Android or
 * network service is used. Run with a real host JVM and fake schedule data. */
#include "../src/rows.c"
#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static unsigned char heap[1<<19] __attribute__((aligned(16)));
static P pp[0x30000/8],thr[24];
static P str(Space *s,const char *value) {
    int n=strlen(value); P p=alloc(s,94,16+n);
    *(P*)(p+7)=n*2;
    memcpy((void*)(p+15),value,n);return p;
}
JNIEXPORT void JNICALL Java_RowsFixture_verify(JNIEnv *e,jclass cls) {
    editor=cls;route=(*e)->GetStaticMethodID(e,cls,"route","(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)[Ljava/lang/String;");
    assert(route);
    P nil=(P)heap+1;
    Space s={(P)heap+264,(P)heap+sizeof(heap),nil};
    P device=alloc(&s,1200,256),pod=str(&s,"pod_1"),d,src=list(&s,nil,0,&d);
    put(device,143,pod);put(device,35,src);
    P labels=alloc(&s,91,48);
    put(labels,11,14);
    const char *names[]={"Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"};
    for(int k=0;k<7;k++) put(labels,15+4*k,str(&s,names[k]));
    pp[0x2fcc8/8]=labels; pp[0x130/8]=nil;
    thr[12]=s.top;thr[13]=s.end;
    Args a={12,device,src,0,(P)thr,nil,(P)pp};
    P out=invoke(e,&a);
    assert(out!=src && cid(out)==92 && get(out,11)==2 && get(src,11)==0);
    P row=field(&a,field(&a,out,15),15);
    assert(cid(row)==807 && local(field(&a,row,7)));
    assert(equal(field(&a,row,23),"23:45") && cid(field(&a,row,31))==95);
    P days=field(&a,row,51),data=field(&a,days,15);
    assert(get(days,11)==4 && equal(field(&a,data,15),"Monday") && equal(field(&a,data,19),"Sunday"));
    P ac=field(&a,row,55);
    assert(cid(ac)==902 && field(&a,ac,7)==nil);
    assert(field(&a,field(&a,field(&a,ac,39),7),7)==nil+32);
    assert(field(&a,row,43)==nil+32 && field(&a,row,47)==nil+48);
    a.b=d;
    assert(get(invoke(e,&a),11)==2 && get(d,11)==0);
    a.b=out;a.op=1;
    P expanded=invoke(e,&a);
    assert(get(expanded,11)==4 && field(&a,field(&a,expanded,15),15)==row);
    a.op=11;a.b=src;
    P edit=invoke(e,&a);
    assert(field(&a,field(&a,field(&a,field(&a,edit,15),15),55),39)==nil);
    P checkpoint=thr[12]; thr[13]=checkpoint+32;
    assert(invoke(e,&a)==src && thr[12]==checkpoint);
    thr[13]=s.end;
    s.top=checkpoint;
    P ui=alloc(&s,763,80),bloc=alloc(&s,764,64),time=alloc(&s,233,32);
    put(bloc,35,device);put(bloc,39,ui);put(ui,7,nil+48);
    put(ui,55,time);*(P*)(time+7)=23;*(P*)(time+15)=45;
    P week=list(&s,nil,2,&data);put(data,15,2);put(data,19,14);put(ui,63,week);
    put(ui,51,str(&s,"evening"));
    a.op=2;a.a=bloc;a.b=nil;
    assert(invoke(e,&a)==1);
    P remote=alloc(&s,807,64),remoteData=0,cloud=list(&s,nil,2,&remoteData);
    put(ui,39,str(&s,"remote1"));put(remote,7,str(&s,"remote1"));put(remote,11,pod);
    put(device,35,cloud);put(remoteData,15,remote);put(remoteData,19,row);
    put(remote,43,nil+48);assert(invoke(e,&a)==5); // disabled, same weekdays
    put(remote,43,nil+32);assert(invoke(e,&a)==3);
    put(remote,43,nil);assert(invoke(e,&a)==2);
    put(remote,43,nil+32);put(remoteData,19,remote);assert(invoke(e,&a)==2);
    put(remoteData,19,row);put(remote,11,str(&s,"other"));assert(invoke(e,&a)==2);
    put(device,35,src);assert(invoke(e,&a)==2);
    put(ui,39,nil);put(ui,7,nil+32);assert(invoke(e,&a)==0);
    put(ui,39,get(row,7));put(ui,59,ac);
    a.op=19;assert(invoke(e,&a)==4);
    thr[12]=s.top;
    a.op=20;P prompt=invoke(e,&a);s.top=thr[12];
    assert(cid(prompt)==90 && equal(field(&a,prompt,19),"AC Off"));
    assert(equal(field(&a,prompt,23),"Save and enable") && equal(field(&a,prompt,27),"Cancel"));
    a.op=2;a.b=get(prompt,15);
    put(ac,7,nil+32);assert(invoke(e,&a)==2); // stale displayed power
    put(ac,7,nil);assert(invoke(e,&a)==4);a.b=nil;
    assert(field(&a,ac,7)==nil+48); // default Off serialized, never null
    put(ac,7,nil+32);assert(invoke(e,&a)==4 && field(&a,ac,7)==nil+32);
    put(ac,7,nil+48);
    a.op=14;put(ui,7,nil+48);assert(invoke(e,&a)==1);
    put(ui,7,nil+32);assert(invoke(e,&a)==3);
    put(ui,43,pod);a.op=13;a.a=ui;assert(invoke(e,&a)==1);
    put(ui,39,get(remote,7));assert(invoke(e,&a)==0);
    put(ui,39,get(row,7));
    a.op=4;a.a=row;a.b=nil+48;assert(invoke(e,&a)==1);
    P db=alloc(&s,1000,64);put(db,31,device);put(bloc,31,db);
    a.c=bloc;put(device,35,out);assert(invoke(e,&a)==0); // same prefix but real stock row
    a.c=0;put(device,35,src);
    a.op=3;a.a=bloc;assert(invoke(e,&a)==1);
    P response=alloc(&s,834,32),map=alloc(&s,86,32),result=alloc(&s,86,32);
    P m=alloc(&s,90,32);put(m,11,4);put(m,15,str(&s,"result"));put(m,19,result);
    put(map,15,m);put(map,19,4);put(response,7,map);
    P r=alloc(&s,90,32);put(r,11,8);put(r,15,str(&s,"id"));put(r,19,str(&s,"confirmed_id"));
    put(r,23,str(&s,"podUid"));put(r,27,pod);put(result,15,r);put(result,19,8);
    a.op=16;assert(invoke(e,&a)==123456789);
    a.c=123456789;
    a.op=6;a.b=response;assert(invoke(e,&a)==1);
    put(r,27,str(&s,"other"));assert(invoke(e,&a)==2);
    put(r,27,pod);
    P nested=alloc(&s,86,32),entries=alloc(&s,90,32);
    put(entries,11,4);put(entries,15,str(&s,"schedule"));put(entries,19,result);
    put(nested,15,entries);put(nested,19,4);put(m,19,nested);
    assert(invoke(e,&a)==1);
    put(entries,11,8);put(nested,19,8);
    put(entries,23,str(&s,"id"));put(entries,27,str(&s,"conflicting_id"));
    assert(invoke(e,&a)==2);
    put(m,19,str(&s,"ok"));assert(invoke(e,&a)==0); // scalar cannot be an ID
    put(m,19,str(&s,"confirmed_id"));assert(invoke(e,&a)==0);
    put(m,19,nil);assert(invoke(e,&a)==0);
    P fresh=alloc(&s,1200,256);put(fresh,143,pod);put(fresh,35,out);
    put(row,31,get(ui,51));put(row,7,str(&s,"confirmed_id"));
    a.op=15;a.b=fresh;assert(invoke(e,&a)==1);
    P cast=alloc(&s,6714,16);put(cast,11,days);put(row,51,cast);
    put(row,23,str(&s,"23:45:00"));assert(invoke(e,&a)==1);
    put(row,23,str(&s,"23:45:01"));assert(invoke(e,&a)==0);
    put(row,23,str(&s,"23:45"));
    put(device,35,out);assert(invoke(e,&a)==0); // candidate already existed
    put(device,35,src);
    put(fresh,35,expanded);assert(invoke(e,&a)==0);
    put(fresh,35,out);put(row,23,str(&s,"19:00"));assert(invoke(e,&a)==0);
    // Unnamed Friday cloud create, with the native recurringDays.cast<String>().
    put(row,23,str(&s,"23:45"));put(row,31,nil);put(ui,51,str(&s,""));
    P friday=0;put(cast,11,list(&s,nil,1,&friday));put(friday,15,str(&s,"friday"));
    P choice=0;put(ui,63,list(&s,nil,1,&choice));put(choice,15,10);
    P remoteAc=alloc(&s,902,64);put(row,55,remoteAc);
    int reason=-1;
    for(int power=32;power<=48;power+=16) {
        put(ac,7,nil+power);put(remoteAc,7,nil+power);
        assert(equal(refreshedId(&a,device,fresh,ui,pod,&reason),"confirmed_id") && reason==0);
        put(remoteAc,7,nil+80-power);
        assert(refreshedId(&a,device,fresh,ui,pod,&reason)==nil && reason==6);
    }
    assert(!(*e)->ExceptionCheck(e));
    puts("Native JNI empty/mixed lists, row headers, name, time, weekdays, action flags, save, toggle, delete and response identity passed.");
}
