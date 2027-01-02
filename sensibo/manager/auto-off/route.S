/* Sensibo 3.8.24. These hooks keep the stock Flutter screen, picker and
 * switch. A synchronous local settings commit replaces the stock request.
 * Policy checks, Dart allocations, and repaint callbacks stay in stock code. */
.text

.macro expand reg, wreg, object, slot
    ldur \wreg,[\object,#\slot]
    add \reg,\reg,x28,lsl #32
.endm

.global auto_off_active
auto_off_active:
    mov x2,x1
active_device:
    mov w3,wzr
    mov w4,wzr
    sub x15,x15,#16
    str x30,[x15]
    bl dispatch_device
    ldr x30,[x15]
    add x15,x15,#16
    b as_enabled

.global auto_off_minutes
auto_off_minutes:
    mov x2,x1
    mov w3,wzr
    mov w4,wzr
    bl dispatch_device
    and w1,w0,#2047
    b init_duration

.global auto_off_card
auto_off_card:
    expand x2,w2,x1,11
    cmp w2,w22
    b.eq card_off
    expand x2,w2,x2,11
    expand x2,w2,x2,31
    ldr w17,[x26,#144]
    cmp w2,w17
    b.eq card_off
    cmp w2,w22
    b.eq card_off
    b active_device

card_off:
    add x0,x22,#48
    ret

as_enabled:
    tst w0,#2048
    add x0,x22,#32
    add x1,x22,#48
    csel x0,x0,x1,ne
    ret

.global auto_off_save
auto_off_save:
    tbnz w3,#4,1f
    b policy_block
1:
    mov x2,x1                     // Device after the stock policy check.
    ldur x5,[x29,#-8]             // _AutoOffWidgetState.
    expand x6,w6,x5,31            // Selected duration.
    ldr w17,[x26,#144]
    cmp w6,w17
    b.eq use_error
    cmp w6,w22
    b.eq use_error
    tbz w6,#0,use_error
    ldur x4,[x6,#7]               // Duration in microseconds.
    mov x6,#0x8700
    movk x6,#0x393,lsl #16        // 60,000,000 microseconds.
    sdiv x4,x4,x6
    cmp x4,#1439
    b.hi use_error
    ldur w6,[x5,#23]              // Flutter switch value.
    add x17,x22,#32
    cmp w6,w17
    cset w6,eq
    orr w4,w4,w6,lsl #11
    mov w3,#1
    bl dispatch_device
    tbnz w0,#13,missing_key
    tbnz w0,#12,restore_switch
    mov x0,x22
    b local_success
missing_key:
    // The credential dialog is the feedback for this rejection. Restore the
    // saved switch and repaint through the existing local UI callback.
    bl as_enabled
    ldur x5,[x29,#-8]
    stur w0,[x5,#23]
    mov x0,x22
    b local_success
restore_switch:
    bl as_enabled
    ldur x5,[x29,#-8]
    stur w0,[x5,#23]
use_error:
    mov x0,x22
    ldur x3,[x29,#-16]
    b local_error

dispatch_device:
    expand x2,w2,x2,143           // Device.id.
    tbz w2,#0,unavailable
    ldur w0,[x2,#-1]
    lsr w0,w0,#12
    cmp w0,#94                   // OneByteString.
    b.ne unavailable
    ldur w0,[x2,#7]
    lsr w0,w0,#1
    cbz w0,unavailable
    cmp w0,#32
    b.hi unavailable
    adrp x16,auto_off_callback
    add x16,x16,:lo12:auto_off_callback
    ldar x16,[x16]
    cbz x16,unavailable
    mov x9,sp
    and x10,x15,#-16
    mov sp,x10
    stp x9,x15,[sp,#-32]!
    str x30,[sp,#16]
    mov w1,w0
    add x0,x2,#15
    mov w2,w3
    mov w3,w4
    blr x16
    ldr x30,[sp,#16]
    ldp x9,x15,[sp],#32
    mov sp,x9
    ret
unavailable:
    lsl w0,w3,#12
    ret
