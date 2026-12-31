#include <jni.h>
#include <stddef.h>
#include <stdint.h>

struct dl_phdr_info { uintptr_t addr; const char *name; };
extern int dl_iterate_phdr(int (*)(struct dl_phdr_info *, size_t, void *), void *);

static JavaVM *vm;
static jclass bridge;
static jmethodID choose;
static jmethodID matches;
static jmethodID route;
static jmethodID before_pop;
// Flutter delivers these events on its UI thread. Keep modal depth in
// lockstep with route changes, before queued Android UI work can run.
static int picker_live;
static int cover_depth;

static int app_library(struct dl_phdr_info *info, size_t size, void *data) {
    (void)size;
    const char *name=info->name;
    if(!name) return 0;
    const char *base=name;
    for(const char *p=name; *p; ++p) if(*p=='/') base=p+1;
    const char target[]="libapp.so";
    size_t i=0;
    while(base[i] && base[i]==target[i]) ++i;
    if(base[i]!=target[i]) return 0;
    *(uintptr_t *)data=info->addr;
    return 1;
}

// Dart compressed strings in the verified 6029 model are Latin-1 or UTF-16.
static jstring display_name(JNIEnv *env, uintptr_t tagged) {
    if (!(tagged & 1)) return 0;
    const uint8_t *object=(const uint8_t *)(tagged-1);
    unsigned kind=(*(const uint32_t *)object)>>12;
    if(kind!=94 && kind!=95) return 0;
    uint32_t count=(*(const uint32_t *)(object+8))>>1;
    // Ignore anomalously large labels, retaining the masked local identifier.
    if(count>4096) return 0;
    if(kind==95) return (*env)->NewString(env,(const jchar *)(object+16),(jsize)count);
    // Keep the whole bounded label for Java to redact before displaying it.
    jchar name[count ? count : 1];
    for(uint32_t i=0; i<count; ++i) name[i]=object[16+i];
    return (*env)->NewString(env,name,(jsize)count);
}

static jint select_key(const jbyte *key, jint size, jint mode, uintptr_t unused, uintptr_t name) {
    (void)unused;
    int route_event=mode>=3 && mode<=9;
    if(mode==3) __atomic_store_n(&picker_live,1,__ATOMIC_RELAXED);
    if(mode==5) __atomic_store_n(&picker_live,0,__ATOMIC_RELAXED);
    if(mode==3 || mode==5) cover_depth=0;
    if(mode>=6 && mode<=8 && !__atomic_load_n(&picker_live,__ATOMIC_RELAXED)) return 0;
    if(mode==6) ++cover_depth;
    if(mode==7 && cover_depth>0) --cover_depth;
    if(mode==8 && cover_depth) return 0;
    if(!route_event) {
        if(!key || size<1 || size>512) return 0;
        for(jint i=0; i<size; ++i) if(key[i]<33 || key[i]>126) return 0;
    }
    JNIEnv *env=0;
    jint state=(*vm)->GetEnv(vm,(void **)&env,JNI_VERSION_1_6);
    if(state!=JNI_OK && (state!=JNI_EDETACHED || (*vm)->AttachCurrentThread(vm,(void **)&env,0)!=JNI_OK)) return 0;
    jint active=0;
    if(mode==8) active=(*env)->CallStaticIntMethod(env,bridge,before_pop);
    else if(route_event) (*env)->CallStaticVoidMethod(env,bridge,route,mode);
    jbyteArray value=route_event ? 0 : (*env)->NewByteArray(env,size);
    if(value) {
        (*env)->SetByteArrayRegion(env,value,0,size,key);
        jstring label=0;
        if(mode!=1 && !(*env)->ExceptionCheck(env)) label=display_name(env,name);
        if(!(*env)->ExceptionCheck(env)) {
            if(mode==2) active=(*env)->CallStaticBooleanMethod(env,bridge,matches,value,label);
            else (*env)->CallStaticVoidMethod(env,bridge,choose,value,(jboolean)(mode==1),label);
        }
        if(label) (*env)->DeleteLocalRef(env,label);
        (*env)->DeleteLocalRef(env,value);
    }
    if((*env)->ExceptionCheck(env)) { (*env)->ExceptionClear(env); active=0; }
    if(state==JNI_EDETACHED) (*vm)->DetachCurrentThread(vm);
    return active;
}

JNIEXPORT jboolean JNICALL Java_app_sensibo_morphe_key_NativeApiKeys_install(JNIEnv *env, jclass cls) {
    uintptr_t base=0;
    dl_iterate_phdr(app_library,&base);
    // Bind only to the known Sensibo hook and the expected reserved callback slot.
    if(!base || *(uint32_t *)(base+0xcaf3e0)!=0x9408c008 ||
            *(uint32_t *)(base+0xedf400)!=0x36000300) return JNI_FALSE;
    if((*env)->GetJavaVM(env,&vm)!=JNI_OK) return JNI_FALSE;
    if(!bridge) bridge=(*env)->NewGlobalRef(env,cls);
    if(!bridge) return JNI_FALSE;
    choose=(*env)->GetStaticMethodID(env,bridge,"offer","([BZLjava/lang/String;)V");
    matches=(*env)->GetStaticMethodID(env,bridge,"matches","([BLjava/lang/String;)Z");
    route=(*env)->GetStaticMethodID(env,bridge,"routeChanged","(I)V");
    before_pop=(*env)->GetStaticMethodID(env,bridge,"beforePickerPop","()I");
    if(!choose || !matches || !route || !before_pop) return JNI_FALSE;
    __atomic_store_n((uintptr_t *)(base+0xee0090),(uintptr_t)select_key,__ATOMIC_RELEASE);
    return JNI_TRUE;
}
