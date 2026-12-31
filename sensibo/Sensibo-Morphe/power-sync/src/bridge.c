#include <jni.h>
#include <stdint.h>

struct LoadedImage {
    uintptr_t base;
    const char *name;
};

extern int dl_iterate_phdr(int (*callback)(struct LoadedImage *, unsigned long, void *), void *data);

static JavaVM *vm;
static jclass java_class;
static jmethodID java_callback;

static int find_snapshot(struct LoadedImage *info, unsigned long size, void *data) {
    (void) size;
    const char *name = info->name;
    if (!name)
        return 0;
    const char *leaf = name;
    for (; *name; name++) {
        if (*name == '/')
            leaf = name + 1;
    }
    const char *expected = "libapp.so";
    while (*leaf && *leaf == *expected) {
        leaf++;
        expected++;
    }
    if (*leaf || *expected)
        return 0;
    *(uintptr_t *) data = info->base;
    return 1;
}

static int remote_local_setting(const char *device, int length, int operation) {
    char id[33];
    if (length < 1 || length > 32)
        return 0;
    /* Copy while this Dart thread owns the heap and before calling any JVM code. */
    for (int i = 0; i < length; i++) {
        char ch = device[i];
        if (!((ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z')
                || (ch >= '0' && ch <= '9') || ch == '_' || ch == '-'))
            return 0;
        id[i] = ch;
    }
    id[length] = 0;

    JNIEnv *env = 0;
    jint state = (*vm)->GetEnv(vm, (void **) &env, JNI_VERSION_1_6);
    int attached = state == JNI_EDETACHED;
    if (attached && (*vm)->AttachCurrentThread(vm, (void **) &env, 0) != JNI_OK)
        return 0;
    if (!env)
        return 0;
    jstring java_id = (*env)->NewStringUTF(env, id);
    int result = java_id ? (*env)->CallStaticBooleanMethod(env, java_class, java_callback,
            java_id, (jint) operation) : 0;
    if ((*env)->ExceptionCheck(env)) {
        (*env)->ExceptionClear(env);
        result = 0;
    }
    if (java_id)
        (*env)->DeleteLocalRef(env, java_id);
    if (attached)
        (*vm)->DetachCurrentThread(vm);
    return result;
}

JNIEXPORT jboolean JNICALL Java_app_sensibo_morphe_key_PowerBridge_installNative(
        JNIEnv *env, jclass type) {
    uintptr_t base = 0;
    dl_iterate_phdr(find_snapshot, &base);
    if (!base) return JNI_FALSE;
    const uint32_t *hook = (const uint32_t *) (base + 0xcc7620);
    if ((*hook >> 26) != 0x25 || (base + 0xcc7620 + ((*hook & 0x03ffffff) << 2)) != base + 0xed7000)
        return JNI_FALSE;
    if (!vm && (*env)->GetJavaVM(env, &vm) != JNI_OK)
        return JNI_FALSE;
    if (!java_class)
        java_class = (*env)->NewGlobalRef(env, type);
    if (!java_callback && java_class)
        java_callback = (*env)->GetStaticMethodID(env, java_class, "setting", "(Ljava/lang/String;I)Z");
    if ((*env)->ExceptionCheck(env)) (*env)->ExceptionClear(env);
    if (!java_callback) return JNI_FALSE;
    __atomic_store_n((uintptr_t *) (base + 0xee0080), (uintptr_t) remote_local_setting, __ATOMIC_RELEASE);
    return JNI_TRUE;
}
