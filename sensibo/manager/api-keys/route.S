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

/* A transient Dart array roots [Delete, reveal callback, Text(name)] across
 * the stock widget allocation safepoints. Only Widgets enter the rendered
 * child lists. These leaf paths allocate nothing and retain no native roots. */
.org 0x80
row_actions:
    ldur x0,[x29,#-40]
    ldur w0,[x0,#15]    // Delete button
    stur w0,[x2,#27]
    ldur x0,[x29,#-56]  // Select button
    stur w0,[x2,#23]
    ldur x0,[x29,#-24]  // Reveal button
    stur w0,[x2,#19]
    b actions_ready
.org 0xb0
row_name:
    ldur x0,[x29,#-40]
    ldur w0,[x0,#23]    // Text(name), directly constrained by the Column
    b name_ready

/* Set up a separate Context for the reveal action. Its null parent marks an
 * explicit preview; the existing Select closure keeps its original parent.
 * Allocation calls stay at existing Dart safepoints in the stock function. */
.org 0xd0
prepare_reveal_callback:
    stur w22,[x0,#11]
    ldur x16,[x29,#-16]
    ldur w16,[x16,#15]
    stur w16,[x0,#15]
    mov x3,x0
    add x1,x27,#0x3d,lsl #12
    ldr x1,[x1,#1312]
    mov x2,#0x40
    str x22,[x15]
    b allocate_reveal_callback
.org 0x100
prepare_mask:
    mov x1,x9
    mov x2,#12           // Six bullets, independent of secret length.
    b multiply_mask
.org 0x110
save_mask:
    stur x0,[x29,#-24]
    fmov d0,#16.0
    stur d0,[x29,#-72]
    b allocate_mask_style
.org 0x120
prepare_reveal_icon:
    add x16,x27,#0x4c,lsl #12
    ldr x16,[x16,#0x998]  // Material visibility icon from the password field.
    stur w16,[x0,#11]
    stur x0,[x29,#-24]
    str x22,[x15]
    b allocate_reveal_button
.org 0x140
finish_reveal_button:
    ldur x3,[x29,#-40]
    ldur w16,[x3,#19]
    stur w16,[x0,#59]    // onPressed
    add x16,x22,#0x30
    stur w16,[x0,#79]
    add x16,x27,#0xa,lsl #12
    ldr x16,[x16,#0xf70] // Show
    stur w16,[x0,#83]
    ldur x16,[x29,#-24]
    stur w16,[x0,#31]    // icon
    add x16,x27,#0x24,lsl #12
    ldr x16,[x16,#344]
    stur w16,[x0,#111]
    stur x0,[x29,#-24]
    b reveal_button_ready
.org 0x190
choose_mode:
    b load_selection

.org 0x1b0
row_parts:
    stur x2,[x29,#-40]
    b parts_ready

.org 0x1c0
load_selection:
    ldr x2,[x29,#16]
    ldur w2,[x2,#31]
    add x2,x2,x28,lsl #32
    ldur w4,[x2,#15]   // Context variable holds ApiKey(name, key).
    add x4,x4,x28,lsl #32
    ldur w4,[x4,#7]
    add x4,x4,x28,lsl #32
    ldur w2,[x2,#11]
    cmp w2,w22
    cset w2,eq
    b dispatch_key


/* The fresh Icon is rooted in its regular tagged frame slot. Query only the
 * saved local credential, leaving the Flutter model and account untouched. */
.org 0x200
row_indicator:
    stur x2,[x29,#-64]
    ldur x3,[x29,#-16]
    ldur w3,[x3,#15]
    add x3,x3,x28,lsl #32
    ldur w4,[x3,#7]    // Name, OneByteString or TwoByteString.
    add x4,x4,x28,lsl #32
    ldur w0,[x3,#11]
    add x0,x0,x28,lsl #32
    tbz w0,#0,inactive
    ldur w3,[x0,#-1]
    ubfx w3,w3,#12,#20
    cmp w3,#94
    b.ne inactive
    ldur w1,[x0,#7]
    lsr w1,w1,#1
    cbz w1,inactive
    cmp w1,#512
    b.hi inactive
    adrp x16,key_callback
    add x16,x16,:lo12:key_callback
    ldar x16,[x16]
    cbz x16,inactive
    add x0,x0,#15
    mov w2,#2
    mov x9,sp
    and x10,x15,#-16
    mov sp,x10
    stp x9,x15,[sp,#-32]!
    str x30,[sp,#16]
    blr x16
    ldr x30,[sp,#16]
    ldp x9,x15,[sp],#32
    mov sp,x9
    cbz w0,inactive
    add x3,x27,#0x22,lsl #12
    ldr x3,[x3,#0x348] // Selected accessibility label.
    stur x3,[x29,#-32]
    add x0,x27,#0x30,lsl #12
    ldr x0,[x0,#0xdf0] // Existing Material check.
    ldur x1,[x29,#-56] // Existing active accent.
    b finish_indicator
inactive:
    add x0,x27,#0x39,lsl #12
    ldr x0,[x0,#0x2b0] // Material radio_button_unchecked.
    add x1,x27,#0x3b,lsl #12
    ldr x1,[x1,#0xa78] // Stock Material grey 600.
finish_indicator:
    ldur x2,[x29,#-64]
    stur w0,[x2,#11]
    stur w1,[x2,#35]
    b indicator_ready

// The native bridge forwards cover/pop events only while the picker widget
// exists. Nothing here depends on the route name or retains a Dart object.
.balign 16
.global key_route_transition
key_route_transition:
    ldur w3,[x1,#0x53]
    add x3,x3,x28,lsl #32
    cmp w0,w3
    b.eq commit_route
    adrp x16,key_callback
    add x16,x16,:lo12:key_callback
    ldar x16,[x16]
    cbz x16,commit_route
    cmp w3,w22
    b.eq commit_route
    ldur w4,[x3,#0x13]
    add x4,x4,x28,lsl #32
    ldur x4,[x4,#7]
    sub x4,x4,#1
    cmp x4,#9
    mov w2,#6            // Another route covers the old top.
    mov w5,#7            // A route was popped, uncovering the previous page.
    csel w2,w2,w5,ls
    mov x9,sp
    and x10,x15,#-16
    mov sp,x10
    stp x9,x15,[sp,#-32]!
    stp x0,x1,[sp,#16]
    blr x16
    ldp x0,x1,[sp,#16]
    ldp x9,x15,[sp],#32
    mov sp,x9
commit_route:
    stur w0,[x1,#0x53]   // Original store; original write barrier follows.
    b route_committed

// Exact picker lifecycle, independent of the enclosing RouteSettings.name.
.balign 16
.global picker_mounted, picker_disposed
picker_mounted:
    mov w4,#3
    bl picker_event
    mov x0,x22
    b picker_init_return
picker_disposed:
    ldur w6,[x2,#-1]
    ubfx w6,w6,#12,#20
    mov w7,#0x12fc     // ApiKeysWidget.createState's allocator tags 0x012fc21c.
    cmp w6,w7
    b.ne finish_dispose
    mov w4,#5
    bl picker_event
finish_dispose:
    stur w22,[x2,#15]
    b picker_dispose_return

picker_event:
    adrp x16,key_callback
    add x16,x16,:lo12:key_callback
    ldar x16,[x16]
    cbz x16,skip_picker_event
    mov x9,sp
    and x10,x15,#-16
    mov sp,x10
    stp x9,x15,[sp,#-48]!
    stp x1,x2,[sp,#16]
    str x30,[sp,#32]
    mov w2,w4
    blr x16
    ldr x30,[sp,#32]
    ldp x1,x2,[sp,#16]
    ldp x9,x15,[sp],#48
    mov sp,x9
skip_picker_event:
    ret

// The generic NavigatorState.pop has already resolved its top RouteEntry in
// x0, but has not changed its state. Both the toolbar and system Back use it.
.balign 16
.global before_picker_pop
before_picker_pop:
    adrp x16,key_callback
    add x16,x16,:lo12:key_callback
    ldar x16,[x16]
    cbz x16,normal_pop
    mov x9,sp
    and x10,x15,#-16
    mov sp,x10
    stp x9,x15,[sp,#-32]!
    stp x0,x30,[sp,#16]
    mov w2,#8
    blr x16
    mov w3,w0
    ldp x0,x30,[sp,#16]
    ldp x9,x15,[sp],#32
    mov sp,x9
    cmp w3,#1
    b.ne check_hidden
    b pop_return          // Keep the outgoing picker frame frozen.
check_hidden:
    cmp w3,#2
    b.ne normal_pop
    // Only the now-hidden managed picker. TransitionRoute._controller is
    // initialized on push. Duration.zero is an immutable old-space constant.
    ldur w1,[x0,#7]
    add x1,x1,x28,lsl #32
    ldur w1,[x1,#55]
    cmp w1,w22
    b.eq normal_pop
    add x1,x1,x28,lsl #32
    ldr x3,[x27,#0x23a0]
    stur w3,[x1,#43]      // AnimationController.reverseDuration
normal_pop:
    mov x1,x0
    b pop_continue

.balign 16
.global picker_animation_complete
picker_animation_complete:
    mov w4,#9
    bl picker_event
    ldur x2,[x29,#-8]    // Original TransitionRoute, also rooted by this frame.
    b animation_continue
