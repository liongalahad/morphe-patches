/* Replace only the native key row's copy callback. x0 is the clicked key
 * retained by the original Flutter closure across the ClipboardData allocation. */
.text
.global choose_key
choose_key:
    tbz w0,#0,done
    ldur w3,[x0,#-1]
    ubfx w3,w3,#12,#20
    cmp w3,#94
    b.ne done
    ldur w1,[x0,#7]
    lsr w1,w1,#1
    cbz w1,done
    cmp w1,#512
    b.hi done
    adrp x16,key_callback
    add x16,x16,:lo12:key_callback
    ldar x16,[x16]
    cbz x16,done
    mov x9,sp
    and x10,x15,#-16
    mov sp,x10
    stp x9,x15,[sp,#-32]!
    str x30,[sp,#16]
    add x0,x0,#15
    blr x16
    ldr x30,[sp,#16]
    ldp x9,x15,[sp],#32
    mov sp,x9
done:
    mov x0,x22
    ret
