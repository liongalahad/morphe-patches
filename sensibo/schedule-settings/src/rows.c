/* This bridge is built together with the original power-sync implementation.
 * It never retains managed pointers. The only object allocations are new-space
 * fast-path objects with the exact headers used by this snapshot. No VM calls
 * or GC safepoints are permitted during construction. */
#define Java_app_sensibo_morphe_key_PowerBridge_installNative original_install
#include "../../Sensibo-Morphe/power-sync/src/bridge.c"
#undef Java_app_sensibo_morphe_key_PowerBridge_installNative

typedef uintptr_t P;
typedef uint32_t U;
static jclass editor;
static jmethodID route;
typedef struct {P op,a,b,c,thr,nil,pp;} Args;
static U get(P p,int offset) {return *(U*)(p+offset);}
static void put(P p,int offset,U v) {*(U*)(p+offset)=v;}
static P expand(Args *a,U v) {return (a->nil & ~(P)0xffffffff)|v;}
static P field(Args *a,P p,int offset) {return expand(a,get(p,offset));}
static U cid(P p) {return (p&1)?get(p,-1)>>12:0;}
static int equal(P p,const char *str) {
    if(cid(p)!=94) return 0;
    U n=get(p,7)>>1;
    for(U i=0;i<n;i++) if(!str[i] || *(char*)(p+15+i)!=str[i]) return 0;
    return !str[n];
}
static int local(P id) {
    return cid(id)==94 && get(id,7)==54 && *(char*)(id+15)=='m' &&
        *(char*)(id+16)=='r' && *(char*)(id+17)=='_';
}
static int sameId(P a,P b) {
    if(cid(a)!=94 || cid(b)!=94 || get(a,7)!=get(b,7)) return 0;
    U n=get(a,7)>>1;
    if(!n || n>64) return 0;
    for(U i=0;i<n;i++) if(*(char*)(a+15+i)!=*(char*)(b+15+i)) return 0;
    return 1;
}
// ScheduleUi has no enabled field. Resolve just one matching ScheduleResponse
// from the device's stock list, never from the independent screen-only rows.
static int cloudEnabled(Args *a,P device,P pod,P id) {
    P l=field(a,device,35);
    if(cid(l)!=92 && cid(l)!=90 && cid(l)!=91) return -1;
    U n=get(l,11)>>1;
    P data=cid(l)==92?field(a,l,15):l;
    if(n>4096 || (cid(data)!=90 && cid(data)!=91) || get(data,11)<2*n) return -1;
    int enabled=-1;
    for(U i=0;i<n;i++) {
        P row=field(a,data,15+4*i);
        if(cid(row)!=807 || !sameId(field(a,row,7),id)) continue;
        if(enabled!=-1 || !sameId(field(a,row,11),pod)) return -1;
        P state=field(a,row,43); // ScheduleResponse.fromJson 0x6d9414
        if(state!=a->nil+32 && state!=a->nil+48) return -1;
        enabled=state==a->nil+32;
    }
    return enabled;
}
static P lookup(Args *a,P map,const char *key) {
    if(cid(map)!=86) return a->nil;
    P data=field(a,map,15); U used=get(map,19);
    if(cid(data)!=90 || (used&3) || used>512 || used>get(data,11)) return a->nil;
    for(U i=0;i<used;i+=4) if(equal(field(a,data,15+2*i),key)) return field(a,data,19+2*i);
    return a->nil;
}
static jstring asJava(JNIEnv *e,P p) {
    U type=cid(p);
    if(type!=94 && type!=95) return 0;
    U n=get(p,7)>>1;
    if(n>256) return 0;
    jchar chars[256];
    for(U i=0;i<n;i++) chars[i]=type==94?((uint8_t*)(p+15))[i]:((jchar*)(p+15))[i];
    return (*e)->NewString(e,chars,n);
}
typedef struct {P top,end,nil;} Space;
static P alloc(Space *s,U type,U n) {
    n=(n+15)&~15u;
    if(!s->top || s->top+n>=s->end) return 0;
    P p=s->top+1; s->top+=n;
    *(P*)(p-1)=((P)type<<12)|(n<=240?n<<4:0)|(type==94||type==95?0x9c:0x1c);
    for(U j=8;j<n;j+=4) put(p,j-1,s->nil);
    return p;
}
static P dartString(JNIEnv *e,Space *s,jstring value) {
    if(!value) return 0;
    int n=(*e)->GetStringLength(e,value);
    if(n<0 || n>256) return 0;
    jchar chars[256];
    (*e)->GetStringRegion(e,value,0,n,chars);
    if((*e)->ExceptionCheck(e)) return 0;
    int wide=0;
    for(int i=0;i<n;i++) wide|=chars[i]>255;
    P p=alloc(s,94+wide,16+(n<<wide));
    if(!p) return 0;
    *(P*)(p+7)=n*2;
    for(P i=p+15;i<s->top;i++) *(uint8_t*)i=0;
    for(int i=0;i<n;i++) {
        if(wide) ((jchar*)(p+15))[i]=chars[i]; else ((uint8_t*)(p+15))[i]=chars[i];
    }
    return p;
}
static P list(Space *s,U type,U count,P *data) {
    P l=alloc(s,92,32),d=alloc(s,90,16+4*count);
    if(!l||!d) return 0;
    put(l,7,type); put(l,11,count*2); put(l,15,d);
    put(d,7,type); put(d,11,count*2); *data=d;
    return l;
}
static int number(JNIEnv *e,jstring s) {
    if(!s) return -1;
    int n=(*e)->GetStringLength(e,s),v=0;
    if(n<1||n>9) return -1;
    jchar c[9]; (*e)->GetStringRegion(e,s,0,n,c);
    for(int i=0;i<n;i++) { if(c[i]<'0'||c[i]>'9') return -1; v=10*v+c[i]-'0'; }
    return v;
}
static P merge(JNIEnv *e,Args *a,jobjectArray rows,P device,P pod,P source) {
    int length=(*e)->GetArrayLength(e,rows);
    if(length<=0||length%7 || length>7*128 ||
            (cid(source)!=92 && cid(source)!=90 && cid(source)!=91)) return source;
    P backing=cid(source)==92?field(a,source,15):source;
    U count=get(source,11)>>1;
    if(count>4096||(cid(backing)!=90 && cid(backing)!=91)||get(backing,11)<count*2) return source;
    Space s={*(P*)(a->thr+96),*(P*)(a->thr+104),a->nil};
    P data=0,result=list(&s,get(source,7),count+length/7,&data);
    if(!result) return source;
    for(U i=0;i<count;i++) put(data,15+4*i,get(backing,15+4*i));
    P labels=*(P*)(a->pp+0x2fcc8);
    if((cid(labels)!=91 && cid(labels)!=90)||get(labels,11)!=14) return source;
    for(int j=0;j<length;j+=7) {
        jstring f[7];
        for(int k=0;k<7;k++) {
            f[k]=(*e)->GetObjectArrayElement(e,rows,j+k);
            if(!f[k] || (*e)->ExceptionCheck(e)) return source;
        }
        int mask=number(e,f[3]), enabled=number(e,f[5]),on=number(e,f[6]),n=0;
        if(mask<0||mask>127||enabled<0||on<0) return source;
        for(int k=0;k<7;k++) n+=(mask>>k)&1;
        P daysData=0,days=list(&s,*(P*)(a->pp+0x130),n,&daysData);
        P row=alloc(&s,807,64),ac=alloc(&s,902,64);
        P id=dartString(e,&s,f[0]),name=dartString(e,&s,f[1]);
        P time=dartString(e,&s,f[2]),zone=dartString(e,&s,f[4]);
        if(!days||!row||!ac||!id||!name||!time||!zone) return source;
        for(int k=0,pos=0;k<7;k++) if(mask&(1<<k)) put(daysData,15+4*pos++,get(labels,15+4*k));
        put(row,7,id);put(row,11,pod);put(row,23,time);put(row,27,zone);put(row,31,name);
        put(row,43,a->nil+(enabled?32:48));put(row,47,a->nil+48);put(row,51,days);
        // For the editor only, seed the standard AC picker with a copy of the
        // device state. The AC checkbox is reset before the editor sees it.
        if(a->op==11) {
            P state=field(a,device,11);
            if(cid(state)==902) for(int k=7;k<=47;k+=4) put(ac,k,get(state,k));
            put(ac,39,a->nil);
        } else {
            P settings=alloc(&s,900,32),scheduler=alloc(&s,901,32);
            if(!settings||!scheduler) return source;
            put(settings,7,a->nil+(on?32:48));put(scheduler,7,settings);put(ac,39,scheduler);
        }
        put(row,55,ac);put(data,15+4*count++,row);
        for(int k=0;k<7;k++) (*e)->DeleteLocalRef(e,f[k]);
    }
    __atomic_store_n((P*)(a->thr+96),s.top,__ATOMIC_RELEASE);
    return result;
}
static int weekdays(Args *a,P l) {
    if(cid(l)!=92 && cid(l)!=90 && cid(l)!=91) return -1;
    U n=get(l,11)>>1;
    P data=cid(l)==92?field(a,l,15):l;
    if(n>7|| (cid(data)!=90 && cid(data)!=91)||get(data,11)<n*2) return -1;
    int days=0;
    for(U i=0;i<n;i++) {
        U d=get(data,15+4*i);
        if((d&1)||d<2||d>14) return -1;
        days|=1<<((d>>1)-1);
    }
    return days;
}
static int sequence(Args *a,P l,P *data) {
    // ScheduleResponse.fromJson calls cast<String>() on recurringDays.
    // CastList allocator 0x74af24 and source store 0x78ab98.
    if(cid(l)==6714) l=field(a,l,11);
    if(cid(l)!=92 && cid(l)!=90 && cid(l)!=91) return -1;
    U n=get(l,11)>>1;
    *data=cid(l)==92?field(a,l,15):l;
    if(n>256 || (cid(*data)!=90 && cid(*data)!=91) || get(*data,11)<2*n) return -1;
    return n;
}
static int sameText(P a,P b,P nil) {
    if(a==b) return 1;
    if(a==nil) return equal(b,"");
    if(b==nil) return equal(a,"");
    if((cid(a)!=94 && cid(a)!=95)||(cid(b)!=94 && cid(b)!=95)||get(a,7)!=get(b,7)) return 0;
    U n=get(a,7)>>1;
    if(n>256) return 0;
    for(U i=0;i<n;i++) {
        U x=cid(a)==94?((uint8_t*)(a+15))[i]:((uint16_t*)(a+15))[i];
        U y=cid(b)==94?((uint8_t*)(b+15))[i]:((uint16_t*)(b+15))[i];
        if(x!=y) return 0;
    }
    return 1;
}
// A lossless snapshot of the editor values used by refreshedId. Name is
// passed as a separate Java string. A callback cannot substitute edited fields.
static int editorFields(Args *a,P ui) {
    P t=field(a,ui,55),ac=field(a,ui,59);
    int days=weekdays(a,field(a,ui,63));
    if(t==a->nil || cid(ac)!=902 || days<0) return -1;
    P h=*(P*)(t+7),m=*(P*)(t+15),power=field(a,ac,7);
    if(power==a->nil && local(field(a,ui,39))) power=a->nil+48;
    if(h>23 || m>59 || (power!=a->nil+32 && power!=a->nil+48)) return -1;
    return ((h*60+m)<<8) | (power==a->nil+32?128:0) | days;
}
static P refreshedId(Args *a,P device,P fresh,P ui,P pod,int *reason) {
    *reason=1;
    if(!sameId(field(a,fresh,143),pod)) return a->nil;
    *reason=2;
    P oldData,newData;
    int n=sequence(a,field(a,device,35),&oldData),m=sequence(a,field(a,fresh,35),&newData);
    if(n<0||m!=n+1) return a->nil;
    *reason=3;
    P candidate=0;
    for(int i=0;i<m;i++) {
        P r=field(a,newData,15+4*i);
        if(cid(r)!=807||!sameId(field(a,r,11),pod)) return a->nil;
        P key=field(a,r,7);
        if(!sameId(key,key)) return a->nil;
        for(int k=0;k<i;k++) if(sameId(key,field(a,field(a,newData,15+4*k),7))) return a->nil;
        int found=0;
        for(int j=0;j<n;j++) {
            P old=field(a,oldData,15+4*j);
            if(cid(old)!=807||!sameId(field(a,old,11),pod)) return a->nil;
            if(sameId(key,field(a,old,7))) found=1;
        }
        if(!found) { if(candidate) return a->nil; candidate=r; }
    }
    *reason=4;
    if(!candidate||!sameText(field(a,ui,51),field(a,candidate,31),a->nil)) return a->nil;
    *reason=5;
    P t=field(a,ui,55),time=field(a,candidate,23);
    if(t==a->nil||cid(time)!=94||(get(time,7)!=10 && get(time,7)!=16)) return a->nil;
    P h=*(P*)(t+7),min=*(P*)(t+15);
    if(h>23||min>59) return a->nil;
    char expected[]={(char)('0'+h/10),(char)('0'+h%10),':',(char)('0'+min/10),(char)('0'+min%10),0};
    for(int i=0;i<5;i++) if(*(char*)(time+15+i)!=expected[i]) return a->nil;
    if(get(time,7)==16 && (*(char*)(time+20)!=':' || *(char*)(time+21)!='0' || *(char*)(time+22)!='0')) return a->nil;
    *reason=6;
    P ac=field(a,candidate,55),wanted=field(a,ui,59);
    if(cid(ac)!=902||cid(wanted)!=902||get(ac,7)!=get(wanted,7)||field(a,ac,7)==a->nil) return a->nil;
    *reason=7;
    P daysData;
    int count=sequence(a,field(a,candidate,51),&daysData),mask=0;
    if(count<0||count>7) return a->nil;
    const char *names[]={"monday","tuesday","wednesday","thursday","friday","saturday","sunday"};
    for(int j=0;j<count;j++) {
        P d=field(a,daysData,15+4*j);
        if(cid(d)!=94||get(d,7)>18) return a->nil;
        char lower[10];U len=get(d,7)/2;
        for(U k=0;k<len;k++) lower[k]=*(char*)(d+15+k)|32;
        lower[len]=0;
        int match=0;
        for(int k=0;k<7;k++) {
            U p=0;while(lower[p]&&lower[p]==names[k][p]) p++;
            if(!lower[p]&&!names[k][p]) match=1<<k;
        }
        if(!match||(mask&match)) return a->nil;
        mask|=match;
    }
    if(weekdays(a,field(a,ui,63))!=mask) return a->nil;
    *reason=0;
    return field(a,candidate,7);
}
static P invoke(JNIEnv *e,Args *a) {
    int op=a->op,minute=0,days=0;
    P pod=a->nil,id=a->nil,text=a->nil,device=a->nil,source=a->b;
    int listing=op==1||op==11||op==12;
    if(op>=30 && op<=33) {
        if(op==33) {
            pod=a->a;id=a->b;
        } else {
            if(!a->a || a->a==a->nil || (a->b!=a->nil+32 && a->b!=a->nil+48)) return 2;
            pod=field(a,a->a,143);
            minute=a->b==a->nil+32;
        }
    } else if(listing) {
        device=a->a;pod=field(a,device,143);
        if(op==12 && get(source,11)) return source;
        op=1;
    } else if(op==13) {
        // Screen-only ScheduleUi, not the API ScheduleResponse.
        pod=field(a,a->a,43); id=field(a,a->a,39);
        if(pod==a->nil || id==a->nil) return 0;
    } else if(op==4||op==7||op==8||op==26) {
        pod=field(a,a->a,11);id=field(a,a->a,7);
        if(op==26 && (!pod || pod==a->nil || !id || id==a->nil)) return 2;
        if(op==4&&!local(id)) return 0;
        if(op==4 && a->c && a->c!=a->nil) {
            // A stale phone row must never be passed to the cloud API. Only
            // fall through when the real device list contains this exact ID.
            P deviceBloc=field(a,a->c,31);
            if(deviceBloc!=a->nil) {
                P current=field(a,deviceBloc,31);
                if(current!=a->nil && sameId(field(a,current,143),pod) &&
                        cloudEnabled(a,current,pod,id)>=0) return 0;
            }
        }
        if(op==7&&local(id)) return 0;
        if(op==7 && (pod==a->nil || id==a->nil)) return 0;
        minute=a->b==a->nil+32;
    } else {
        device=field(a,a->a,35);
        P ui=field(a,a->a,39);
        pod=field(a,device,143);id=field(a,ui,39);
        if(op==19 || op==20) {
            if(!local(id) || get(ui,7)!=(U)(a->nil+32)) return 0;
            days=editorFields(a,ui);
        } else if(op==2 || op==14) {
            if(op==14 && !local(id)) {
                minute=-1;
            } else
            if(get(ui,7)==(U)(a->nil+32)) {
                if(!local(id)) return 0;
                minute=-1;
                if(op==2) {
                    // Only the dialog's positive callback supplies a nonzero
                    // tagged marker. Compare time, weekdays and power again.
                    if(a->b && !(a->b&1)) {
                        P marker=a->b>>1;
                        int fields=editorFields(a,ui);
                        if(marker<10 || fields<0 || ((marker-10)>>2)!=(P)fields) return 2;
                        minute=-10-(int)((marker-10)&3);
                    }
                    P ac=field(a,ui,59);
                    if(cid(ac)!=902) days=-4;
                    // With AC unchecked the stock picker clears AcState.on.
                    // Its null display is Off. Materialize that selection only
                    // after the user checks AC on a local schedule.
                    else if(field(a,ac,7)==a->nil) days=1;
                    else if(field(a,ac,7)!=a->nil+32 && field(a,ac,7)!=a->nil+48) days=-4;
                }
            } else {
                P t=field(a,ui,55);
                if(t==a->nil) return 2;
                // TimeOfDay.hourOfPeriod (0x727644) reads hour at tagged +7.
                P h=*(P*)(t+7),m=*(P*)(t+15);
                if(h>23||m>59) return 2;
                minute=h*60+m;days=weekdays(a,field(a,ui,63));text=field(a,ui,51);
                if(get(ui,23)==(U)(a->nil+32)||get(ui,35)==(U)(a->nil+32)||
                        get(ui,27)==(U)(a->nil+32)) days=-2;
                if(days>=0 && id!=a->nil && !local(id)) {
                    int enabled=cloudEnabled(a,device,pod,id);
                    // The seven low bits are weekdays. Bit 7 carries disabled.
                    if(enabled<0) days=-3;
                    else if(!enabled) days|=128;
                }
            }
        } else if(op==16) {
            if(id==a->nil || local(id)) {
                text=field(a,ui,51);
                days=editorFields(a,ui);
            }
        } else if(op==15) {
            if(id!=a->nil && !local(id)) return 0;
            text=refreshedId(a,device,a->b,ui,pod,&days);
        } else if(op==6) {
            P result=lookup(a,field(a,a->b,7),"result");
            if(cid(result)==86) {
                P nested=lookup(a,result,"schedule");
                P owner=lookup(a,result,"podUid"),owner2=lookup(a,nested,"podUid");
                if((owner!=a->nil && !sameId(pod,owner)) ||
                        (owner2!=a->nil && !sameId(pod,owner2))) op=17;
                P hints[]={lookup(a,result,"id"),lookup(a,result,"scheduleId"),
                           lookup(a,nested,"id"),lookup(a,nested,"scheduleId")};
                for(int k=0;k<4 && op==6;k++) {
                    if(hints[k]==a->nil) continue;
                    if(text==a->nil) text=hints[k];
                    if(!sameId(text,hints[k])) op=17;
                }
                if(op==17) text=a->nil; // cancel the matching request only
            } // Scalar results (including "ok") never establish identity.
        }
    }
    jstring d=asJava(e,pod),i=id==a->nil?(*e)->NewStringUTF(e,"new"):asJava(e,id);
    jstring t=asJava(e,text);
    if(!d||!i || (text!=a->nil&&!t) || (*e)->ExceptionCheck(e)) return listing?source:2;
    if(op==6 || op==15 || op==17) {
        if(a->c<10 || a->c>999999999) return 0;
        minute=(int)a->c;
    }
    if(op==15) {
        P ui=field(a,a->a,39),name=field(a,ui,51);
        jstring label=asJava(e,name);
        if((name!=a->nil&&!label) || (*e)->ExceptionCheck(e)) return 2;
        jobjectArray match=(*e)->CallStaticObjectMethod(e,editor,route,18,d,i,label,minute,editorFields(a,ui));
        if((*e)->ExceptionCheck(e) || !match || (*e)->GetArrayLength(e,match)!=1) return 2;
        if(number(e,(*e)->GetObjectArrayElement(e,match,0))!=1) {t=0;days=8;}
    }
    jobjectArray response=(*e)->CallStaticObjectMethod(e,editor,route,op,d,i,t,minute,days);
    if(!response||(*e)->ExceptionCheck(e)) return listing?source:2;
    if(listing) return merge(e,a,response,device,pod,source);
    if(op==20 && (*e)->GetArrayLength(e,response)==4) {
        int marker=number(e,(*e)->GetObjectArrayElement(e,response,0));
        if(marker<10 || ((marker-10)>>2)!=days) return 2;
        Space s={*(P*)(a->thr+96),*(P*)(a->thr+104),a->nil};
        P labels=alloc(&s,90,32);
        if(!labels) return 2;
        put(labels,11,8);put(labels,15,marker<<1);
        for(int k=1;k<=3;k++) {
            jstring value=(*e)->GetObjectArrayElement(e,response,k);
            if(!value || (*e)->ExceptionCheck(e)) return 2;
            P label=dartString(e,&s,value);
            if(!label) return 2;
            put(labels,15+4*k,label);
        }
        __atomic_store_n((P*)(a->thr+96),s.top,__ATOMIC_RELEASE);
        return labels;
    }
    if((*e)->GetArrayLength(e,response)!=1) return 2;
    int decision=number(e,(*e)->GetObjectArrayElement(e,response,0));
    if(op==2 && minute<0 && decision==4 && days==1) {
        P ac=field(a,field(a,a->a,39),59);
        if(cid(ac)!=902) return 2;
        put(ac,7,a->nil+48);
    }
    return decision;
}
static P dispatch(const char *arg,int length,int operation) {
    if(operation!=100) return remote_local_setting(arg,length,operation);
    Args *a=(Args*)arg;
    P fallback=(a->op==1||a->op==11||a->op==12)?a->b:2;
    JNIEnv *e=0;
    jint state=(*vm)->GetEnv(vm,(void**)&e,JNI_VERSION_1_6);
    int attached=state==JNI_EDETACHED;
    if(attached && (*vm)->AttachCurrentThread(vm,(void**)&e,0)!=JNI_OK) return fallback;
    if(!e) return fallback;
    P result=fallback;
    if((*e)->PushLocalFrame(e,32)==JNI_OK) {
        result=invoke(e,a);
        if((*e)->ExceptionCheck(e)) { (*e)->ExceptionClear(e); result=fallback; }
        (*e)->PopLocalFrame(e,0);
    }
    if((*e)->ExceptionCheck(e)) (*e)->ExceptionClear(e);
    if(attached) (*vm)->DetachCurrentThread(vm);
    return result;
}
JNIEXPORT jboolean JNICALL Java_app_sensibo_morphe_key_PowerBridge_installNative(JNIEnv *e,jclass type) {
    if(!original_install(e,type)) return JNI_FALSE;
    P base=0;
    dl_iterate_phdr(find_snapshot,&base);
    if(!base) return JNI_FALSE;
    jclass cls=(*e)->FindClass(e,"app/sensibo/morphe/key/ScheduleEditor");
    if(cls && !editor) editor=(*e)->NewGlobalRef(e,cls);
    if(editor) route=(*e)->GetStaticMethodID(e,editor,"route",
            "(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)[Ljava/lang/String;");
    if((*e)->ExceptionCheck(e)) (*e)->ExceptionClear(e);
    if(!route) return JNI_FALSE;
    __atomic_store_n((P*)(base+0xee0080),(P)dispatch,__ATOMIC_RELEASE);
    return JNI_TRUE;
}
// A headless Flutter engine may start without constructing MainActivity.
JNIEXPORT jboolean JNICALL Java_app_sensibo_morphe_key_Geo_install(JNIEnv *e,jclass ignored) {
    jclass bridge=(*e)->FindClass(e,"app/sensibo/morphe/key/PowerBridge");
    return bridge ? Java_app_sensibo_morphe_key_PowerBridge_installNative(e,bridge) : JNI_FALSE;
}
