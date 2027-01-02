/* Source-only bridge for the exact ARM64 schedule model.
 * x1 = ManageScheduleScreenBloc, w2 = operation. Returns a Dart boolean.
 * No call to Dart or stock schedule endpoints. The bridge only forwards
 * validated short identifiers to the existing local JNI callback.
 */
.section .text.schedule,"ax",%progbits
.balign 4
.global schedule_setting
schedule_setting:
    cmp w1, w22
    b.eq .Lfalse
    ldr x17, [x26, #0x90]
    cmp w1, w17
    b.eq .Lfalse

    ldur w3, [x1, #0x23]   // Bloc._device
    cmp w3, w17
    b.eq .Lfalse
    cmp w3, w22
    b.eq .Lfalse
    add x3, x3, x28, lsl #32
    ldur w3, [x3, #0x8f]   // Device.id

    ldur w4, [x1, #0x27]   // Bloc._scheduleUiModel
    cmp w4, w17
    b.eq .Lfalse
    cmp w4, w22
    b.eq .Lfalse
    add x4, x4, x28, lsl #32
    ldur w4, [x4, #0x27]   // ScheduleUi.id

    adrp x16, existing_callback
    add x16, x16, :lo12:existing_callback
    ldar x16, [x16]
    cbz x16, .Lfalse
    cmp w3, w22
    b.eq .Lfalse
    tbz w3, #0, .Lfalse
    add x0, x3, x28, lsl #32
    ldur w1, [x0, #-1]
    ubfx w1, w1, #12, #20
    cmp w1, #94
    b.ne .Lfalse
    ldur w1, [x0, #7]
    lsr w1, w1, #1
    cmp w1, #32
    b.hi .Lfalse
    cbz w1, .Lfalse
    add x0, x0, #15

    cmp w4, w22
    b.eq .Lnew
    tbz w4, #0, .Lfalse
    add x4, x4, x28, lsl #32
    ldur w5, [x4, #-1]
    ubfx w5, w5, #12, #20
    cmp w5, #94
    b.ne .Lfalse
    ldur w5, [x4, #7]
    lsr w5, w5, #1
    cmp w5, #32
    b.hi .Lfalse
    cbz w5, .Lfalse
    add x4, x4, #15
    b .Ldispatch

.Lnew:
    adr x4, .LnewText
    mov w5, #3

.Ldispatch:
    mov x9, sp
    and x10, x15, #-16
    mov sp, x10
    stp x9, x15, [sp, #-64]!
    stp x30, x16, [sp, #16]
    stp x4, x5, [sp, #32]
    str x2, [sp, #48]
    mov w2, #10
    blr x16
    cbz w0, .Lrestore
    ldp x0, x1, [sp, #32]
    ldr x2, [sp, #48]
    ldr x16, [sp, #24]
    blr x16
.Lrestore:
    ldr x30, [sp, #16]
    ldp x9, x15, [sp], #64
    mov sp, x9
    cbz w0, .Lfalse
    add x0, x22, #0x20
    ret
.Lfalse:
    add x0, x22, #0x30
    ret
.LnewText:
    .ascii "new"

.balign 4
.macro from_widget reg
    ldur w1, [\reg, #0x13]
    add x1, x1, x28, lsl #32
.endm

/* UI read and write hooks use the original Flutter widgets and repaint path. */
.global schedule_open
schedule_open:
    ldur x0, [x29, #-8]
    from_widget x0
    mov w2, #11
    bl schedule_setting
    ldur x0, [x29, #-8]
    b after_open

.global checkbox_read
checkbox_read:
    sub x15, x15, #16
    stp x0, x2, [x15]
    mov w2, #12
    bl schedule_setting
    mov x1, x0
    ldp x0, x2, [x15], #16
    b after_checkbox_read

.global checkbox_write
checkbox_write:
    tst w2, #16
    mov w2, #13
    cinc w2, w2, eq
    b schedule_setting

.global section_expanded
section_expanded:
    ldur x0, [x29, #-8]
    from_widget x0
    mov w2, #12
    bl schedule_setting
    mov x3, x0
    b after_section_expanded

.global select_read
select_read:
    ldur x0, [x29, #-8]
    from_widget x0
    mov w2, #17
    bl schedule_setting
    tbz w0, #4, .Lselected
    ldur x0, [x29, #-8]
    from_widget x0
    mov w2, #18
    bl schedule_setting
    tbz w0, #4, .Loff
    mov x0, x22
    b .Lselected
.Loff:
    add x0, x22, #0x30
.Lselected:
    ldur x5, [x29, #-0x18]
    b after_select_read

.global select_write
select_write:
    cmp w2, w22
    b.eq .Lunset
    tst w2, #16
    mov w2, #15
    cinc w2, w2, eq
    b schedule_setting
.Lunset:
    mov w2, #22
    b schedule_setting

/* Invoke the stock save unless this local action needs the user's attention.
 * The native stack frame already belongs to the stock save function. */
.global save_gate
save_gate:
    add x16, x22, #0x20
    ldur x0, [x29, #-8]
    from_widget x0
    ldur w3, [x1, #0x27]
    ldr w17, [x26, #0x90]
    cmp w3, w17
    b.eq .Lcontinue_save
    cmp w3, w22
    b.eq .Lcontinue_save
    add x3, x3, x28, lsl #32
    ldur w3, [x3, #7]
    cmp w3, w16
    mov w2, #24
    cinc w2, w2, eq
    bl schedule_setting
    tbz w0, #4, .Lskip_save
.Lnormal_save:
    b confirm_gate
.Lcontinue_save:
    ldur x0, [x29, #-8]
    add x16, x22, #0x20
    b after_save_gate
.Lskip_save:
    b skip_stock_save

/* Validate the exact stock ApiResponse map's status before persisting a draft.
 * Only the verified JSON LinkedHashMap/List/Latin1 string layout is accepted.
 * Neither this check nor the JNI routine calls into the Dart VM. */
.global response_success
response_success:
    tbz w0, #0, .Lunsuccessful
    ldur w3, [x0, #-1]
    ubfx w3, w3, #12, #20
    cmp w3, #834
    b.ne .Lunsuccessful
    ldur w3, [x0, #7]
    tbz w3, #0, .Lunsuccessful
    add x3, x3, x28, lsl #32
    ldur w4, [x3, #-1]
    ubfx w4, w4, #12, #20
    mov w5, #86 // concrete dart:_compact_hash _Map, see 0x70a1d0
    cmp w4, w5
    b.ne .Lunsuccessful
    ldur w4, [x3, #0xf]
    ldur w5, [x3, #0x13]
    tst w5, #3
    b.ne .Lunsuccessful
    cmp w5, #128
    b.hi .Lunsuccessful
    tbz w4, #0, .Lunsuccessful
    add x4, x4, x28, lsl #32
    ldur w6, [x4, #-1]
    ubfx w6, w6, #12, #20
    cmp w6, #90
    b.ne .Lunsuccessful
    ldur w6, [x4, #0xb]
    cmp w5, w6
    b.hi .Lunsuccessful
    add x4, x4, #15
    lsl w5, w5, #1
    add x5, x4, x5
    adr x8, .Lstatus
    ldr w7, [x8]
    ldrh w8, [x8, #4]
.Lsearch:
    cmp x4, x5
    b.hs .Lunsuccessful
    ldp w6, w9, [x4], #8
    tbz w6, #0, .Lsearch
    add x6, x6, x28, lsl #32
    ldur w10, [x6, #-1]
    ubfx w10, w10, #12, #20
    cmp w10, #94
    b.ne .Lsearch
    ldur w10, [x6, #7]
    cmp w10, #12
    b.ne .Lsearch
    ldur w10, [x6, #15]
    cmp w10, w7
    b.ne .Lsearch
    ldurh w10, [x6, #19]
    cmp w10, w8
    b.ne .Lsearch
    tbz w9, #0, .Lunsuccessful
    add x9, x9, x28, lsl #32
    ldur w10, [x9, #-1]
    ubfx w10, w10, #12, #20
    cmp w10, #94
    b.ne .Lunsuccessful
    ldur w10, [x9, #7]
    cmp w10, #14
    b.ne .Lunsuccessful
    ldur x10, [x9, #15]
    adr x11, .Lsuccess
    ldr x11, [x11]
    and x10, x10, #0x00ffffffffffffff
    cmp x10, x11
    cset w0, eq
    ret
.Lunsuccessful:
    mov w0, wzr
    ret
.Lstatus:
    .ascii "status"
.balign 8
.Lsuccess:
    .asciz "success"

/* Java adapter argument frame. x14 is the only result register. Preserve all
 * live Dart integer registers including the Dart stack and original link. */
.macro route_call op, a, b, fallback=2
    sub x15,x15,#224
    stp x0,x1,[x15,#64]
    stp x2,x3,[x15,#80]
    stp x4,x5,[x15,#96]
    stp x6,x7,[x15,#112]
    stp x8,x9,[x15,#128]
    stp x10,x11,[x15,#144]
    stp x12,x13,[x15,#160]
    stp x16,x17,[x15,#176]
    stp x18,x30,[x15,#192]
    stp \a,\b,[x15,#8]
    mov x16,#\op
    str x16,[x15]
    .if \op == 4
      stp x1,x26,[x15,#24] // SchedulesScreenBloc for cloud ID collision check
    .elseif (\op == 6) || (\op == 15) || (\op == 17)
      ldr x16,[x29,#24]
      ptr x16,w16,x16,31
      ldur w17,[x16,#7]
      cmp w17,#3
      b.ne 2f
      ldur w17,[x16,#23]
      lsr w17,w17,#1
      b 3f
2:    mov x17,xzr
3:    stp x17,x26,[x15,#24]
    .else
      stp xzr,x26,[x15,#24]
    .endif
    stp x22,x27,[x15,#40]
    adrp x16,existing_callback
    add x16,x16,:lo12:existing_callback
    ldar x16,[x16]
    .if \fallback == 0
      mov x14,\b
    .else
      mov x14,#\fallback
    .endif
    cbz x16,1f
    mov x9,sp
    and x10,x15,#-16
    mov sp,x10
    stp x9,x15,[sp,#-16]!
    mov x0,x15
    mov w1,wzr
    mov w2,#100
    blr x16
    mov x14,x0
    ldp x9,x15,[sp],#16
    mov sp,x9
1:
    ldp x0,x1,[x15,#64]
    ldp x2,x3,[x15,#80]
    ldp x4,x5,[x15,#96]
    ldp x6,x7,[x15,#112]
    ldp x8,x9,[x15,#128]
    ldp x10,x11,[x15,#144]
    ldp x12,x13,[x15,#160]
    ldp x16,x17,[x15,#176]
    ldp x18,x30,[x15,#192]
    add x15,x15,#224
.endm
.macro ptr dst,wdst,src,offset
    ldur \wdst,[\src,#\offset]
    add \dst,\dst,x28,lsl #32
.endm
.macro local_or_branch id,other
    cmp w22,\id
    b.eq \other
    uxtw x12,\id
    add x12,x12,x28,lsl #32
    ldur w13,[x12,#-1]
    ubfx w13,w13,#12,#20
    cmp w13,#94
    b.ne \other
    ldur w13,[x12,#7]
    cmp w13,#54
    b.ne \other
    ldur w13,[x12,#15]
    and w13,w13,#0xffffff
    mov w12,#0x726d
    movk w12,#0x5f,lsl #16
    cmp w13,w12
    b.ne \other
.endm
.global eligibility
eligibility:
    mov w2,#12
    bl schedule_setting
    tbz w0,#4,.Ljump_eligible
    ldur x0,[x29,#-8]
    from_widget x0
    adrp x30,after_eligibility
    add x30,x30,:lo12:after_eligibility
    b original_ac_eligibility

.global list_empty
list_empty:
    ptr x1,w1,x0,35
    route_call 12,x0,x1,0
    mov x1,x14
    b after_empty
.global list_rows
list_rows:
    ldur x3,[x29,#-8]
    ptr x3,w3,x3,31
    ptr x3,w3,x3,31
    route_call 1,x3,x0,0
    mov x1,x14
    b after_rows
.global lookup_rows
lookup_rows:
    ptr x5,w5,x0,35
    route_call 11,x0,x5,0
    mov x5,x14
    b after_lookup
.global navigation_rows
navigation_rows:
    ptr x4,w4,x1,35
    route_call 1,x1,x4,0
    mov x4,x14
    b after_navigation
.global editor_loaded
editor_loaded:
    ldur x0,[x29,#-16]
    ldur w11,[x0,#39]
    local_or_branch w11,.Ljump_after_editor_loaded
    add x11,x22,#48
    stur w11,[x0,#7]
    stur w11,[x0,#15]
    stur w22,[x0,#11]
    b after_editor_loaded
.global row_icon
row_icon:
    ldur x0,[x29,#-24]
    ptr x2,w2,x0,19
    ldur w11,[x2,#7]
    local_or_branch w11,.Lcheck_saved
    b after_row_icon
.Lcheck_saved:
    route_call 7,x2,x22
    cbz x14,.Ljump_after_row_icon
    ldur x3,[x29,#-16]
    add x4,x22,#32
    stur w4,[x3,#15]
    cmp x14,#1
    add x5,x22,#48
    csel x4,x4,x5,eq
    stur w4,[x3,#11]
    b after_row_icon

/* Original call sites retain their normal stack maps. Tail calls below
 * return to the stock caller, never into an unregistered Dart frame. */
/* Only a direct call from the original positive dialog callback can
 * supply consent. The marker lives in that dialog's own Dart Context. */
.macro consent consume
    mov x6,xzr
    ldr x7,[x29,#8]
    adrp x8,positive_return
    add x8,x8,:lo12:positive_return
    cmp x7,x8
    b.ne 9f
    ldr x7,[x29]
    ldur x7,[x7,#-8]
    ldur w8,[x7,#7]
    cmp w8,#3
    b.ne 9f
    ldur w6,[x7,#23]
    // Bit 29 marks the Back dialog only. It is outside the packed
    // time/day/power/action range and is never part of the approval.
    bic w6,w6,#0x20000000
    .if \consume
      stur wzr,[x7,#23]
    .endif
9:
.endm
confirm_gate:
    ldur x0,[x29,#-8]
    from_widget x0
    route_call 19,x1,x22
    cbz x14,.Lcontinue_save
    cmp x14,#4
    b.ne .Lskip_save
    consent 0
    cbnz x6,.Lcontinue_save
    // No loading indicator or remote write until the positive callback.
    // Tail call the original dialog function, passing a Smi instead of a
    // BuildContext. dialog_context restores the mounted widget's context.
    mov x1,x0
    mov x2,xzr
    mov x15,x29
    ldp x29,x30,[x15],#16
    b stock_dialog

.global dialog_context
dialog_context:
    stur wzr,[x2,#23]
    cbz x1,1f
    stur w1,[x2,#19]
    b original_back_check
1:  ldur w1,[x0,#15]
    cmp w1,w22
    b.eq 2f
    stur w1,[x2,#19]
    mov w6,#2
    stur w6,[x2,#23]
    b build_dialog
2:  b end_dialog

.global dialog_labels
dialog_labels:
    ldur x7,[x29,#-24]
    ptr x6,w6,x7,15
    ptr x6,w6,x6,19
    route_call 20,x6,x22
    cbz x14,1f
    tbz x14,#0,2f
    // dialog_context sets 2 for a direct Save and 0 for Back. Keep
    // Back's localized Discard label and original navigation callback.
    ldur w8,[x7,#23]
    ldur w6,[x14,#15]
    cbnz w8,4f
    orr w6,w6,#0x20000000
4:  stur w6,[x7,#23]
    ptr x6,w6,x14,19
    stur x6,[x29,#-16]
    ptr x6,w6,x14,23
    stur x6,[x29,#-32]
    cbz w8,3f
    ptr x6,w6,x14,27
    stur x6,[x29,#-40]
    b 3f
1:  ldur w6,[x7,#23]
    cbnz w6,2f
3:  ldr x16,[x27,#120]
    b original_dialog_args
2:  b end_dialog

.global dialog_cancel
dialog_cancel:
    ldur x0,[x29,#-8]
    ldur w6,[x0,#23]
    cbz w6,1f
    stur wzr,[x0,#23]
    tbnz w6,#29,1f
    // Stock Navigator.pop already dismissed the dialog. Keep editing.
    b cancel_done
1:  b original_discard

.global commit_schedule
commit_schedule:
    consent 1
    route_call 2,x1,x6
    cbz x14,.Ljump_original_save
    cmp x14,#3
    b.eq .Ljump_original_delete
    cmp x14,#4
    b.eq .Ljump_original_save
    b finish_local
.global delete_schedule
delete_schedule:
    route_call 3,x1,x22
    cbz x14,.Ljump_original_delete
finish_local:
    ptr x1,w1,x2,31
    cmp x14,#1
    b.ne .Lfailed
    ldr x4,[x27,#296]
    b original_finish
.Lfailed:
    add x16,x22,#48
    str x16,[x15]
    ldr x4,[x27,#96]
    b original_finish
.global convert_create
convert_create:
    ldur w3,[x2,#39]
    local_or_branch w3,.Ljump_after_convert
    // x0 = editor bloc, x1 = new ScheduleRequest. Stock initializes
    // isEnabled to true (0xccafd0), serialized from +35 (0xb36698).
    // Default to disabled if the phone row is missing or JNI fails.
    route_call 10,x0,x22
    cmp x14,#1
    add x12,x22,#32
    add x13,x22,#48
    csel x12,x12,x13,eq
    stur w12,[x1,#35]
    // No local identifier may be sent to Sensibo. Create a fresh AC schedule.
    stur w22,[x1,#11]
    mov x3,x22
    b after_convert
.global deleted_cloud
deleted_cloud:
    ptr x1,w1,x2,15
    ldr x0,[x29,#16]
    bl response_success
    cbz w0,.Lunconfirmed_delete
    ldur x2,[x29,#-16]
    ptr x1,w1,x2,15
    route_call 5,x1,x22
    b .Ldeleted
.Lunconfirmed_delete:
    ldur x2,[x29,#-16]
    ptr x1,w1,x2,15
    route_call 9,x1,x22
.Ldeleted:
    ldur x2,[x29,#-16]
    ldur w0,[x2,#15]
    b after_deleted
.global toggle_row
toggle_row:
    local_or_branch w2,.Lcheck_cloud_toggle
    ldur x0,[x29,#-8]
    ptr x6,w6,x0,19
    route_call 4,x6,x3
    cbz x14,.Ljump_original_toggle
    mov x2,x6
    cmp x14,#1
    b.ne .Lrepaint
    stur w3,[x2,#43]
.Lrepaint:
    ptr x1,w1,x0,15
    ldr x4,[x27,#352]
    b end_loading
// A plain AC schedule uses Sensibo's own account. Guard only schedules
// with an attached local Climate React action, before their enable request.
.Lcheck_cloud_toggle:
    tbnz w3,#4,.Ljump_original_toggle
    ldur x0,[x29,#-8]
    ptr x6,w6,x0,19
    route_call 26,x6,x3
    cbnz x14,.Lrepaint
    b .Ljump_original_toggle
.global toggled_cloud
toggled_cloud:
    stur w3,[x1,#43]
    route_call 8,x1,x3
    b after_toggled
.global redraw_list
redraw_list:
    ldr x16,[x29,#8]
    adrp x17,return_from_editor
    add x17,x17,:lo12:return_from_editor
    cmp x16,x17
    b.eq .Ljump_refresh_list
    tbz w0,#4,.Ljump_skip_refresh
    b refresh_list
.global save_complete
save_complete:
    ldr x0, [x29, #0x10]
    bl response_success
    cmp w0, #0
    mov w2, #20
    mov w12, #26
    csel w2, w12, w2, eq
    ldr x1, [x29, #0x18]
    ldur w1, [x1, #0x1f]
    add x1, x1, x28, lsl #32
    ldur w1, [x1, #0xf]
    add x1, x1, x28, lsl #32
    cmp w2,#20
    b.ne .Lsave_error
    ldr x3,[x29,#16]
    route_call 6,x1,x3
    b .Lresume_save
.Lsave_error:
    route_call 17,x1,x22
.Lresume_save:
    ldr x1, [x29, #0x18]
    ldur w1, [x1, #0x1f]
    add x1, x1, x28, lsl #32
    ldur w0, [x1, #0xf]
    b after_save_complete


.Ljump_eligible: b eligible

.Ljump_after_editor_loaded: b after_editor_loaded

.Ljump_after_row_icon: b after_row_icon

.Ljump_original_save: b original_save

.Ljump_original_delete: b original_delete

.Ljump_after_convert: b after_convert

.Ljump_original_toggle: b original_toggle

.Ljump_refresh_list: b refresh_list

.Ljump_skip_refresh: b skip_refresh

/* _selectCROn retains its resolved menu value in FP-16. Use that same
 * enum for the visible localized label and semantics, never the untouched
 * server-side Climate React field. No additional JNI round trip. */
.global select_label
select_label:
    ldur x1,[x29,#-16]
    add x16,x27,#0x38,lsl #12
    ldr x17,[x16,#3488]
    cmp w1,w17
    b.eq .Lon_label
    ldr x17,[x16,#3496]
    cmp w1,w17
    b.eq .Loff_label
    mov x1,x22
    b after_select_label
.Lon_label:
    add x1,x22,#32
    b after_select_label
.Loff_label:
    add x1,x22,#48
    b after_select_label

/* Phone-only rows and combined rows can have a phone-owned Climate React icon.
 * Keep the stock checks for every other row. Both sites receive the same
 * screen-only ScheduleUi and verify ownership against the phone's database.
 * The stock switch supplies its label, state and accessibility callback. */
.global phone_switch
phone_switch:
    tbnz w2,#4,.Lshow_switch
    route_call 13,x1,x22
    cmp x14,#1
    b.ne .Lcloud_visual
.Lshow_switch:
    b native_switch
.Lcloud_visual:
    b stock_row_check

.global phone_switch_semantics
phone_switch_semantics:
    tbnz w1,#4,.Lno_cr
    route_call 13,x0,x22
    cmp x14,#1
    b.ne .Lcloud_semantics
    b spoken_actions_done
.Lcloud_semantics:
    b stock_spoken_check
.Lno_cr:
    b spoken_no_cr


/* Compare the meaningful local draft instead of the transient AC picker
 * state, which Flutter normalizes even when AC is unchecked. */
.global back_compare
back_compare:
    ldur x1,[x29,#-8]
    ptr x1,w1,x1,19
    route_call 14,x1,x22
    cmp x14,#1
    b.eq .Lclean
    cmp x14,#3
    b.eq .Ldirty
    tbz w0,#4,.Lclean
.Ldirty:
    b check_save_allowed
.Lclean:
    b back_unchanged

/* The stock success callback performs a fresh device GET. Use the returned
 * list only if a confirmed create did not supply a schedule ID. */
.global after_refresh
after_refresh:
    ptr x6,w6,x2,15
    route_call 15,x6,x0
    ldur w3,[x0,#35]
    b resume_refresh

/* Both original contexts use two variables. The third variable is a
 * compressed Smi in the same 32-byte allocation (allocator 0xed40b8).
 * Never retain a Dart pointer in native code or look up a token by pod. */
.global begin_save
begin_save:
    stur w0,[x2,#19]
    route_call 16,x1,x22,2
    lsl w14,w14,#1
    stur w14,[x2,#23]
    b after_begin_save
.global copy_save_token
copy_save_token:
    stur w1,[x3,#19]
    stur wzr,[x3,#23]
    ldr x6,[x29,#8]
    adrp x7,refresh_caller
    add x7,x7,:lo12:refresh_caller
    cmp x6,x7
    b.ne 1f
    ldr x6,[x29]
    ldr x6,[x6,#24]
    ptr x6,w6,x6,31
    ldur w7,[x6,#7]
    cmp w7,#3
    b.ne 1f
    ldur w7,[x6,#23]
    stur w7,[x3,#23]
1:  b after_copy_token
.global save_request_failed
save_request_failed:
    ldur w6,[x1,#7]
    cmp w6,#3
    b.ne 1f
    ptr x6,w6,x1,15
    route_call 17,x6,x22
1:  ldur w0,[x1,#19]
    b after_save_failure

// textWithSuperscript builds [styled title, superscript WidgetSpan].
// Omit the second span only on _syncWidget -> plusText -> this helper.
// Do this before RichText extracts placeholder children and semantics.
.global sync_title_length
sync_title_length:
    ldr x16,[x29,#8]
    adrp x17,plus_text_return
    add x17,x17,:lo12:plus_text_return
    cmp x16,x17
    b.ne 1f
    ldr x16,[x29]
    ldr x16,[x16,#8]
    adrp x17,sync_title_return
    add x17,x17,:lo12:sync_title_return
    cmp x16,x17
    b.ne 1f
    stur w22,[x0,#19]         // Clear unused element of fresh backing array.
    mov x0,#2                 // Dart Smi(1)
    b store_span_length
1:  mov x0,#4                 // Stock Dart Smi(2) for every other caller.
    b store_span_length
