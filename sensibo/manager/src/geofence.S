/* The existing Geofence section has its own Context for each direction.
 * The extra slot holds the result for that device only. An account with
 * native support still takes the native read, write and save paths. */
.global geo_mode
geo_mode:
    ldur x8,[x29,#-24]
    stur w0,[x8,#23]
    b geo_no_warning
.global geo_read
geo_read:
    mov x3,x4
    ldur w8,[x4,#23]
    tbz w8,#4,.Lgeo_read_exit
    ptr x8,w8,x4,15
    ptr x8,w8,x8,19
    ptr x8,w8,x8,35
    ptr x9,w9,x4,19
    route_call 30,x8,x9
    cmp x14,#1
    add x6,x22,#48
    add x8,x22,#32
    csel x6,x8,x6,eq
.Lgeo_read_exit:  b geo_read_done

/* The setState closure will invalidate the stock widget. Local changes do
 * not mutate the server model, so a later AC save cannot upload them. */
.global geo_change
geo_change:
    stur w1,[x2,#15]
    ldur w8,[x0,#23]
    tbz w8,#4,.Lgeo_change_exit
    ptr x8,w8,x0,15
    ptr x8,w8,x8,19
    ptr x8,w8,x8,35
    ptr x9,w9,x0,19
    tbnz w1,#4,.Lgeo_change_clear
    route_call 31,x8,x9
    b .Lgeo_change_exit
.Lgeo_change_clear:  route_call 32,x8,x9
.Lgeo_change_exit:  b geo_change_done
.global geo_mutate
geo_mutate:
    ldr x8,[x29,#16]
    ptr x8,w8,x8,31
    ptr x8,w8,x8,11
    ldur w8,[x8,#23]
    tbnz w8,#4,1f
    b geo_stock_mutate
1:  ret
.global geo_save
geo_save:
    ldur x0,[x29,#-8]
    ldur w8,[x0,#23]
    tbnz w8,#4,1f
    b geo_stock_save
1:  b geo_saved

/* After the original preference, transition and deduplication checks,
 * preserve GeofenceEvent in a tagged slot while waiting for location
 * submission. Only the opaque fence identifier and direction cross JNI. */
.global geo_result
geo_result:
    cbz x0,.Lgeo_result_exit
    cmp w0,w22
    b.eq .Lgeo_result_exit
    tbz w0,#0,.Lgeo_result_exit
    ldur w8,[x0,#-1]
    lsr w8,w8,#12
    cmp w8,#834                 // ApiResponse for this snapshot
    b.ne .Lgeo_result_exit
    mov x1,x0
    bl geo_success
    tbnz w0,#4,.Lgeo_result_exit
    ldur x8,[x29,#-16]
    ptr x9,w9,x8,11
    ptr x8,w8,x8,7
    route_call 33,x8,x9
.Lgeo_result_exit:  ldur x1,[x29,#-32]
    b geo_result_done
