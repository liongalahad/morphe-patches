#include <jni.h>
#include <stddef.h>
#include <stdint.h>

struct dl_phdr_info { uintptr_t addr; const char *name; };
extern int dl_iterate_phdr(int (*)(struct dl_phdr_info *, size_t, void *), void *);

static JavaVM *vm;
static jclass controller;
static jmethodID dispatch;

static int snapshot(struct dl_phdr_info *info, size_t size, void *data) {
    (void)size;
    const char *name=info->name;
    const char *base=name;
    for(const char *p=name; *p; ++p) if(*p=='/') base=p+1;
    const char target[]="libapp.so";
    int i=0;
    while(base[i] && base[i]==target[i]) ++i;
    if(base[i]!=target[i]) return 0;
    *(uintptr_t *)data=info->addr;
    return 1;
}

static int call_android(const char *bytes, int size, int operation, int selection) {
    char id[33];
    if(!bytes || size<1 || size>32) return operation ? 4096 : 0;
    for(int i=0; i<size; ++i) {
        unsigned char c=bytes[i];
        if(!((c>='A' && c<='Z') || (c>='a' && c<='z') ||
                (c>='0' && c<='9') || c=='-' || c=='_')) return operation ? 4096 : 0;
        id[i]=c;
    }
    id[size]=0;
    JNIEnv *env=0;
    jint state=(*vm)->GetEnv(vm,(void **)&env,JNI_VERSION_1_6);
    if(state!=JNI_OK && (state!=JNI_EDETACHED || (*vm)->AttachCurrentThread(vm,(void **)&env,0)!=JNI_OK)) return operation ? 4096 : 0;
    int result=operation ? 4096 : 0;
    jstring value=(*env)->NewStringUTF(env,id);
    if(value) {
        result=(*env)->CallStaticIntMethod(env,controller,dispatch,value,(jint)operation,(jint)selection);
        (*env)->DeleteLocalRef(env,value);
    }
    if((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        result=operation ? 4096 : 0;
    }
    if(state==JNI_EDETACHED) (*vm)->DetachCurrentThread(vm);
    return result;
}

static int standalone_settings(const char *bytes, int size, int operation) {
    if(operation==4) call_android(bytes,size,2,0);
    return 0;
}

JNIEXPORT jboolean JNICALL Java_app_sensibo_morphe_key_PhoneAutoOff_install(JNIEnv *env, jclass cls) {
    uintptr_t base=0;
    dl_iterate_phdr(snapshot,&base);
    if(!base) return JNI_FALSE;
    // Bind only an APK carrying our exact hook and reserved callback slot.
    if((*(uint32_t *)(base+0xcad254)&0xfc000000)!=0x14000000 ||
            *(uint32_t *)(base+0xedf000)!=0xaa0103e2) return JNI_FALSE;
    if((*env)->GetJavaVM(env,&vm)!=JNI_OK) return JNI_FALSE;
    if(!controller) controller=(*env)->NewGlobalRef(env,cls);
    if(!controller) return JNI_FALSE;
    dispatch=(*env)->GetStaticMethodID(env,controller,"dispatch","(Ljava/lang/String;II)I");
    if(!dispatch) return JNI_FALSE;
    uintptr_t empty=0;
    __atomic_compare_exchange_n((uintptr_t *)(base+0xee0080),&empty,
            (uintptr_t)standalone_settings,0,__ATOMIC_RELEASE,__ATOMIC_RELAXED);
    __atomic_store_n((uintptr_t *)(base+0xee0088),(uintptr_t)call_android,__ATOMIC_RELEASE);
    return JNI_TRUE;
}
