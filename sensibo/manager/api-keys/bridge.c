#include <jni.h>
#include <stddef.h>
#include <stdint.h>

struct dl_phdr_info { uintptr_t addr; const char *name; };
extern int dl_iterate_phdr(int (*)(struct dl_phdr_info *, size_t, void *), void *);

static JavaVM *vm;
static jclass bridge;
static jmethodID choose;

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

static void select_key(const jbyte *key, jint size, jint reveal) {
    if(!key || size<1 || size>512) return;
    for(jint i=0; i<size; ++i) if(key[i]<33 || key[i]>126) return;
    JNIEnv *env=0;
    jint state=(*vm)->GetEnv(vm,(void **)&env,JNI_VERSION_1_6);
    if(state!=JNI_OK && (state!=JNI_EDETACHED || (*vm)->AttachCurrentThread(vm,(void **)&env,0)!=JNI_OK)) return;
    jbyteArray value=(*env)->NewByteArray(env,size);
    if(value) {
        (*env)->SetByteArrayRegion(env,value,0,size,key);
        if(!(*env)->ExceptionCheck(env)) (*env)->CallStaticVoidMethod(env,bridge,choose,value,(jboolean)(reveal!=0));
        (*env)->DeleteLocalRef(env,value);
    }
    if((*env)->ExceptionCheck(env)) (*env)->ExceptionClear(env);
    if(state==JNI_EDETACHED) (*vm)->DetachCurrentThread(vm);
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
    choose=(*env)->GetStaticMethodID(env,bridge,"offer","([BZ)V");
    if(!choose) return JNI_FALSE;
    __atomic_store_n((uintptr_t *)(base+0xee0090),(uintptr_t)select_key,__ATOMIC_RELEASE);
    return JNI_TRUE;
}
