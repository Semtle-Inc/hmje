declare void @llvm.lifetime.start.p0(i64, ptr)
declare void @llvm.lifetime.end.p0(i64, ptr)
declare token @llvm.coro.id(i32, i8*, i8*, i8*)
declare i64 @llvm.coro.size.i64()
declare i8* @llvm.coro.begin(token, i8*)
declare token @llvm.coro.save(i8*)
declare i8 @llvm.coro.suspend(token, i1)
declare i1 @llvm.coro.done(i8*)
declare void @llvm.coro.resume(i8*)
declare i8* @llvm.coro.promise(i8*, i32, i1)
declare i8* @llvm.coro.free(token, i8*)
declare void @llvm.coro.destroy(i8*)
declare i1 @llvm.coro.end(i8*, i1, token)
declare void @llvm.trap()
declare { i8, i1 } @llvm.uadd.with.overflow.i8(i8, i8)
declare { i8, i1 } @llvm.usub.with.overflow.i8(i8, i8)
declare { i8, i1 } @llvm.umul.with.overflow.i8(i8, i8)
declare { i16, i1 } @llvm.uadd.with.overflow.i16(i16, i16)
declare { i16, i1 } @llvm.usub.with.overflow.i16(i16, i16)
declare { i16, i1 } @llvm.umul.with.overflow.i16(i16, i16)
declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32)
declare { i32, i1 } @llvm.usub.with.overflow.i32(i32, i32)
declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32)
declare { i64, i1 } @llvm.uadd.with.overflow.i64(i64, i64)
declare { i64, i1 } @llvm.usub.with.overflow.i64(i64, i64)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64)
declare { i8, i1 } @llvm.sadd.with.overflow.i8(i8, i8)
declare { i8, i1 } @llvm.ssub.with.overflow.i8(i8, i8)
declare { i8, i1 } @llvm.smul.with.overflow.i8(i8, i8)
declare { i16, i1 } @llvm.sadd.with.overflow.i16(i16, i16)
declare { i16, i1 } @llvm.ssub.with.overflow.i16(i16, i16)
declare { i16, i1 } @llvm.smul.with.overflow.i16(i16, i16)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32)
declare { i32, i1 } @llvm.ssub.with.overflow.i32(i32, i32)
declare { i32, i1 } @llvm.smul.with.overflow.i32(i32, i32)
declare { i64, i1 } @llvm.sadd.with.overflow.i64(i64, i64)
declare { i64, i1 } @llvm.ssub.with.overflow.i64(i64, i64)
declare { i64, i1 } @llvm.smul.with.overflow.i64(i64, i64)
declare i64 @hmje_async_event_create()
declare i32 @hmje_async_event_is_ready(i64)
declare i32 @hmje_async_event_take_u64(i64, i64*, i32*)
declare i32 @hmje_async_event_abandon(i64)
declare void @hmje_async_handle_set_blocked(i8*, i32)
declare i32 @hmje_async_handle_is_blocked(i8*)
declare void @hmje_async_handle_request_cancel(i8*)
declare i32 @hmje_async_handle_is_cancelled(i8*)
declare void @hmje_async_cancellation_shield_enter(i8*)
declare void @hmje_async_cancellation_shield_exit(i8*)
declare void @hmje_async_handle_set_failure(i8*, i64)
declare i64 @hmje_async_handle_failure(i8*)
declare i64 @hmje_async_handle_take_failure(i8*)
declare i64 @hmje_async_deadline_begin(i64, i8*)
declare void @hmje_async_deadline_end(i64)
declare void @hmje_async_deadline_cancel_for_handle(i8*)
declare void @hmje_async_handle_forget(i8*)
declare i32 @hmje_async_handle_poll_once(i64)
declare i8* @hmje_async_group_create()
declare void @hmje_async_group_add(i8*, i8*)
declare i32 @hmje_async_group_poll(i8*, i8*)
declare void @hmje_async_group_finish(i8*, i8*)
declare void @hmje_async_unstructured_add(i8*, i64, i64)
declare i32 @hmje_async_unstructured_poll()
declare void @hmje_async_wait_for_wake()
declare float @llvm.vector.reduce.fadd.v16f32(float, <16 x float>)
declare float @llvm.vector.reduce.fadd.v8f32(float, <8 x float>)
declare float @llvm.vector.reduce.fmax.v16f32(<16 x float>)
declare float @llvm.vector.reduce.fmax.v32f32(<32 x float>)
declare <32 x float> @llvm.fabs.v32f32(<32 x float>)
declare <32 x float> @llvm.round.v32f32(<32 x float>)
declare i32 @llvm.vector.reduce.add.v16i32(<16 x i32>)
%hmje_t_bff44b211d784932 = type { i1, i64 }
%hmje_t_56c1de4c173335aa = type { i1, i1, i64, i64, i64, i64, i64, i64, i64 }
%hmje_t_93909b145c366408 = type { i64 }
%hmje_t_f4b83c4fd7660713 = type { i1, { i64, i64, i64, i64 } }
%hmje_t_17e8eb08bf917919 = type { i1, float }
%hmje_t_92a6e60da7f4fd8c = type { i1, i64, i64, i64 }
%hmje_t_2f58ea1eb44bd7e0 = type { { i64, i64, i64, i64 }, i1, i1, i64 }
%hmje_t_72893a86f2d2143e = type { i1, i64, i64, i64, i64, i64 }
%hmje_t_3acaa65e1e74831d = type { i1, %hmje_t_8c35075a4802b03f }
%hmje_t_de8c1eada039b165 = type { i1, i1 }
%hmje_t_e9a2c1383462845a = type { i32, i32, i32, i32, i32, i32, i64, i64, i64 }
%hmje_t_a52cb306d7c148ef = type { i1, i16 }
%hmje_t_f07e85aa42e2f6ec = type { i1, %hmje_t_93909b145c366408 }
%hmje_t_252a3ecd0e4e506e = type { i1, { i64, i64, i64 } }
%hmje_t_d4e192f78c94ccc5 = type { i1, i32 }
%hmje_t_989c2f4037052f54 = type { i64, i64, i64, i64, i64 }
%hmje_t_a2c3ffad7e9bc7d2 = type { i1, i8 }
%hmje_t_8c35075a4802b03f = type { i64, i64, i64, i64, i64, i64 }
%hmje_t_e476b05c61172463 = type { i64, i64 }
%hmje_t_9b2706cbcc91aaae = type { i1, double }
%hmje_t_12e2bcb6e383fffc = type { i64, i1, i1 }
%hmje_t_179b7e3f7ba512a0 = type { i64, { i64, i64, i64, i64 } }
%hmje_t_4813d674a0c2a015 = type { %hmje_t_e476b05c61172463, i64, i64 }
%hmje_t_46ead1c2b2ab0725 = type { i1, i64, i64 }
%hmje_t_95aed36456c364b = type { i64, i64, i64, i1, i64 }
%hmje_t_7951fa69e3169bad = type { i8, i8, [14 x i8] }
declare i64 @hmje_arch_syscall0(i64)
declare i64 @hmje_arch_syscall1(i64, i64)
declare i64 @hmje_arch_syscall6(i64, i64, i64, i64, i64, i64, i64)
declare i64 @memmove(i64, i64, i64)
declare void @hmje_async_timer_wait(i64, i64)
declare i64 @hmje_plat_app_url_supported()
declare i64 @hmje_plat_notification_supported()
declare i64 @hmje_plat_clipboard_supported()
declare i64 @hmje_host_process_run(i64, i64)
declare i64 @hmje_host_process_start(i64, i64)
declare i64 @hmje_host_process_wait(i64)
declare i64 @hmje_host_process_pipe_start(i64, i64, i64)
declare i64 @hmje_host_process_pipe_start_config(i64, i64, i64, i64, i64, i64, i64)
declare i64 @hmje_host_process_pipe_read(i64, i64, i64)
declare i64 @hmje_host_process_pipe_write(i64, i64, i64)
declare i64 @hmje_host_process_pipe_close(i64)
declare i64 @hmje_host_process_terminate(i64)
declare i64 @hmje_host_process_status(i64, i64)
declare i64 @hmje_host_process_group_signal(i64, i64)
declare i64 @hmje_host_process_signal(i64, i64)
declare i64 @hmje_host_process_pty_start_config(i64, i64, i64, i64, i64, i64, i64, i64, i64)
declare i64 @hmje_host_process_pty_resize(i64, i64, i64, i64)
declare void @hmje_host_process_wait_io_async(i64, i64, i64)
declare i32 @close(i32)
declare i64 @pread(i32, i64, i64, i64)
declare i64 @pwrite(i32, i64, i64, i64)
declare i32 @fsync(i32)
declare i32 @fcntl(i32, i32)
declare i32 @flock(i32, i32)
declare i32 @unlink(i64)
declare i32 @rename(i64, i64)
declare i32 @fstat(i32, i64)
declare i64 @lseek(i32, i64, i32)
declare i32 @dup(i32)
declare i64 @fdopendir(i32)
declare i32 @dirfd(i64)
declare i64 @readdir(i64)
declare i32 @closedir(i64)
declare i32 @mkdir(i64, i32)
declare i64 @getcwd(i64, i64)
declare i32 @chdir(i64)
declare i64 @realpath(i64, i64)
declare i32 @lstat(i64, i64)
declare i64 @strlen(i64)
declare i64 @memmem(i64, i64, i64, i64)
declare i32 @clock_gettime(i32, i64)
declare i64 @localtime_r(i64, i64)
declare i64 @getenv(i64)
declare i32 @getaddrinfo(i64, i64, i64, i64)
declare void @freeaddrinfo(i64)
declare i32 @socket(i32, i32, i32)
declare i32 @connect(i32, i64, i32)
declare i32 @hmje_plat_socket_fcntl(i32, i32, i32)
declare i32 @poll(i64, i64, i32)
declare i32 @getsockopt(i32, i32, i32, i64, i64)
declare i32 @setsockopt(i32, i32, i32, i64, i32)
declare i64 @hmje_async_plat_global_lock(i64)
declare i64 @hmje_async_plat_global_once(i64)
declare i64 @hmje_async_plat_global_condition()
declare i64 @hmje_async_plat_tls_get(i64)
declare void @hmje_async_plat_tls_set(i64, i64)
declare i64 @hmje_async_plat_malloc(i64)
declare void @hmje_async_plat_channel_lock(i64)
declare void @hmje_async_plat_channel_unlock(i64)
declare void @free(i64)
declare void @hmje_async_plat_mutex_lock(i64)
declare void @hmje_async_plat_mutex_unlock(i64)
declare void @hmje_async_plat_trap()
declare void @abort()
declare i64 @memcpy(i64, i64, i64)
declare void @hmje_async_plat_cond_signal(i64)
declare i64 @realloc(i64, i64)
declare i64 @hmje_async_plat_db_milliseconds()
declare void @hmje_async_plat_warn(i64, i64)
declare i64 @hmje_async_plat_monotonic_after(i64)
declare i32 @hmje_async_plat_condition_wait_until(i64, i64, i64)
declare i32 @hmje_async_plat_cond_wait(i64, i64)
declare i64 @hmje_async_plat_callback(i64, i64, i64, i64, i64)
declare i64 @hmje_async_plat_calloc(i64, i64)
declare i32 @hmje_async_plat_mutex_init(i64, i64)
declare i32 @hmje_async_plat_condition_init(i64)
declare i32 @hmje_async_plat_mutex_destroy(i64)
declare i32 @hmje_async_plat_create(i64, i64, i64, i64)
declare i32 @hmje_async_plat_cond_destroy(i64)
declare i32 @hmje_async_plat_cond_init(i64, i64)
declare i32 @hmje_async_plat_equal(i64, i64)
declare i64 @hmje_async_plat_self()
declare i32 @hmje_async_plat_join(i64, i64)
declare i32 @hmje_async_plat_attr_init(i64)
declare i32 @hmje_async_plat_attr_setdetachstate(i64, i32)
declare i32 @hmje_async_plat_attr_destroy(i64)
declare i32 @hmje_async_plat_error(i32)
declare i64 @hmje_async_plat_monotonic_milliseconds()
declare i32 @hmje_async_plat_detach(i64)
declare void @hmje_async_plat_once(i64, i64)
declare void @hmje_async_host_wake()
declare void @hmje_async_plat_cleanup(i64, i64)
declare i32 @hmje_async_plat_poll(i64)
declare void @hmje_async_plat_entry(i64, i64)
declare i32 @hmje_async_plat_atexit(i64)
declare void @hmje_async_plat_sleep_ms(i64)
declare void @hmje_async_plat_cond_broadcast(i64)
declare i32 @hmje_async_host_wait_ms(i64)
declare i64 @memchr(i64, i32, i64)
declare i32 @memcmp(i64, i64, i64)
declare i64 @hmje_plat_resolver_start(i64, i64, i64)
declare i64 @hmje_plat_resolver_poll(i64, i64)
declare void @hmje_plat_resolver_drop(i64)
declare void @hmje_plat_resolver_pause()
declare void @hmje_socket_wait_ready_async(i64, i64, i64, i64)
declare i64 @malloc(i64)
declare i64 @memset(i64, i32, i64)
declare i64 @fread(i64, i64, i64, i64)
declare i64 @fwrite(i64, i64, i64, i64)
declare i32 @ferror(i64)
declare i64 @__error()
declare i64 @hmje_plat_gesture_supported()
declare i64 @_NSGetArgc()
declare i64 @_NSGetArgv()
declare void @arc4random_buf(i64, i64)
declare i64 @hmje_resource_open(i64, i64)
declare i32 @open(i8*, i32, ...)
declare i32 @openat(i32, i8*, i32, ...)
@__hmje_numeric_message = private constant [109 x i8] c"\48\4D\4A\45\2D\45\30\35\30\31\3A\20\EB\9F\B0\ED\83\80\EC\9E\84\20\EC\98\A4\EB\A5\98\3A\20\EC\88\AB\EC\9E\90\20\EC\97\B0\EC\82\B0\C2\B7\EB\B3\80\ED\99\98\20\EB\98\90\EB\8A\94\20\EC\9D\B8\EB\8D\B1\EC\8A\A4\EA\B0\80\20\ED\97\88\EC\9A\A9\20\EB\B2\94\EC\9C\84\EB\A5\BC\20\EB\B2\97\EC\96\B4\EB\82\AC\EC\8A\B5\EB\8B\88\EB\8B\A4\2E\0A"
@__hmje_numeric_message_located = private unnamed_addr constant [279 x i8] c"\48\4D\4A\45\2D\45\30\35\30\31\3A\20\EB\9F\B0\ED\83\80\EC\9E\84\20\EC\98\A4\EB\A5\98\3A\20\EC\88\AB\EC\9E\90\20\EC\97\B0\EC\82\B0\C2\B7\EB\B3\80\ED\99\98\20\EB\98\90\EB\8A\94\20\EC\9D\B8\EB\8D\B1\EC\8A\A4\EA\B0\80\20\ED\97\88\EC\9A\A9\20\EB\B2\94\EC\9C\84\EB\A5\BC\20\EB\B2\97\EC\96\B4\EB\82\AC\EC\8A\B5\EB\8B\88\EB\8B\A4\2E\20\EA\B0\92\EC\9D\98\20\EB\B2\94\EC\9C\84\EC\99\80\20\EB\B0\B0\EC\97\B4\20\EA\B8\B8\EC\9D\B4\EB\A5\BC\20\ED\99\95\EC\9D\B8\ED\95\98\EC\84\B8\EC\9A\94\2E\20\EB\9D\BC\EC\9D\B4\EB\B8\8C\EB\9F\AC\EB\A6\AC\20\EC\95\88\EC\97\90\EC\84\9C\20\EB\82\9C\20\EC\98\A4\EB\A5\98\EC\9D\BC\20\EC\88\98\20\EC\9E\88\EC\8A\B5\EB\8B\88\EB\8B\A4\2E\20\EC\A0\95\ED\99\95\ED\95\9C\20\EC\9C\84\EC\B9\98\EB\8A\94\20\EA\B0\9C\EB\B0\9C\20\EB\B9\8C\EB\93\9C\28\2D\67\29\EC\97\90\EC\84\9C\20\ED\99\95\EC\9D\B8\ED\95\98\EC\84\B8\EC\9A\94\2E\0A"
define internal void @__hmje_runtime_error_at(i64 %file, i64 %line, i64 %address, i64 %length) cold noreturn {
entry:
  %digits = alloca [24 x i8]
  %base = getelementptr [24 x i8], [24 x i8]* %digits, i64 0, i64 0
  %has = icmp ne i64 %file, 0
  br i1 %has, label %located, label %plain
located:
  %fileptr = inttoptr i64 %file to i8*
  br label %measure
measure:
  %index = phi i64 [ 0, %located ], [ %next, %measure ]
  %charptr = getelementptr i8, i8* %fileptr, i64 %index
  %char = load volatile i8, i8* %charptr
  %next = add i64 %index, 1
  %more = icmp ne i8 %char, 0
  br i1 %more, label %measure, label %measured
measured:
  %wfile = call i64 @hmje_arch_syscall3(i64 1, i64 2, i64 %file, i64 %index)
  %spaceptr = getelementptr i8, i8* %base, i64 23
  store i8 32, i8* %spaceptr
  %colonptr = getelementptr i8, i8* %base, i64 22
  store i8 58, i8* %colonptr
  br label %digit
digit:
  %pos = phi i64 [ 22, %measured ], [ %pos1, %digit ]
  %rest = phi i64 [ %line, %measured ], [ %rest1, %digit ]
  %pos1 = sub i64 %pos, 1
  %rem = urem i64 %rest, 10
  %rem8 = trunc i64 %rem to i8
  %ch = add i8 %rem8, 48
  %digitptr = getelementptr i8, i8* %base, i64 %pos1
  store i8 %ch, i8* %digitptr
  %rest1 = udiv i64 %rest, 10
  %again = icmp ne i64 %rest1, 0
  br i1 %again, label %digit, label %digitsdone
digitsdone:
  %start = sub i64 %pos1, 1
  %startptr = getelementptr i8, i8* %base, i64 %start
  store i8 58, i8* %startptr
  %baseint = ptrtoint i8* %base to i64
  %startaddr = add i64 %baseint, %start
  %startlen = sub i64 24, %start
  %wline = call i64 @hmje_arch_syscall3(i64 1, i64 2, i64 %startaddr, i64 %startlen)
  %isnumeric = icmp eq i64 %address, ptrtoint ([109 x i8]* @__hmje_numeric_message to i64)
  %messageaddr = select i1 %isnumeric, i64 ptrtoint ([279 x i8]* @__hmje_numeric_message_located to i64), i64 %address
  %messagelen = select i1 %isnumeric, i64 279, i64 %length
  %wlocated = call i64 @hmje_arch_syscall3(i64 1, i64 2, i64 %messageaddr, i64 %messagelen)
  br label %trap
plain:
  %wplain = call i64 @hmje_arch_syscall3(i64 1, i64 2, i64 %address, i64 %length)
  br label %trap
trap:
  call void @llvm.trap()
  unreachable
}
@__hmje_numeric_site = internal thread_local global [2 x i64] zeroinitializer
define internal void @__hmje_runtime_error(i64 %address, i64 %length) cold noreturn {
  %context_file = load i64, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  %context_line = load i64, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @__hmje_runtime_error_at(i64 %context_file, i64 %context_line, i64 %address, i64 %length)
  unreachable
}
define internal void @__hmje_runtime_guard(i1 %ok, i64 %address, i64 %length) alwaysinline {
  br i1 %ok, label %done, label %trap
trap:
  call void @__hmje_runtime_error(i64 %address, i64 %length)
  unreachable
done:
  ret void
}
define internal void @__hmje_numeric_guard(i1 %ok) alwaysinline {
  call void @__hmje_runtime_guard(i1 %ok, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal i8 @__hmje_checked_sub_u8(i8 %a, i8 %b) alwaysinline {
entry:
  %pair = call { i8, i1 } @llvm.usub.with.overflow.i8(i8 %a, i8 %b)
  %value = extractvalue { i8, i1 } %pair, 0
  %overflow = extractvalue { i8, i1 } %pair, 1
  %ok = xor i1 %overflow, true
  call void @__hmje_numeric_guard(i1 %ok)
  ret i8 %value
}
define internal i32 @__hmje_checked_add_u32(i32 %a, i32 %b) alwaysinline {
entry:
  %pair = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %a, i32 %b)
  %value = extractvalue { i32, i1 } %pair, 0
  %overflow = extractvalue { i32, i1 } %pair, 1
  %ok = xor i1 %overflow, true
  call void @__hmje_numeric_guard(i1 %ok)
  ret i32 %value
}
define internal i32 @__hmje_checked_sub_u32(i32 %a, i32 %b) alwaysinline {
entry:
  %pair = call { i32, i1 } @llvm.usub.with.overflow.i32(i32 %a, i32 %b)
  %value = extractvalue { i32, i1 } %pair, 0
  %overflow = extractvalue { i32, i1 } %pair, 1
  %ok = xor i1 %overflow, true
  call void @__hmje_numeric_guard(i1 %ok)
  ret i32 %value
}
define internal i64 @__hmje_checked_add_u64(i64 %a, i64 %b) alwaysinline {
entry:
  %pair = call { i64, i1 } @llvm.uadd.with.overflow.i64(i64 %a, i64 %b)
  %value = extractvalue { i64, i1 } %pair, 0
  %overflow = extractvalue { i64, i1 } %pair, 1
  %ok = xor i1 %overflow, true
  call void @__hmje_numeric_guard(i1 %ok)
  ret i64 %value
}
define internal i64 @__hmje_checked_sub_u64(i64 %a, i64 %b) alwaysinline {
entry:
  %pair = call { i64, i1 } @llvm.usub.with.overflow.i64(i64 %a, i64 %b)
  %value = extractvalue { i64, i1 } %pair, 0
  %overflow = extractvalue { i64, i1 } %pair, 1
  %ok = xor i1 %overflow, true
  call void @__hmje_numeric_guard(i1 %ok)
  ret i64 %value
}
define internal i64 @__hmje_checked_mul_u64(i64 %a, i64 %b) alwaysinline {
entry:
  %pair = call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %a, i64 %b)
  %value = extractvalue { i64, i1 } %pair, 0
  %overflow = extractvalue { i64, i1 } %pair, 1
  %ok = xor i1 %overflow, true
  call void @__hmje_numeric_guard(i1 %ok)
  ret i64 %value
}
define internal i64 @__hmje_checked_div_u64(i64 %a, i64 %b) alwaysinline {
entry:
  %nonzero = icmp ne i64 %b, 0
  call void @__hmje_numeric_guard(i1 %nonzero)
  %value = udiv i64 %a, %b
  ret i64 %value
}
define internal i64 @__hmje_checked_sub_i64(i64 %a, i64 %b) alwaysinline {
entry:
  %pair = call { i64, i1 } @llvm.ssub.with.overflow.i64(i64 %a, i64 %b)
  %value = extractvalue { i64, i1 } %pair, 0
  %overflow = extractvalue { i64, i1 } %pair, 1
  %ok = xor i1 %overflow, true
  call void @__hmje_numeric_guard(i1 %ok)
  ret i64 %value
}
define internal void @__hmje_range_u64_u8(i64 %x) alwaysinline {
entry:
  %high = icmp ule i64 %x, 255
  call void @__hmje_numeric_guard(i1 %high)
  ret void
}
@hmje_global_____h_m_j_e___m_o_d_u_l_e___7_9_5_0_2_9_9_4_9_2_9_4_4_9_5_7_1_8_9___uba54_ubaa8_ub9ac_uc790_uc5f0_uc218_6_4_ucd5c_ub300 = weak constant i64 -1
@hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___t_o_k_e_n = weak global i64 1
@hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___b_l_o_c_k_i_n_g___w_a_i_t___c_o_u_n_t = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___e_v_e_n_t_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___h_a_n_d_l_e___g_e_n_e_r_a_t_i_o_n = weak global i64 1
@hmje_global_h_m_j_e___a_s_y_n_c___l_i_m_i_t_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___p_e_r_m_i_t_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___l_i_m_i_t___i_d_e_n_t_i_f_i_e_r = weak global i64 1
@hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___p_e_r_m_i_t___i_d_e_n_t_i_f_i_e_r = weak global i64 1
@hmje_global_h_m_j_e___a_s_y_n_c___c_h_a_n_n_e_l___w_a_i_t_e_r_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___d_b___w_o_r_k_e_r_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___d_b___n_e_x_t___i_d_e_n_t_i_f_i_e_r = weak global i64 1
@hmje_global_h_m_j_e___a_s_y_n_c___d_b___t_a_s_k___c_h_i_l_d_r_e_n = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___s_t_a_r_t___s_t_a_t_u_s = weak global i32 0
@hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___d_e_a_d_l_i_n_e___t_o_k_e_n = weak global i64 1
@hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___h_e_a_d = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___t_a_i_l = weak global i64 0
@hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___a_t_e_x_i_t___r_e_g_i_s_t_e_r_e_d = weak global i32 0
@hmje_global_h_m_j_e___a_s_y_n_c___d_e_b_u_g___q_u_a_n_t_u_m___m_s = weak global i64 0
@str.121 = private unnamed_addr constant [32 x i8] c"\48\4D\4A\45\5F\41\53\59\4E\43\5F\44\45\42\55\47\5F\57\41\4B\45\5F\51\55\41\4E\54\55\4D\5F\4D\53"
define weak i64 @hmje_fn_ubb38_uc790_uc5f4_uc8fc_uc18c__t_e_x_t({ i64, i64, i64, i64 } %ubb38_uad6c) noredzone {
entry:
  %t0 = alloca { i64, i64, i64, i64 }
  store { i64, i64, i64, i64 } %ubb38_uad6c, { i64, i64, i64, i64 }* %t0
  %t1 = load { i64, i64, i64, i64 }, { i64, i64, i64, i64 }* %t0
  %t2 = extractvalue { i64, i64, i64, i64 } %t1, 0
  ret i64 %t2
}
define weak i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %p) noredzone {
entry:
  %t0 = alloca i64
  store i64 %p, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = inttoptr i64 %t1 to i64*
  %t3 = load i64, i64* %t2, align 1
  ret i64 %t3
}
define weak void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %p, i64 %v) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %p, i64* %t1
  store i64 %v, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i64, i64* %t0
  %t4 = inttoptr i64 %t2 to i64*
  store i64 %t3, i64* %t4, align 1
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %p) noredzone {
entry:
  %t0 = alloca i64
  store i64 %p, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = inttoptr i64 %t1 to i64*
  %t3 = load i64, i64* %t2, align 1
  ret i64 %t3
}
define weak void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %p, i64 %v) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %p, i64* %t1
  store i64 %v, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i64, i64* %t0
  %t4 = inttoptr i64 %t2 to i64*
  store i64 %t3, i64* %t4, align 1
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %p) noredzone {
entry:
  %t0 = alloca i64
  store i64 %p, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = inttoptr i64 %t1 to i32*
  %t3 = load i32, i32* %t2, align 1
  ret i32 %t3
}
define weak void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %p, i32 %v) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  store i64 %p, i64* %t1
  store i32 %v, i32* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i32, i32* %t0
  %t4 = inttoptr i64 %t2 to i32*
  store i32 %t3, i32* %t4, align 1
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %p) noredzone {
entry:
  %t0 = alloca i64
  store i64 %p, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = inttoptr i64 %t1 to i64*
  %t3 = load i64, i64* %t2, align 1
  ret i64 %t3
}
define weak void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_6_4__a_d_d_r_e_s_s_i_6_4(i64 %p, i64 %v) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %p, i64* %t1
  store i64 %v, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i64, i64* %t0
  %t4 = inttoptr i64 %t2 to i64*
  store i64 %t3, i64* %t4, align 1
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %p) noredzone {
entry:
  %t0 = alloca i64
  store i64 %p, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = inttoptr i64 %t1 to i32*
  %t3 = load i32, i32* %t2, align 1
  ret i32 %t3
}
define weak void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %p, i32 %v) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  store i64 %p, i64* %t1
  store i32 %v, i32* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i32, i32* %t0
  %t4 = inttoptr i64 %t2 to i32*
  store i32 %t3, i32* %t4, align 1
  ret void
}
define weak i8 @hmje_fn_A_s_y_n_c_R_e_a_d_U_8__a_d_d_r_e_s_s(i64 %p) noredzone {
entry:
  %t0 = alloca i64
  store i64 %p, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = inttoptr i64 %t1 to i8*
  %t3 = load i8, i8* %t2, align 1
  ret i8 %t3
}
define weak void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_8__a_d_d_r_e_s_s_u_8(i64 %p, i8 %v) noredzone {
entry:
  %t0 = alloca i8
  %t1 = alloca i64
  store i64 %p, i64* %t1
  store i8 %v, i8* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i8, i8* %t0
  %t4 = inttoptr i64 %t2 to i8*
  store i8 %t3, i8* %t4, align 1
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %v) noredzone {
entry:
  %t0 = alloca i1
  store i1 %v, i1* %t0
  %t1 = load i1, i1* %t0
  br i1 %t1, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i32 1
hmir_normalized_1:
  ret i32 0
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___r_e_a_d_y___l_o_c_k_e_d__u_6_4_u_6_4(i64 %c_h_a_n_n_e_l, i64 %o_p_e_r_a_t_i_o_n) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  store i64 %c_h_a_n_n_e_l, i64* %t11
  store i64 %o_p_e_r_a_t_i_o_n, i64* %t10
  %t12 = load i64, i64* %t11
  store i64 %t12, i64* %t9
  %t13 = load i64, i64* %t9
  %t14 = call i64 @__hmje_checked_mul_u64(i64 8, i64 1)
  %t15 = add i64 %t13, %t14
  %t16 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t15)
  store i64 %t16, i64* %t8
  %t17 = load i64, i64* %t9
  %t18 = call i64 @__hmje_checked_mul_u64(i64 24, i64 1)
  %t19 = add i64 %t17, %t18
  %t20 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t19)
  store i64 %t20, i64* %t7
  %t21 = load i64, i64* %t9
  %t22 = call i64 @__hmje_checked_mul_u64(i64 32, i64 1)
  %t23 = add i64 %t21, %t22
  %t24 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t23)
  store i64 %t24, i64* %t6
  %t25 = load i64, i64* %t9
  %t26 = call i64 @__hmje_checked_mul_u64(i64 48, i64 1)
  %t27 = add i64 %t25, %t26
  %t28 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t27)
  store i64 %t28, i64* %t5
  %t29 = load i64, i64* %t9
  %t30 = call i64 @__hmje_checked_mul_u64(i64 56, i64 1)
  %t31 = add i64 %t29, %t30
  %t32 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t31)
  store i64 %t32, i64* %t4
  %t33 = load i64, i64* %t9
  %t34 = call i64 @__hmje_checked_mul_u64(i64 64, i64 1)
  %t35 = add i64 %t33, %t34
  %t36 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t35)
  store i64 %t36, i64* %t3
  %t37 = load i64, i64* %t10
  %t38 = icmp eq i64 %t37, 1
  br i1 %t38, label %hmir_normalized_0, label %hmir_normalized_7
hmir_normalized_0:
  %t39 = load i64, i64* %t4
  %t40 = icmp eq i64 %t39, 0
  br i1 %t40, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  ret i32 1
hmir_normalized_2:
  %t41 = load i64, i64* %t5
  %t42 = icmp eq i64 %t41, 0
  store i1 %t42, i1* %t2
  br i1 %t42, label %hmir_normalized_4, label %hmir_normalized_3
hmir_normalized_3:
  %t43 = load i64, i64* %t6
  %t44 = load i64, i64* %t8
  %t45 = icmp uge i64 %t43, %t44
  store i1 %t45, i1* %t2
  br label %hmir_normalized_4
hmir_normalized_4:
  %t46 = load i1, i1* %t2
  br i1 %t46, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  ret i32 0
hmir_normalized_6:
  %t47 = load i64, i64* %t9
  %t48 = call i64 @__hmje_checked_mul_u64(i64 152, i64 1)
  %t49 = add i64 %t47, %t48
  %t50 = load i64, i64* %t6
  %t51 = load i64, i64* %t7
  %t52 = call i64 @__hmje_checked_mul_u64(i64 %t50, i64 %t51)
  %t53 = call i64 @__hmje_checked_mul_u64(i64 %t52, i64 1)
  %t54 = add i64 %t49, %t53
  %t55 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t54)
  store i64 %t55, i64* %t1
  %t56 = load i64, i64* %t1
  %t57 = icmp eq i64 %t56, 3
  %t58 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t57)
  ret i32 %t58
hmir_normalized_7:
  %t59 = load i64, i64* %t10
  %t60 = icmp eq i64 %t59, 2
  br i1 %t60, label %hmir_normalized_8, label %hmir_normalized_11
hmir_normalized_8:
  %t61 = load i64, i64* %t3
  %t62 = icmp eq i64 %t61, 0
  store i1 %t62, i1* %t0
  br i1 %t62, label %hmir_normalized_10, label %hmir_normalized_9
hmir_normalized_9:
  %t63 = load i64, i64* %t5
  %t64 = load i64, i64* %t8
  %t65 = icmp ult i64 %t63, %t64
  store i1 %t65, i1* %t0
  br label %hmir_normalized_10
hmir_normalized_10:
  %t66 = load i1, i1* %t0
  %t67 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t66)
  ret i32 %t67
hmir_normalized_11:
  ret i32 1
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___w_a_i_t__u_6_4_u_6_4_u_6_4(i64 %c_h_a_n_n_e_l, i64 %o_p_e_r_a_t_i_o_n, i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  store i64 %c_h_a_n_n_e_l, i64* %t5
  store i64 %o_p_e_r_a_t_i_o_n, i64* %t4
  store i64 %t_o_k_e_n, i64* %t3
  %t6 = load i64, i64* %t5
  %t7 = icmp eq i64 %t6, 0
  store i1 %t7, i1* %t2
  br i1 %t7, label %hmir_normalized_3, label %hmir_normalized_0
hmir_normalized_0:
  %t8 = load i64, i64* %t4
  %t9 = icmp ne i64 %t8, 1
  store i1 %t9, i1* %t1
  br i1 %t9, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t10 = load i64, i64* %t4
  %t11 = icmp ne i64 %t10, 2
  store i1 %t11, i1* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t12 = load i1, i1* %t1
  store i1 %t12, i1* %t2
  br label %hmir_normalized_3
hmir_normalized_3:
  %t13 = load i1, i1* %t2
  br i1 %t13, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t14 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t14, i32 22)
  ret void
hmir_normalized_5:
  %t15 = call i64 @hmje_async_plat_malloc(i64 32)
  store i64 %t15, i64* %t0
  %t16 = load i64, i64* %t0
  %t17 = icmp eq i64 %t16, 0
  br i1 %t17, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t18 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t18, i32 12)
  ret void
hmir_normalized_7:
  %t19 = load i64, i64* %t0
  %t20 = add i64 %t19, 0
  %t21 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t20, i64 %t21)
  %t22 = load i64, i64* %t0
  %t23 = add i64 %t22, 8
  %t24 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t23, i64 %t24)
  %t25 = load i64, i64* %t0
  %t26 = add i64 %t25, 16
  %t27 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t26, i64 %t27)
  %t28 = load i64, i64* %t5
  call void @hmje_async_plat_channel_lock(i64 %t28)
  %t29 = load i64, i64* %t5
  %t30 = load i64, i64* %t4
  %t31 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___r_e_a_d_y___l_o_c_k_e_d__u_6_4_u_6_4(i64 %t29, i64 %t30)
  %t32 = icmp ne i32 %t31, 0
  br i1 %t32, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t33 = load i64, i64* %t5
  call void @hmje_async_plat_channel_unlock(i64 %t33)
  %t34 = load i64, i64* %t0
  call void @free(i64 %t34)
  %t35 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t35, i32 0)
  ret void
hmir_normalized_9:
  %t36 = call i64 @hmje_async_plat_global_lock(i64 1)
  call void @hmje_async_plat_mutex_lock(i64 %t36)
  %t37 = load i64, i64* %t0
  %t38 = add i64 %t37, 24
  %t39 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___c_h_a_n_n_e_l___w_a_i_t_e_r_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t38, i64 %t39)
  %t40 = load i64, i64* %t0
  store i64 %t40, i64* @hmje_global_h_m_j_e___a_s_y_n_c___c_h_a_n_n_e_l___w_a_i_t_e_r_s
  %t41 = call i64 @hmje_async_plat_global_lock(i64 1)
  call void @hmje_async_plat_mutex_unlock(i64 %t41)
  %t42 = load i64, i64* %t5
  call void @hmje_async_plat_channel_unlock(i64 %t42)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___w_a_k_e__u_6_4_u_6_4_i_3_2(i64 %c_h_a_n_n_e_l, i64 %o_p_e_r_a_t_i_o_n, i32 %d_e_s_t_r_o_y) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i32
  %t7 = alloca i64
  %t8 = alloca i64
  store i64 %c_h_a_n_n_e_l, i64* %t8
  store i64 %o_p_e_r_a_t_i_o_n, i64* %t7
  store i32 %d_e_s_t_r_o_y, i32* %t6
  store i64 0, i64* %t5
  %t9 = call i64 @hmje_async_plat_global_lock(i64 1)
  call void @hmje_async_plat_mutex_lock(i64 %t9)
  %t10 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___c_h_a_n_n_e_l___w_a_i_t_e_r_s to i64
  store i64 %t10, i64* %t4
  br label %hmir_normalized_0
hmir_normalized_0:
  %t11 = load i64, i64* %t4
  %t12 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t11)
  %t13 = icmp ne i64 %t12, 0
  br i1 %t13, label %hmir_normalized_1, label %hmir_normalized_8
hmir_normalized_1:
  %t14 = load i64, i64* %t4
  %t15 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t14)
  store i64 %t15, i64* %t3
  %t16 = load i64, i64* %t3
  %t17 = add i64 %t16, 0
  %t18 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t17)
  %t19 = load i64, i64* %t8
  %t20 = icmp eq i64 %t18, %t19
  store i1 %t20, i1* %t2
  br i1 %t20, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t21 = load i32, i32* %t6
  %t22 = icmp ne i32 %t21, 0
  store i1 %t22, i1* %t1
  br i1 %t22, label %hmir_normalized_4, label %hmir_normalized_3
hmir_normalized_3:
  %t23 = load i64, i64* %t3
  %t24 = add i64 %t23, 8
  %t25 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t24)
  %t26 = load i64, i64* %t7
  %t27 = and i64 %t25, %t26
  %t28 = icmp ne i64 %t27, 0
  store i1 %t28, i1* %t1
  br label %hmir_normalized_4
hmir_normalized_4:
  %t29 = load i1, i1* %t1
  store i1 %t29, i1* %t2
  br label %hmir_normalized_5
hmir_normalized_5:
  %t30 = load i1, i1* %t2
  br i1 %t30, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t31 = load i64, i64* %t4
  %t32 = load i64, i64* %t3
  %t33 = add i64 %t32, 24
  %t34 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t33)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t31, i64 %t34)
  %t35 = load i64, i64* %t3
  %t36 = add i64 %t35, 24
  %t37 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t36, i64 %t37)
  %t38 = load i64, i64* %t3
  store i64 %t38, i64* %t5
  br label %hmir_normalized_0
hmir_normalized_7:
  %t39 = load i64, i64* %t3
  %t40 = add i64 %t39, 24
  store i64 %t40, i64* %t4
  br label %hmir_normalized_0
hmir_normalized_8:
  %t41 = call i64 @hmje_async_plat_global_lock(i64 1)
  call void @hmje_async_plat_mutex_unlock(i64 %t41)
  br label %hmir_normalized_9
hmir_normalized_9:
  %t42 = load i64, i64* %t5
  %t43 = icmp ne i64 %t42, 0
  br i1 %t43, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t44 = load i64, i64* %t5
  store i64 %t44, i64* %t0
  %t45 = load i64, i64* %t0
  %t46 = add i64 %t45, 24
  %t47 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t46)
  store i64 %t47, i64* %t5
  %t48 = load i64, i64* %t0
  %t49 = add i64 %t48, 16
  %t50 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t49)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t50, i32 0)
  %t51 = load i64, i64* %t0
  call void @free(i64 %t51)
  br label %hmir_normalized_9
hmir_normalized_11:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___n_o_t_i_f_y__u_6_4_u_6_4(i64 %c_h_a_n_n_e_l, i64 %o_p_e_r_a_t_i_o_n) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %c_h_a_n_n_e_l, i64* %t2
  store i64 %o_p_e_r_a_t_i_o_n, i64* %t1
  %t3 = load i64, i64* %t2
  %t4 = icmp ne i64 %t3, 0
  store i1 %t4, i1* %t0
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t5 = load i64, i64* %t1
  %t6 = icmp ne i64 %t5, 0
  store i1 %t6, i1* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t7 = load i1, i1* %t0
  br i1 %t7, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t8 = load i64, i64* %t2
  %t9 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___w_a_k_e__u_6_4_u_6_4_i_3_2(i64 %t8, i64 %t9, i32 0)
  br label %hmir_normalized_3
hmir_normalized_3:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___d_e_s_t_r_o_y__u_6_4(i64 %c_h_a_n_n_e_l) noredzone {
entry:
  %t0 = alloca i64
  store i64 %c_h_a_n_n_e_l, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = icmp ne i64 %t1, 0
  br i1 %t2, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t3 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___w_a_k_e__u_6_4_u_6_4_i_3_2(i64 %t3, i64 3, i32 1)
  br label %hmir_normalized_1
hmir_normalized_1:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_g_i_s_t_e_r___c_h_i_l_d__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t4
  %t5 = call i64 @hmje_async_plat_tls_get(i64 0)
  %t6 = icmp eq i64 %t5, 0
  store i1 %t6, i1* %t3
  br i1 %t6, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t7 = load i64, i64* %t4
  %t8 = icmp eq i64 %t7, 0
  store i1 %t8, i1* %t3
  br label %hmir_normalized_1
hmir_normalized_1:
  %t9 = load i1, i1* %t3
  store i1 %t9, i1* %t2
  br i1 %t9, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t10 = load i64, i64* %t4
  %t11 = call i64 @hmje_async_plat_tls_get(i64 0)
  %t12 = add i64 %t11, 0
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t12)
  %t14 = icmp eq i64 %t10, %t13
  store i1 %t14, i1* %t2
  br label %hmir_normalized_3
hmir_normalized_3:
  %t15 = load i1, i1* %t2
  br i1 %t15, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret void
hmir_normalized_5:
  %t16 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t16)
  %t17 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___t_a_s_k___c_h_i_l_d_r_e_n
  store i64 %t17, i64* %t1
  br label %hmir_normalized_6
hmir_normalized_6:
  %t18 = load i64, i64* %t1
  %t19 = icmp ne i64 %t18, 0
  store i1 %t19, i1* %t0
  br i1 %t19, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t20 = load i64, i64* %t1
  %t21 = add i64 %t20, 0
  %t22 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t21)
  %t23 = load i64, i64* %t4
  %t24 = icmp ne i64 %t22, %t23
  store i1 %t24, i1* %t0
  br label %hmir_normalized_8
hmir_normalized_8:
  %t25 = load i1, i1* %t0
  br i1 %t25, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t26 = load i64, i64* %t1
  %t27 = add i64 %t26, 16
  %t28 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t27)
  store i64 %t28, i64* %t1
  br label %hmir_normalized_6
hmir_normalized_10:
  %t29 = load i64, i64* %t1
  %t30 = icmp eq i64 %t29, 0
  br i1 %t30, label %hmir_normalized_11, label %hmir_normalized_14
hmir_normalized_11:
  %t31 = call i64 @hmje_async_plat_malloc(i64 24)
  store i64 %t31, i64* %t1
  %t32 = load i64, i64* %t1
  %t33 = icmp eq i64 %t32, 0
  br i1 %t33, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_13
hmir_normalized_13:
  %t34 = load i64, i64* %t1
  %t35 = add i64 %t34, 0
  %t36 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t35, i64 %t36)
  %t37 = load i64, i64* %t1
  %t38 = add i64 %t37, 16
  %t39 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___t_a_s_k___c_h_i_l_d_r_e_n
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t38, i64 %t39)
  %t40 = load i64, i64* %t1
  store i64 %t40, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___t_a_s_k___c_h_i_l_d_r_e_n
  br label %hmir_normalized_14
hmir_normalized_14:
  %t41 = load i64, i64* %t1
  %t42 = add i64 %t41, 8
  %t43 = call i64 @hmje_async_plat_tls_get(i64 0)
  %t44 = add i64 %t43, 0
  %t45 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t44)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t42, i64 %t45)
  %t46 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t46)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_o_r_g_e_t___c_h_i_l_d__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___t_a_s_k___c_h_i_l_d_r_e_n to i64
  store i64 %t5, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_0:
  %t6 = load i64, i64* %t2
  %t7 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  store i1 %t8, i1* %t1
  br i1 %t8, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t9 = load i64, i64* %t2
  %t10 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t9)
  %t11 = add i64 %t10, 0
  %t12 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t11)
  %t13 = load i64, i64* %t3
  %t14 = icmp ne i64 %t12, %t13
  store i1 %t14, i1* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t15 = load i1, i1* %t1
  br i1 %t15, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t16 = load i64, i64* %t2
  %t17 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t16)
  %t18 = add i64 %t17, 16
  store i64 %t18, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_4:
  %t19 = load i64, i64* %t2
  %t20 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t19)
  store i64 %t20, i64* %t0
  %t21 = load i64, i64* %t0
  %t22 = icmp ne i64 %t21, 0
  br i1 %t22, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t23 = load i64, i64* %t2
  %t24 = load i64, i64* %t0
  %t25 = add i64 %t24, 16
  %t26 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t25)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t23, i64 %t26)
  br label %hmir_normalized_6
hmir_normalized_6:
  %t27 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t27)
  %t28 = load i64, i64* %t0
  call void @free(i64 %t28)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___t_a_s_k___p_u_s_h__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t2
  %t3 = call i64 @hmje_async_plat_malloc(i64 16)
  store i64 %t3, i64* %t1
  %t4 = load i64, i64* %t1
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_1
hmir_normalized_1:
  store i64 0, i64* %t0
  %t6 = call i64 @hmje_async_plat_tls_get(i64 0)
  %t7 = icmp eq i64 %t6, 0
  br i1 %t7, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t8 = load i64, i64* %t2
  store i64 %t8, i64* %t0
  br label %hmir_normalized_4
hmir_normalized_3:
  %t9 = call i64 @hmje_async_plat_tls_get(i64 0)
  %t10 = add i64 %t9, 0
  %t11 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t10)
  store i64 %t11, i64* %t0
  br label %hmir_normalized_4
hmir_normalized_4:
  %t12 = load i64, i64* %t1
  %t13 = add i64 %t12, 0
  %t14 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t13, i64 %t14)
  %t15 = load i64, i64* %t1
  %t16 = add i64 %t15, 8
  %t17 = call i64 @hmje_async_plat_tls_get(i64 0)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t16, i64 %t17)
  %t18 = load i64, i64* %t1
  call void @hmje_async_plat_tls_set(i64 0, i64 %t18)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___t_a_s_k___p_o_p__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = call i64 @hmje_async_plat_tls_get(i64 0)
  store i64 %t1, i64* %t0
  %t2 = load i64, i64* %t0
  %t3 = icmp eq i64 %t2, 0
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @abort()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t4 = load i64, i64* %t0
  %t5 = add i64 %t4, 8
  %t6 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t5)
  call void @hmje_async_plat_tls_set(i64 0, i64 %t6)
  %t7 = load i64, i64* %t0
  call void @free(i64 %t7)
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %b_y_t_e_s) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %b_y_t_e_s, i64* %t3
  store i64 0, i64* %t2
  store i64 0, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_0:
  %t4 = load i64, i64* %t1
  %t5 = icmp ult i64 %t4, 8
  br i1 %t5, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t6 = load i64, i64* %t2
  %t7 = load i64, i64* %t3
  %t8 = load i64, i64* %t1
  %t9 = call i64 @__hmje_checked_mul_u64(i64 %t8, i64 1)
  %t10 = add i64 %t7, %t9
  %t11 = call i8 @hmje_fn_A_s_y_n_c_R_e_a_d_U_8__a_d_d_r_e_s_s(i64 %t10)
  %t12 = zext i8 %t11 to i64
  %t13 = load i64, i64* %t1
  %t14 = call i64 @__hmje_checked_mul_u64(i64 %t13, i64 8)
  %t15 = shl i64 %t12, %t14
  %t16 = or i64 %t6, %t15
  store i64 %t16, i64* %t2
  %t17 = load i64, i64* %t1
  store i64 %t17, i64* %t0
  %t18 = load i64, i64* %t0
  %t19 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t18)
  store i64 %t19, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_2:
  %t20 = load i64, i64* %t2
  ret i64 %t20
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_r_i_t_e___u_6_4__a_d_d_r_e_s_s_u_6_4(i64 %b_y_t_e_s, i64 %v_a_l_u_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %b_y_t_e_s, i64* %t3
  store i64 %v_a_l_u_e, i64* %t2
  store i64 0, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_0:
  %t4 = load i64, i64* %t1
  %t5 = icmp ult i64 %t4, 8
  br i1 %t5, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t6 = load i64, i64* %t3
  %t7 = load i64, i64* %t1
  %t8 = call i64 @__hmje_checked_mul_u64(i64 %t7, i64 1)
  %t9 = add i64 %t6, %t8
  %t10 = load i64, i64* %t2
  %t11 = load i64, i64* %t1
  %t12 = call i64 @__hmje_checked_mul_u64(i64 %t11, i64 8)
  %t13 = lshr i64 %t10, %t12
  %t14 = and i64 %t13, 255
  call void @__hmje_range_u64_u8(i64 %t14)
  %t15 = trunc i64 %t14 to i8
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_8__a_d_d_r_e_s_s_u_8(i64 %t9, i8 %t15)
  %t16 = load i64, i64* %t1
  store i64 %t16, i64* %t0
  %t17 = load i64, i64* %t0
  %t18 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t17)
  store i64 %t18, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_2:
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_q_u_e_s_t___l_o_c_a_t_i_o_n__a_d_d_r_e_s_s_u_6_4(i64 %r_e_q_u_e_s_t, i64 %l_e_n_g_t_h) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i1
  %t9 = alloca i64
  %t10 = alloca i64
  store i64 %r_e_q_u_e_s_t, i64* %t10
  store i64 %l_e_n_g_t_h, i64* %t9
  %t11 = load i64, i64* %t9
  %t12 = icmp ult i64 %t11, 40
  store i1 %t12, i1* %t8
  br i1 %t12, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t13 = load i64, i64* %t10
  %t14 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t13)
  %t15 = icmp ne i64 %t14, 1
  store i1 %t15, i1* %t8
  br label %hmir_normalized_1
hmir_normalized_1:
  %t16 = load i1, i1* %t8
  br i1 %t16, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 0
hmir_normalized_3:
  %t17 = load i64, i64* %t10
  %t18 = call i64 @__hmje_checked_mul_u64(i64 16, i64 1)
  %t19 = add i64 %t17, %t18
  %t20 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t19)
  store i64 %t20, i64* %t7
  %t21 = load i64, i64* %t7
  %t22 = load i64, i64* %t9
  %t23 = call i64 @__hmje_checked_sub_u64(i64 %t22, i64 40)
  %t24 = icmp ugt i64 %t21, %t23
  br i1 %t24, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i64 0
hmir_normalized_5:
  %t25 = load i64, i64* %t7
  %t26 = call i64 @__hmje_checked_add_u64(i64 24, i64 %t25)
  %t27 = call i64 @__hmje_checked_add_u64(i64 %t26, i64 8)
  store i64 %t27, i64* %t6
  %t28 = load i64, i64* %t10
  %t29 = load i64, i64* %t6
  %t30 = call i64 @__hmje_checked_mul_u64(i64 %t29, i64 1)
  %t31 = add i64 %t28, %t30
  %t32 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t31)
  store i64 %t32, i64* %t5
  %t33 = load i64, i64* %t5
  %t34 = icmp eq i64 %t33, 0
  store i1 %t34, i1* %t4
  br i1 %t34, label %hmir_normalized_7, label %hmir_normalized_6
hmir_normalized_6:
  %t35 = load i64, i64* %t5
  %t36 = load i64, i64* %t9
  %t37 = load i64, i64* %t6
  %t38 = call i64 @__hmje_checked_sub_u64(i64 %t36, i64 %t37)
  %t39 = call i64 @__hmje_checked_sub_u64(i64 %t38, i64 8)
  %t40 = icmp ugt i64 %t35, %t39
  store i1 %t40, i1* %t4
  br label %hmir_normalized_7
hmir_normalized_7:
  %t41 = load i1, i1* %t4
  store i1 %t41, i1* %t3
  br i1 %t41, label %hmir_normalized_9, label %hmir_normalized_8
hmir_normalized_8:
  %t42 = load i64, i64* %t5
  %t43 = icmp ugt i64 %t42, 4096
  store i1 %t43, i1* %t3
  br label %hmir_normalized_9
hmir_normalized_9:
  %t44 = load i1, i1* %t3
  br i1 %t44, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  ret i64 0
hmir_normalized_11:
  %t45 = load i64, i64* %t5
  %t46 = call i64 @__hmje_checked_add_u64(i64 %t45, i64 1)
  %t47 = call i64 @hmje_async_plat_malloc(i64 %t46)
  store i64 %t47, i64* %t2
  %t48 = load i64, i64* %t2
  %t49 = icmp eq i64 %t48, 0
  br i1 %t49, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  ret i64 0
hmir_normalized_13:
  %t50 = load i64, i64* %t2
  %t51 = load i64, i64* %t10
  %t52 = load i64, i64* %t6
  %t53 = call i64 @__hmje_checked_mul_u64(i64 %t52, i64 1)
  %t54 = add i64 %t51, %t53
  %t55 = call i64 @__hmje_checked_mul_u64(i64 8, i64 1)
  %t56 = add i64 %t54, %t55
  %t57 = load i64, i64* %t5
  %t58 = call i64 @memcpy(i64 %t50, i64 %t56, i64 %t57)
  store i64 0, i64* %t1
  br label %hmir_normalized_14
hmir_normalized_14:
  %t59 = load i64, i64* %t1
  %t60 = load i64, i64* %t5
  %t61 = icmp ult i64 %t59, %t60
  br i1 %t61, label %hmir_normalized_15, label %hmir_normalized_18
hmir_normalized_15:
  %t62 = load i64, i64* %t2
  %t63 = load i64, i64* %t1
  %t64 = call i64 @__hmje_checked_mul_u64(i64 %t63, i64 1)
  %t65 = add i64 %t62, %t64
  %t66 = call i8 @hmje_fn_A_s_y_n_c_R_e_a_d_U_8__a_d_d_r_e_s_s(i64 %t65)
  %t67 = icmp eq i8 %t66, 0
  br i1 %t67, label %hmir_normalized_16, label %hmir_normalized_17
hmir_normalized_16:
  %t68 = load i64, i64* %t2
  %t69 = load i64, i64* %t1
  %t70 = call i64 @__hmje_checked_mul_u64(i64 %t69, i64 1)
  %t71 = add i64 %t68, %t70
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_8__a_d_d_r_e_s_s_u_8(i64 %t71, i8 63)
  br label %hmir_normalized_17
hmir_normalized_17:
  %t72 = load i64, i64* %t1
  store i64 %t72, i64* %t0
  %t73 = load i64, i64* %t0
  %t74 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t73)
  store i64 %t74, i64* %t1
  br label %hmir_normalized_14
hmir_normalized_18:
  %t75 = load i64, i64* %t2
  %t76 = load i64, i64* %t5
  %t77 = call i64 @__hmje_checked_mul_u64(i64 %t76, i64 1)
  %t78 = add i64 %t75, %t77
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_8__a_d_d_r_e_s_s_u_8(i64 %t78, i8 0)
  %t79 = load i64, i64* %t2
  ret i64 %t79
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___c_a_n_c_e_l___o_w_n_e_r__a_d_d_r_e_s_s_i_3_2(i64 %h_a_n_d_l_e, i32 %f_o_l_l_o_w___c_h_i_l_d) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i1
  %t6 = alloca i1
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i32
  %t11 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t11
  store i32 %f_o_l_l_o_w___c_h_i_l_d, i32* %t10
  %t12 = load i64, i64* %t11
  store i64 %t12, i64* %t9
  %t13 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t13)
  %t14 = load i32, i32* %t10
  %t15 = icmp ne i32 %t14, 0
  br i1 %t15, label %hmir_normalized_0, label %hmir_normalized_6
hmir_normalized_0:
  %t16 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___t_a_s_k___c_h_i_l_d_r_e_n
  store i64 %t16, i64* %t8
  br label %hmir_normalized_1
hmir_normalized_1:
  %t17 = load i64, i64* %t8
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t19 = load i64, i64* %t8
  %t20 = add i64 %t19, 0
  %t21 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t20)
  %t22 = load i64, i64* %t9
  %t23 = icmp eq i64 %t21, %t22
  br i1 %t23, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t24 = load i64, i64* %t8
  %t25 = add i64 %t24, 8
  %t26 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t25)
  store i64 %t26, i64* %t9
  br label %hmir_normalized_5
hmir_normalized_4:
  %t27 = load i64, i64* %t8
  %t28 = add i64 %t27, 16
  %t29 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t28)
  store i64 %t29, i64* %t8
  br label %hmir_normalized_1
hmir_normalized_5:
  br label %hmir_normalized_6
hmir_normalized_6:
  %t30 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___w_o_r_k_e_r_s
  store i64 %t30, i64* %t7
  br label %hmir_normalized_7
hmir_normalized_7:
  %t31 = load i64, i64* %t7
  %t32 = icmp ne i64 %t31, 0
  br i1 %t32, label %hmir_normalized_8, label %hmir_normalized_30
hmir_normalized_8:
  %t33 = load i64, i64* %t7
  %t34 = add i64 %t33, 16
  call void @hmje_async_plat_mutex_lock(i64 %t34)
  %t35 = load i64, i64* %t7
  %t36 = add i64 %t35, 96
  %t37 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t36)
  %t38 = load i64, i64* %t9
  %t39 = icmp eq i64 %t37, %t38
  br i1 %t39, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t40 = load i64, i64* %t7
  %t41 = add i64 %t40, 88
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t41, i32 1)
  br label %hmir_normalized_10
hmir_normalized_10:
  %t42 = load i64, i64* %t7
  %t43 = add i64 %t42, 48
  %t44 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t43)
  %t45 = icmp ne i64 %t44, 0
  store i1 %t45, i1* %t6
  br i1 %t45, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t46 = load i64, i64* %t7
  %t47 = add i64 %t46, 48
  %t48 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t47)
  %t49 = add i64 %t48, 64
  %t50 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t49)
  %t51 = load i64, i64* %t9
  %t52 = icmp eq i64 %t50, %t51
  store i1 %t52, i1* %t6
  br label %hmir_normalized_12
hmir_normalized_12:
  %t53 = load i1, i1* %t6
  store i1 %t53, i1* %t5
  br i1 %t53, label %hmir_normalized_13, label %hmir_normalized_18
hmir_normalized_13:
  %t54 = load i64, i64* %t7
  %t55 = add i64 %t54, 48
  %t56 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t55)
  %t57 = add i64 %t56, 72
  %t58 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t57)
  %t59 = load i64, i64* %t7
  %t60 = add i64 %t59, 120
  %t61 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t60)
  %t62 = icmp eq i64 %t58, %t61
  store i1 %t62, i1* %t4
  br i1 %t62, label %hmir_normalized_17, label %hmir_normalized_14
hmir_normalized_14:
  %t63 = load i64, i64* %t7
  %t64 = add i64 %t63, 48
  %t65 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t64)
  %t66 = add i64 %t65, 72
  %t67 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t66)
  %t68 = load i64, i64* %t7
  %t69 = add i64 %t68, 144
  %t70 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t69)
  %t71 = icmp eq i64 %t67, %t70
  store i1 %t71, i1* %t3
  br i1 %t71, label %hmir_normalized_15, label %hmir_normalized_16
hmir_normalized_15:
  %t72 = load i64, i64* %t7
  %t73 = add i64 %t72, 48
  %t74 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t73)
  %t75 = add i64 %t74, 56
  %t76 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t75)
  %t77 = icmp ne i32 %t76, 0
  %t78 = icmp eq i1 %t77, 0
  store i1 %t78, i1* %t3
  br label %hmir_normalized_16
hmir_normalized_16:
  %t79 = load i1, i1* %t3
  store i1 %t79, i1* %t4
  br label %hmir_normalized_17
hmir_normalized_17:
  %t80 = load i1, i1* %t4
  store i1 %t80, i1* %t5
  br label %hmir_normalized_18
hmir_normalized_18:
  %t81 = load i1, i1* %t5
  br i1 %t81, label %hmir_normalized_19, label %hmir_normalized_20
hmir_normalized_19:
  %t82 = load i64, i64* %t7
  %t83 = add i64 %t82, 48
  %t84 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t83)
  %t85 = add i64 %t84, 48
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t85, i32 1)
  br label %hmir_normalized_20
hmir_normalized_20:
  %t86 = load i64, i64* %t7
  %t87 = add i64 %t86, 32
  %t88 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t87)
  store i64 %t88, i64* %t2
  br label %hmir_normalized_21
hmir_normalized_21:
  %t89 = load i64, i64* %t2
  %t90 = icmp ne i64 %t89, 0
  br i1 %t90, label %hmir_normalized_22, label %hmir_normalized_29
hmir_normalized_22:
  %t91 = load i64, i64* %t2
  %t92 = add i64 %t91, 64
  %t93 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t92)
  %t94 = load i64, i64* %t9
  %t95 = icmp eq i64 %t93, %t94
  store i1 %t95, i1* %t1
  br i1 %t95, label %hmir_normalized_23, label %hmir_normalized_26
hmir_normalized_23:
  %t96 = load i64, i64* %t2
  %t97 = add i64 %t96, 72
  %t98 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t97)
  %t99 = load i64, i64* %t7
  %t100 = add i64 %t99, 120
  %t101 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t100)
  %t102 = icmp eq i64 %t98, %t101
  store i1 %t102, i1* %t0
  br i1 %t102, label %hmir_normalized_25, label %hmir_normalized_24
hmir_normalized_24:
  %t103 = load i64, i64* %t2
  %t104 = add i64 %t103, 72
  %t105 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t104)
  %t106 = load i64, i64* %t7
  %t107 = add i64 %t106, 144
  %t108 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t107)
  %t109 = icmp eq i64 %t105, %t108
  store i1 %t109, i1* %t0
  br label %hmir_normalized_25
hmir_normalized_25:
  %t110 = load i1, i1* %t0
  store i1 %t110, i1* %t1
  br label %hmir_normalized_26
hmir_normalized_26:
  %t111 = load i1, i1* %t1
  br i1 %t111, label %hmir_normalized_27, label %hmir_normalized_28
hmir_normalized_27:
  %t112 = load i64, i64* %t2
  %t113 = add i64 %t112, 48
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t113, i32 1)
  br label %hmir_normalized_28
hmir_normalized_28:
  %t114 = load i64, i64* %t2
  %t115 = add i64 %t114, 112
  %t116 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t115)
  store i64 %t116, i64* %t2
  br label %hmir_normalized_21
hmir_normalized_29:
  %t117 = load i64, i64* %t7
  %t118 = add i64 %t117, 24
  call void @hmje_async_plat_cond_signal(i64 %t118)
  %t119 = load i64, i64* %t7
  %t120 = add i64 %t119, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t120)
  %t121 = load i64, i64* %t7
  %t122 = add i64 %t121, 152
  %t123 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t122)
  store i64 %t123, i64* %t7
  br label %hmir_normalized_7
hmir_normalized_30:
  %t124 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t124)
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_i_n_d___w_o_r_k_e_r___l_o_c_k_e_d__u_6_4(i64 %i_d_e_n_t_i_f_i_e_r) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %i_d_e_n_t_i_f_i_e_r, i64* %t1
  %t2 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___w_o_r_k_e_r_s
  store i64 %t2, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_0:
  %t3 = load i64, i64* %t0
  %t4 = icmp ne i64 %t3, 0
  br i1 %t4, label %hmir_normalized_1, label %hmir_normalized_4
hmir_normalized_1:
  %t5 = load i64, i64* %t0
  %t6 = add i64 %t5, 0
  %t7 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t6)
  %t8 = load i64, i64* %t1
  %t9 = icmp eq i64 %t7, %t8
  br i1 %t9, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t10 = load i64, i64* %t0
  ret i64 %t10
hmir_normalized_3:
  %t11 = load i64, i64* %t0
  %t12 = add i64 %t11, 152
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t12)
  store i64 %t13, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_4:
  ret i64 0
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___i_s___l_i_v_e__u_6_4(i64 %i_d_e_n_t_i_f_i_e_r) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %i_d_e_n_t_i_f_i_e_r, i64* %t2
  %t3 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t3)
  %t4 = load i64, i64* %t2
  %t5 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_i_n_d___w_o_r_k_e_r___l_o_c_k_e_d__u_6_4(i64 %t4)
  store i64 %t5, i64* %t1
  store i32 0, i32* %t0
  %t6 = load i64, i64* %t1
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t8 = load i64, i64* %t1
  %t9 = add i64 %t8, 16
  call void @hmje_async_plat_mutex_lock(i64 %t9)
  %t10 = load i64, i64* %t1
  %t11 = add i64 %t10, 72
  %t12 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t11)
  %t13 = icmp ne i32 %t12, 0
  %t14 = icmp eq i1 %t13, 0
  %t15 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t14)
  store i32 %t15, i32* %t0
  %t16 = load i64, i64* %t1
  %t17 = add i64 %t16, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t17)
  br label %hmir_normalized_1
hmir_normalized_1:
  %t18 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t18)
  %t19 = load i32, i32* %t0
  ret i32 %t19
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___s_e_t___m_i_g_r_a_t_i_o_n___o_p_c_o_d_e__u_6_4_u_6_4(i64 %i_d_e_n_t_i_f_i_e_r, i64 %o_p_c_o_d_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %i_d_e_n_t_i_f_i_e_r, i64* %t2
  store i64 %o_p_c_o_d_e, i64* %t1
  %t3 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t3)
  %t4 = load i64, i64* %t2
  %t5 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_i_n_d___w_o_r_k_e_r___l_o_c_k_e_d__u_6_4(i64 %t4)
  store i64 %t5, i64* %t0
  %t6 = load i64, i64* %t0
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t8 = load i64, i64* %t0
  %t9 = add i64 %t8, 16
  call void @hmje_async_plat_mutex_lock(i64 %t9)
  %t10 = load i64, i64* %t0
  %t11 = add i64 %t10, 144
  %t12 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t11, i64 %t12)
  %t13 = load i64, i64* %t0
  %t14 = add i64 %t13, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t14)
  br label %hmir_normalized_1
hmir_normalized_1:
  %t15 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t15)
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___m_i_g_r_a_t_i_o_n___c_o_m_m_i_t___e_n_t_e_r__void() noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = call i64 @hmje_async_plat_tls_get(i64 1)
  store i64 %t5, i64* %t4
  %t6 = call i64 @hmje_async_plat_tls_get(i64 2)
  store i64 %t6, i64* %t3
  %t7 = load i64, i64* %t4
  %t8 = icmp eq i64 %t7, 0
  store i1 %t8, i1* %t2
  br i1 %t8, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t9 = load i64, i64* %t3
  %t10 = icmp eq i64 %t9, 0
  store i1 %t10, i1* %t2
  br label %hmir_normalized_1
hmir_normalized_1:
  %t11 = load i1, i1* %t2
  store i1 %t11, i1* %t1
  br i1 %t11, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t12 = load i64, i64* %t3
  %t13 = add i64 %t12, 72
  %t14 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t13)
  %t15 = load i64, i64* %t4
  %t16 = add i64 %t15, 144
  %t17 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t16)
  %t18 = icmp ne i64 %t14, %t17
  store i1 %t18, i1* %t1
  br label %hmir_normalized_3
hmir_normalized_3:
  %t19 = load i1, i1* %t1
  br i1 %t19, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i32 1
hmir_normalized_5:
  %t20 = load i64, i64* %t4
  %t21 = add i64 %t20, 16
  call void @hmje_async_plat_mutex_lock(i64 %t21)
  %t22 = load i64, i64* %t3
  %t23 = add i64 %t22, 48
  %t24 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t23)
  %t25 = icmp ne i32 %t24, 0
  store i1 %t25, i1* %t0
  br i1 %t25, label %hmir_normalized_7, label %hmir_normalized_6
hmir_normalized_6:
  %t26 = load i64, i64* %t4
  %t27 = add i64 %t26, 72
  %t28 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t27)
  %t29 = icmp ne i32 %t28, 0
  store i1 %t29, i1* %t0
  br label %hmir_normalized_7
hmir_normalized_7:
  %t30 = load i1, i1* %t0
  br i1 %t30, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t31 = load i64, i64* %t4
  %t32 = add i64 %t31, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t32)
  ret i32 0
hmir_normalized_9:
  %t33 = load i64, i64* %t3
  %t34 = add i64 %t33, 56
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t34, i32 1)
  %t35 = load i64, i64* %t4
  %t36 = add i64 %t35, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t36)
  ret i32 1
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___b_y_t_e_s___r_e_s_i_z_e__u_6_4_u_6_4(i64 %b_y_t_e_s, i64 %s_i_z_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %b_y_t_e_s, i64* %t2
  store i64 %s_i_z_e, i64* %t1
  %t3 = load i64, i64* %t1
  %t4 = icmp ugt i64 %t3, -1
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  store i64 0, i64* %t0
  %t5 = load i64, i64* %t1
  %t6 = icmp eq i64 %t5, 0
  br i1 %t6, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  store i64 1, i64* %t0
  br label %hmir_normalized_4
hmir_normalized_3:
  %t7 = load i64, i64* %t1
  store i64 %t7, i64* %t0
  br label %hmir_normalized_4
hmir_normalized_4:
  %t8 = load i64, i64* %t2
  %t9 = load i64, i64* %t0
  %t10 = call i64 @realloc(i64 %t8, i64 %t9)
  ret i64 %t10
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___b_y_t_e_s___f_r_e_e__u_6_4(i64 %b_y_t_e_s) noredzone {
entry:
  %t0 = alloca i64
  store i64 %b_y_t_e_s, i64* %t0
  %t1 = load i64, i64* %t0
  call void @free(i64 %t1)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_s_u_l_t___f_r_e_e__u_6_4(i64 %r_e_s_u_l_t) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %r_e_s_u_l_t, i64* %t1
  %t2 = load i64, i64* %t1
  store i64 %t2, i64* %t0
  %t3 = load i64, i64* %t0
  %t4 = icmp ne i64 %t3, 0
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t5 = load i64, i64* %t0
  %t6 = add i64 %t5, 0
  %t7 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t6)
  call void @free(i64 %t7)
  %t8 = load i64, i64* %t0
  call void @free(i64 %t8)
  br label %hmir_normalized_1
hmir_normalized_1:
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_s_u_l_t___d_a_t_a__u_6_4(i64 %r_e_s_u_l_t) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %r_e_s_u_l_t, i64* %t2
  %t3 = load i64, i64* %t2
  store i64 %t3, i64* %t1
  store i64 0, i64* %t0
  %t4 = load i64, i64* %t1
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  store i64 0, i64* %t0
  br label %hmir_normalized_2
hmir_normalized_1:
  %t6 = load i64, i64* %t1
  %t7 = add i64 %t6, 0
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t7)
  store i64 %t8, i64* %t0
  br label %hmir_normalized_2
hmir_normalized_2:
  %t9 = load i64, i64* %t0
  ret i64 %t9
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_s_u_l_t___l_e_n_g_t_h__u_6_4(i64 %r_e_s_u_l_t) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %r_e_s_u_l_t, i64* %t2
  %t3 = load i64, i64* %t2
  store i64 %t3, i64* %t1
  store i64 0, i64* %t0
  %t4 = load i64, i64* %t1
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  store i64 0, i64* %t0
  br label %hmir_normalized_2
hmir_normalized_1:
  %t6 = load i64, i64* %t1
  %t7 = add i64 %t6, 8
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t7)
  store i64 %t8, i64* %t0
  br label %hmir_normalized_2
hmir_normalized_2:
  %t9 = load i64, i64* %t0
  ret i64 %t9
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___r_u_n__a_d_d_r_e_s_s(i64 %a_r_g_u_m_e_n_t) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i1
  %t6 = alloca i1
  %t7 = alloca i1
  %t8 = alloca i1
  %t9 = alloca i1
  %t10 = alloca i1
  %t11 = alloca i1
  %t12 = alloca i1
  %t13 = alloca i64
  %t14 = alloca i64
  %t15 = alloca i32
  %t16 = alloca i64
  %t17 = alloca i64
  %t18 = alloca i64
  %t19 = alloca [2 x i64]
  %t20 = alloca i32
  %t21 = alloca i1
  %t22 = alloca i1
  %t23 = alloca i1
  %t24 = alloca i64
  %t25 = alloca i64
  %t26 = alloca i64
  %t27 = alloca [2 x i64]
  %t28 = alloca i64
  %t29 = alloca i1
  %t30 = alloca i64
  %t31 = alloca i64
  %t32 = alloca i1
  %t33 = alloca i1
  %t34 = alloca i64
  %t35 = alloca i1
  %t36 = alloca i64
  %t37 = alloca i1
  %t38 = alloca i1
  %t39 = alloca i64
  %t40 = alloca i64
  %t41 = alloca i64
  store i64 %a_r_g_u_m_e_n_t, i64* %t41
  %t42 = load i64, i64* %t41
  store i64 %t42, i64* %t40
  br label %hmir_normalized_0
hmir_normalized_0:
  br i1 1, label %hmir_normalized_1, label %hmir_normalized_99
hmir_normalized_1:
  %t43 = load i64, i64* %t40
  %t44 = add i64 %t43, 16
  call void @hmje_async_plat_mutex_lock(i64 %t44)
  store i64 0, i64* %t39
  br label %hmir_normalized_2
hmir_normalized_2:
  br i1 1, label %hmir_normalized_3, label %hmir_normalized_40
hmir_normalized_3:
  %t45 = load i64, i64* %t40
  %t46 = add i64 %t45, 96
  %t47 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t46)
  %t48 = icmp ne i64 %t47, 0
  store i1 %t48, i1* %t38
  br i1 %t48, label %hmir_normalized_4, label %hmir_normalized_7
hmir_normalized_4:
  %t49 = load i64, i64* %t40
  %t50 = add i64 %t49, 88
  %t51 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t50)
  %t52 = icmp ne i32 %t51, 0
  store i1 %t52, i1* %t37
  br i1 %t52, label %hmir_normalized_6, label %hmir_normalized_5
hmir_normalized_5:
  %t53 = load i64, i64* %t40
  %t54 = add i64 %t53, 72
  %t55 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t54)
  %t56 = icmp ne i32 %t55, 0
  store i1 %t56, i1* %t37
  br label %hmir_normalized_6
hmir_normalized_6:
  %t57 = load i1, i1* %t37
  store i1 %t57, i1* %t38
  br label %hmir_normalized_7
hmir_normalized_7:
  %t58 = load i1, i1* %t38
  br i1 %t58, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  br label %hmir_normalized_40
hmir_normalized_9:
  %t59 = load i64, i64* %t40
  %t60 = add i64 %t59, 32
  store i64 %t60, i64* %t36
  %t61 = load i64, i64* %t40
  %t62 = add i64 %t61, 96
  %t63 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t62)
  %t64 = icmp ne i64 %t63, 0
  br i1 %t64, label %hmir_normalized_10, label %hmir_normalized_16
hmir_normalized_10:
  br label %hmir_normalized_11
hmir_normalized_11:
  %t65 = load i64, i64* %t36
  %t66 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t65)
  %t67 = icmp ne i64 %t66, 0
  store i1 %t67, i1* %t35
  br i1 %t67, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t68 = load i64, i64* %t36
  %t69 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t68)
  %t70 = add i64 %t69, 64
  %t71 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t70)
  %t72 = load i64, i64* %t40
  %t73 = add i64 %t72, 96
  %t74 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t73)
  %t75 = icmp ne i64 %t71, %t74
  store i1 %t75, i1* %t35
  br label %hmir_normalized_13
hmir_normalized_13:
  %t76 = load i1, i1* %t35
  br i1 %t76, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t77 = load i64, i64* %t36
  %t78 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t77)
  %t79 = add i64 %t78, 112
  store i64 %t79, i64* %t36
  br label %hmir_normalized_11
hmir_normalized_15:
  br label %hmir_normalized_16
hmir_normalized_16:
  %t80 = load i64, i64* %t36
  %t81 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t80)
  %t82 = icmp ne i64 %t81, 0
  br i1 %t82, label %hmir_normalized_17, label %hmir_normalized_23
hmir_normalized_17:
  %t83 = load i64, i64* %t36
  %t84 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t83)
  store i64 %t84, i64* %t39
  %t85 = load i64, i64* %t36
  %t86 = load i64, i64* %t39
  %t87 = add i64 %t86, 112
  %t88 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t87)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t85, i64 %t88)
  %t89 = load i64, i64* %t40
  %t90 = add i64 %t89, 40
  %t91 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t90)
  %t92 = load i64, i64* %t39
  %t93 = icmp eq i64 %t91, %t92
  br i1 %t93, label %hmir_normalized_18, label %hmir_normalized_22
hmir_normalized_18:
  %t94 = load i64, i64* %t40
  %t95 = add i64 %t94, 40
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t95, i64 0)
  %t96 = load i64, i64* %t40
  %t97 = add i64 %t96, 32
  %t98 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t97)
  store i64 %t98, i64* %t34
  br label %hmir_normalized_19
hmir_normalized_19:
  %t99 = load i64, i64* %t34
  %t100 = icmp ne i64 %t99, 0
  br i1 %t100, label %hmir_normalized_20, label %hmir_normalized_21
hmir_normalized_20:
  %t101 = load i64, i64* %t40
  %t102 = add i64 %t101, 40
  %t103 = load i64, i64* %t34
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t102, i64 %t103)
  %t104 = load i64, i64* %t34
  %t105 = add i64 %t104, 112
  %t106 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t105)
  store i64 %t106, i64* %t34
  br label %hmir_normalized_19
hmir_normalized_21:
  br label %hmir_normalized_22
hmir_normalized_22:
  %t107 = load i64, i64* %t40
  %t108 = add i64 %t107, 48
  %t109 = load i64, i64* %t39
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t108, i64 %t109)
  br label %hmir_normalized_40
hmir_normalized_23:
  %t110 = load i64, i64* %t40
  %t111 = add i64 %t110, 32
  %t112 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t111)
  %t113 = icmp eq i64 %t112, 0
  store i1 %t113, i1* %t33
  br i1 %t113, label %hmir_normalized_24, label %hmir_normalized_25
hmir_normalized_24:
  %t114 = load i64, i64* %t40
  %t115 = add i64 %t114, 72
  %t116 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t115)
  %t117 = icmp ne i32 %t116, 0
  store i1 %t117, i1* %t33
  br label %hmir_normalized_25
hmir_normalized_25:
  %t118 = load i1, i1* %t33
  br i1 %t118, label %hmir_normalized_26, label %hmir_normalized_27
hmir_normalized_26:
  %t119 = load i64, i64* %t40
  %t120 = add i64 %t119, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t120)
  ret i64 0
hmir_normalized_27:
  %t121 = load i64, i64* %t40
  %t122 = add i64 %t121, 96
  %t123 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t122)
  %t124 = icmp ne i64 %t123, 0
  store i1 %t124, i1* %t32
  br i1 %t124, label %hmir_normalized_28, label %hmir_normalized_29
hmir_normalized_28:
  %t125 = load i64, i64* %t40
  %t126 = add i64 %t125, 32
  %t127 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t126)
  %t128 = icmp ne i64 %t127, 0
  store i1 %t128, i1* %t32
  br label %hmir_normalized_29
hmir_normalized_29:
  %t129 = load i1, i1* %t32
  br i1 %t129, label %hmir_normalized_30, label %hmir_normalized_38
hmir_normalized_30:
  %t130 = call i64 @hmje_async_plat_db_milliseconds()
  store i64 %t130, i64* %t31
  %t131 = load i64, i64* %t40
  %t132 = add i64 %t131, 32
  %t133 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t132)
  store i64 %t133, i64* %t30
  br label %hmir_normalized_31
hmir_normalized_31:
  %t134 = load i64, i64* %t30
  %t135 = icmp ne i64 %t134, 0
  br i1 %t135, label %hmir_normalized_32, label %hmir_normalized_37
hmir_normalized_32:
  %t136 = load i64, i64* %t30
  %t137 = add i64 %t136, 88
  %t138 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t137)
  %t139 = icmp ne i32 %t138, 0
  %t140 = icmp eq i1 %t139, 0
  store i1 %t140, i1* %t29
  br i1 %t140, label %hmir_normalized_33, label %hmir_normalized_34
hmir_normalized_33:
  %t141 = load i64, i64* %t31
  %t142 = load i64, i64* %t30
  %t143 = add i64 %t142, 80
  %t144 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t143)
  %t145 = call i64 @__hmje_checked_sub_u64(i64 %t141, i64 %t144)
  %t146 = icmp uge i64 %t145, 5000
  store i1 %t146, i1* %t29
  br label %hmir_normalized_34
hmir_normalized_34:
  %t147 = load i1, i1* %t29
  br i1 %t147, label %hmir_normalized_35, label %hmir_normalized_36
hmir_normalized_35:
  %t148 = load i64, i64* %t40
  %t149 = add i64 %t148, 96
  %t150 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t149)
  %t151 = load i64, i64* %t40
  %t152 = add i64 %t151, 104
  %t153 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t152)
  call void @hmje_async_plat_warn(i64 %t150, i64 %t153)
  %t154 = load i64, i64* %t30
  %t155 = add i64 %t154, 88
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t155, i32 1)
  br label %hmir_normalized_36
hmir_normalized_36:
  %t156 = load i64, i64* %t30
  %t157 = add i64 %t156, 112
  %t158 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t157)
  store i64 %t158, i64* %t30
  br label %hmir_normalized_31
hmir_normalized_37:
  %t159 = call i64 @hmje_async_plat_monotonic_after(i64 1000)
  store i64 %t159, i64* %t28
  %t160 = load i64, i64* %t40
  %t161 = add i64 %t160, 24
  %t162 = load i64, i64* %t40
  %t163 = add i64 %t162, 16
  %t164 = ptrtoint i64* %t28 to i64
  %t165 = call i32 @hmje_async_plat_condition_wait_until(i64 %t161, i64 %t163, i64 %t164)
  br label %hmir_normalized_39
hmir_normalized_38:
  %t166 = load i64, i64* %t40
  %t167 = add i64 %t166, 24
  %t168 = load i64, i64* %t40
  %t169 = add i64 %t168, 16
  %t170 = call i32 @hmje_async_plat_cond_wait(i64 %t167, i64 %t169)
  br label %hmir_normalized_39
hmir_normalized_39:
  br label %hmir_normalized_2
hmir_normalized_40:
  %t171 = load i64, i64* %t39
  %t172 = icmp eq i64 %t171, 0
  br i1 %t172, label %hmir_normalized_41, label %hmir_normalized_50
hmir_normalized_41:
  %t173 = insertvalue [2 x i64] undef, i64 0, 0
  %t174 = insertvalue [2 x i64] %t173, i64 0, 1
  store [2 x i64] %t174, [2 x i64]* %t27
  %t175 = ptrtoint [2 x i64]* %t27 to i64
  store i64 %t175, i64* %t26
  %t176 = load i64, i64* %t26
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_r_i_t_e___u_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t176, i64 1)
  %t177 = load i64, i64* %t26
  %t178 = call i64 @__hmje_checked_mul_u64(i64 8, i64 1)
  %t179 = add i64 %t177, %t178
  %t180 = load i64, i64* %t40
  %t181 = add i64 %t180, 136
  %t182 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t181)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_r_i_t_e___u_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t179, i64 %t182)
  %t183 = load i64, i64* %t40
  %t184 = add i64 %t183, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t184)
  store i64 0, i64* %t25
  %t185 = load i64, i64* %t40
  %t186 = add i64 %t185, 56
  %t187 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t186)
  %t188 = load i64, i64* %t40
  %t189 = add i64 %t188, 64
  %t190 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t189)
  %t191 = load i64, i64* %t26
  %t192 = ptrtoint i64* %t25 to i64
  %t193 = call i64 @hmje_async_plat_callback(i64 %t187, i64 %t190, i64 %t191, i64 16, i64 %t192)
  store i64 %t193, i64* %t24
  %t194 = load i64, i64* %t24
  %t195 = icmp ne i64 %t194, 0
  store i1 %t195, i1* %t23
  br i1 %t195, label %hmir_normalized_42, label %hmir_normalized_43
hmir_normalized_42:
  %t196 = load i64, i64* %t25
  %t197 = icmp uge i64 %t196, 16
  store i1 %t197, i1* %t23
  br label %hmir_normalized_43
hmir_normalized_43:
  %t198 = load i1, i1* %t23
  store i1 %t198, i1* %t22
  br i1 %t198, label %hmir_normalized_44, label %hmir_normalized_45
hmir_normalized_44:
  %t199 = load i64, i64* %t24
  %t200 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t199)
  %t201 = icmp eq i64 %t200, 1
  store i1 %t201, i1* %t22
  br label %hmir_normalized_45
hmir_normalized_45:
  %t202 = load i1, i1* %t22
  store i1 %t202, i1* %t21
  br i1 %t202, label %hmir_normalized_46, label %hmir_normalized_47
hmir_normalized_46:
  %t203 = load i64, i64* %t24
  %t204 = call i64 @__hmje_checked_mul_u64(i64 8, i64 1)
  %t205 = add i64 %t203, %t204
  %t206 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t205)
  %t207 = icmp ne i64 %t206, 0
  store i1 %t207, i1* %t21
  br label %hmir_normalized_47
hmir_normalized_47:
  %t208 = load i1, i1* %t21
  %t209 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t208)
  store i32 %t209, i32* %t20
  %t210 = load i64, i64* %t24
  call void @free(i64 %t210)
  %t211 = load i32, i32* %t20
  %t212 = icmp ne i32 %t211, 0
  %t213 = icmp eq i1 %t212, 0
  br i1 %t213, label %hmir_normalized_48, label %hmir_normalized_49
hmir_normalized_48:
  %t214 = insertvalue [2 x i64] undef, i64 0, 0
  %t215 = insertvalue [2 x i64] %t214, i64 0, 1
  store [2 x i64] %t215, [2 x i64]* %t19
  %t216 = ptrtoint [2 x i64]* %t19 to i64
  store i64 %t216, i64* %t18
  %t217 = load i64, i64* %t18
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_r_i_t_e___u_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t217, i64 1)
  %t218 = load i64, i64* %t18
  %t219 = call i64 @__hmje_checked_mul_u64(i64 8, i64 1)
  %t220 = add i64 %t218, %t219
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_r_i_t_e___u_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t220, i64 3)
  store i64 0, i64* %t17
  %t221 = load i64, i64* %t40
  %t222 = add i64 %t221, 56
  %t223 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t222)
  %t224 = load i64, i64* %t40
  %t225 = add i64 %t224, 64
  %t226 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t225)
  %t227 = load i64, i64* %t18
  %t228 = ptrtoint i64* %t17 to i64
  %t229 = call i64 @hmje_async_plat_callback(i64 %t223, i64 %t226, i64 %t227, i64 16, i64 %t228)
  store i64 %t229, i64* %t16
  %t230 = load i64, i64* %t16
  call void @free(i64 %t230)
  br label %hmir_normalized_49
hmir_normalized_49:
  %t231 = load i64, i64* %t40
  %t232 = add i64 %t231, 16
  call void @hmje_async_plat_mutex_lock(i64 %t232)
  %t233 = load i64, i64* %t40
  %t234 = add i64 %t233, 96
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t234, i64 0)
  %t235 = load i64, i64* %t40
  %t236 = add i64 %t235, 104
  %t237 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t236)
  call void @free(i64 %t237)
  %t238 = load i64, i64* %t40
  %t239 = add i64 %t238, 104
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t239, i64 0)
  %t240 = load i64, i64* %t40
  %t241 = add i64 %t240, 112
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t241, i32 0)
  %t242 = load i64, i64* %t40
  %t243 = add i64 %t242, 88
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t243, i32 0)
  %t244 = load i64, i64* %t40
  %t245 = add i64 %t244, 24
  call void @hmje_async_plat_cond_signal(i64 %t245)
  %t246 = load i64, i64* %t40
  %t247 = add i64 %t246, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t247)
  br label %hmir_normalized_0
hmir_normalized_50:
  %t248 = load i64, i64* %t39
  %t249 = add i64 %t248, 48
  %t250 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t249)
  store i32 %t250, i32* %t15
  %t251 = load i64, i64* %t40
  %t252 = add i64 %t251, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t252)
  store i64 0, i64* %t14
  store i64 0, i64* %t13
  %t253 = load i32, i32* %t15
  %t254 = icmp ne i32 %t253, 0
  %t255 = icmp eq i1 %t254, 0
  br i1 %t255, label %hmir_normalized_51, label %hmir_normalized_52
hmir_normalized_51:
  %t256 = load i64, i64* %t40
  call void @hmje_async_plat_tls_set(i64 1, i64 %t256)
  %t257 = load i64, i64* %t39
  call void @hmje_async_plat_tls_set(i64 2, i64 %t257)
  %t258 = load i64, i64* %t40
  %t259 = add i64 %t258, 56
  %t260 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t259)
  %t261 = load i64, i64* %t40
  %t262 = add i64 %t261, 64
  %t263 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t262)
  %t264 = load i64, i64* %t39
  %t265 = add i64 %t264, 0
  %t266 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t265)
  %t267 = load i64, i64* %t39
  %t268 = add i64 %t267, 8
  %t269 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t268)
  %t270 = ptrtoint i64* %t14 to i64
  %t271 = call i64 @hmje_async_plat_callback(i64 %t260, i64 %t263, i64 %t266, i64 %t269, i64 %t270)
  store i64 %t271, i64* %t13
  call void @hmje_async_plat_tls_set(i64 2, i64 0)
  call void @hmje_async_plat_tls_set(i64 1, i64 0)
  br label %hmir_normalized_52
hmir_normalized_52:
  %t272 = load i64, i64* %t39
  %t273 = add i64 %t272, 0
  %t274 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t273)
  call void @free(i64 %t274)
  %t275 = load i64, i64* %t39
  %t276 = add i64 %t275, 0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t276, i64 0)
  %t277 = load i64, i64* %t40
  %t278 = add i64 %t277, 16
  call void @hmje_async_plat_mutex_lock(i64 %t278)
  %t279 = load i64, i64* %t40
  %t280 = add i64 %t279, 120
  %t281 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t280)
  %t282 = icmp ne i64 %t281, 0
  store i1 %t282, i1* %t12
  br i1 %t282, label %hmir_normalized_53, label %hmir_normalized_54
hmir_normalized_53:
  %t283 = load i32, i32* %t15
  %t284 = icmp ne i32 %t283, 0
  %t285 = icmp eq i1 %t284, 0
  store i1 %t285, i1* %t12
  br label %hmir_normalized_54
hmir_normalized_54:
  %t286 = load i1, i1* %t12
  store i1 %t286, i1* %t11
  br i1 %t286, label %hmir_normalized_55, label %hmir_normalized_56
hmir_normalized_55:
  %t287 = load i64, i64* %t13
  %t288 = icmp ne i64 %t287, 0
  store i1 %t288, i1* %t11
  br label %hmir_normalized_56
hmir_normalized_56:
  %t289 = load i1, i1* %t11
  store i1 %t289, i1* %t10
  br i1 %t289, label %hmir_normalized_57, label %hmir_normalized_58
hmir_normalized_57:
  %t290 = load i64, i64* %t14
  %t291 = icmp uge i64 %t290, 16
  store i1 %t291, i1* %t10
  br label %hmir_normalized_58
hmir_normalized_58:
  %t292 = load i1, i1* %t10
  store i1 %t292, i1* %t9
  br i1 %t292, label %hmir_normalized_59, label %hmir_normalized_60
hmir_normalized_59:
  %t293 = load i64, i64* %t13
  %t294 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t293)
  %t295 = icmp eq i64 %t294, 1
  store i1 %t295, i1* %t9
  br label %hmir_normalized_60
hmir_normalized_60:
  %t296 = load i1, i1* %t9
  store i1 %t296, i1* %t8
  br i1 %t296, label %hmir_normalized_61, label %hmir_normalized_62
hmir_normalized_61:
  %t297 = load i64, i64* %t13
  %t298 = call i64 @__hmje_checked_mul_u64(i64 8, i64 1)
  %t299 = add i64 %t297, %t298
  %t300 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t299)
  %t301 = icmp ne i64 %t300, 0
  store i1 %t301, i1* %t8
  br label %hmir_normalized_62
hmir_normalized_62:
  %t302 = load i1, i1* %t8
  br i1 %t302, label %hmir_normalized_63, label %hmir_normalized_83
hmir_normalized_63:
  %t303 = load i64, i64* %t39
  %t304 = add i64 %t303, 72
  %t305 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t304)
  %t306 = load i64, i64* %t40
  %t307 = add i64 %t306, 120
  %t308 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t307)
  %t309 = icmp eq i64 %t305, %t308
  store i1 %t309, i1* %t7
  br i1 %t309, label %hmir_normalized_64, label %hmir_normalized_65
hmir_normalized_64:
  %t310 = load i64, i64* %t39
  %t311 = add i64 %t310, 64
  %t312 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t311)
  %t313 = icmp ne i64 %t312, 0
  store i1 %t313, i1* %t7
  br label %hmir_normalized_65
hmir_normalized_65:
  %t314 = load i1, i1* %t7
  br i1 %t314, label %hmir_normalized_66, label %hmir_normalized_71
hmir_normalized_66:
  %t315 = load i64, i64* %t40
  %t316 = add i64 %t315, 96
  %t317 = load i64, i64* %t39
  %t318 = add i64 %t317, 64
  %t319 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t318)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t316, i64 %t319)
  %t320 = load i64, i64* %t40
  %t321 = add i64 %t320, 112
  %t322 = load i64, i64* %t40
  %t323 = add i64 %t322, 112
  %t324 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t323)
  %t325 = call i32 @__hmje_checked_add_u32(i32 %t324, i32 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t321, i32 %t325)
  %t326 = load i64, i64* %t40
  %t327 = add i64 %t326, 112
  %t328 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t327)
  %t329 = icmp eq i32 %t328, 1
  br i1 %t329, label %hmir_normalized_67, label %hmir_normalized_68
hmir_normalized_67:
  %t330 = load i64, i64* %t40
  %t331 = add i64 %t330, 104
  %t332 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t331)
  call void @free(i64 %t332)
  %t333 = load i64, i64* %t40
  %t334 = add i64 %t333, 104
  %t335 = load i64, i64* %t39
  %t336 = add i64 %t335, 96
  %t337 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t336)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t334, i64 %t337)
  %t338 = load i64, i64* %t39
  %t339 = add i64 %t338, 96
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t339, i64 0)
  br label %hmir_normalized_68
hmir_normalized_68:
  %t340 = load i64, i64* %t39
  %t341 = add i64 %t340, 48
  %t342 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t341)
  %t343 = icmp ne i32 %t342, 0
  br i1 %t343, label %hmir_normalized_69, label %hmir_normalized_70
hmir_normalized_69:
  %t344 = load i64, i64* %t40
  %t345 = add i64 %t344, 88
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t345, i32 1)
  br label %hmir_normalized_70
hmir_normalized_70:
  br label %hmir_normalized_82
hmir_normalized_71:
  %t346 = load i64, i64* %t39
  %t347 = add i64 %t346, 64
  %t348 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t347)
  %t349 = load i64, i64* %t40
  %t350 = add i64 %t349, 96
  %t351 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t350)
  %t352 = icmp eq i64 %t348, %t351
  store i1 %t352, i1* %t6
  br i1 %t352, label %hmir_normalized_72, label %hmir_normalized_75
hmir_normalized_72:
  %t353 = load i64, i64* %t39
  %t354 = add i64 %t353, 72
  %t355 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t354)
  %t356 = load i64, i64* %t40
  %t357 = add i64 %t356, 128
  %t358 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t357)
  %t359 = icmp eq i64 %t355, %t358
  store i1 %t359, i1* %t5
  br i1 %t359, label %hmir_normalized_74, label %hmir_normalized_73
hmir_normalized_73:
  %t360 = load i64, i64* %t39
  %t361 = add i64 %t360, 72
  %t362 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t361)
  %t363 = load i64, i64* %t40
  %t364 = add i64 %t363, 136
  %t365 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t364)
  %t366 = icmp eq i64 %t362, %t365
  store i1 %t366, i1* %t5
  br label %hmir_normalized_74
hmir_normalized_74:
  %t367 = load i1, i1* %t5
  store i1 %t367, i1* %t6
  br label %hmir_normalized_75
hmir_normalized_75:
  %t368 = load i1, i1* %t6
  br i1 %t368, label %hmir_normalized_76, label %hmir_normalized_81
hmir_normalized_76:
  %t369 = load i64, i64* %t40
  %t370 = add i64 %t369, 112
  %t371 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t370)
  %t372 = icmp ugt i32 %t371, 0
  br i1 %t372, label %hmir_normalized_77, label %hmir_normalized_78
hmir_normalized_77:
  %t373 = load i64, i64* %t40
  %t374 = add i64 %t373, 112
  %t375 = load i64, i64* %t40
  %t376 = add i64 %t375, 112
  %t377 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t376)
  %t378 = call i32 @__hmje_checked_sub_u32(i32 %t377, i32 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t374, i32 %t378)
  br label %hmir_normalized_78
hmir_normalized_78:
  %t379 = load i64, i64* %t40
  %t380 = add i64 %t379, 112
  %t381 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t380)
  %t382 = icmp eq i32 %t381, 0
  br i1 %t382, label %hmir_normalized_79, label %hmir_normalized_80
hmir_normalized_79:
  %t383 = load i64, i64* %t40
  %t384 = add i64 %t383, 96
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t384, i64 0)
  %t385 = load i64, i64* %t40
  %t386 = add i64 %t385, 104
  %t387 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t386)
  call void @free(i64 %t387)
  %t388 = load i64, i64* %t40
  %t389 = add i64 %t388, 104
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t389, i64 0)
  %t390 = load i64, i64* %t40
  %t391 = add i64 %t390, 88
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t391, i32 0)
  br label %hmir_normalized_80
hmir_normalized_80:
  br label %hmir_normalized_81
hmir_normalized_81:
  br label %hmir_normalized_82
hmir_normalized_82:
  br label %hmir_normalized_83
hmir_normalized_83:
  %t392 = load i64, i64* %t40
  %t393 = add i64 %t392, 48
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t393, i64 0)
  %t394 = load i64, i64* %t40
  %t395 = add i64 %t394, 24
  call void @hmje_async_plat_cond_signal(i64 %t395)
  %t396 = load i64, i64* %t40
  %t397 = add i64 %t396, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t397)
  %t398 = load i64, i64* %t39
  %t399 = add i64 %t398, 96
  %t400 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t399)
  call void @free(i64 %t400)
  %t401 = call i64 @hmje_async_plat_malloc(i64 16)
  store i64 %t401, i64* %t4
  %t402 = load i32, i32* %t15
  %t403 = icmp ne i32 %t402, 0
  store i1 %t403, i1* %t3
  br i1 %t403, label %hmir_normalized_85, label %hmir_normalized_84
hmir_normalized_84:
  %t404 = load i64, i64* %t4
  %t405 = icmp eq i64 %t404, 0
  store i1 %t405, i1* %t3
  br label %hmir_normalized_85
hmir_normalized_85:
  %t406 = load i1, i1* %t3
  store i1 %t406, i1* %t2
  br i1 %t406, label %hmir_normalized_89, label %hmir_normalized_86
hmir_normalized_86:
  %t407 = load i64, i64* %t13
  %t408 = icmp eq i64 %t407, 0
  store i1 %t408, i1* %t1
  br i1 %t408, label %hmir_normalized_87, label %hmir_normalized_88
hmir_normalized_87:
  %t409 = load i64, i64* %t14
  %t410 = icmp ne i64 %t409, 0
  store i1 %t410, i1* %t1
  br label %hmir_normalized_88
hmir_normalized_88:
  %t411 = load i1, i1* %t1
  store i1 %t411, i1* %t2
  br label %hmir_normalized_89
hmir_normalized_89:
  %t412 = load i1, i1* %t2
  br i1 %t412, label %hmir_normalized_90, label %hmir_normalized_94
hmir_normalized_90:
  %t413 = load i64, i64* %t13
  call void @free(i64 %t413)
  %t414 = load i64, i64* %t4
  call void @free(i64 %t414)
  store i32 0, i32* %t0
  %t415 = load i32, i32* %t15
  %t416 = icmp ne i32 %t415, 0
  br i1 %t416, label %hmir_normalized_91, label %hmir_normalized_92
hmir_normalized_91:
  store i32 125, i32* %t0
  br label %hmir_normalized_93
hmir_normalized_92:
  store i32 12, i32* %t0
  br label %hmir_normalized_93
hmir_normalized_93:
  %t417 = load i64, i64* %t39
  %t418 = add i64 %t417, 32
  %t419 = load i32, i32* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t418, i32 %t419)
  br label %hmir_normalized_95
hmir_normalized_94:
  %t420 = load i64, i64* %t4
  %t421 = add i64 %t420, 0
  %t422 = load i64, i64* %t13
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t421, i64 %t422)
  %t423 = load i64, i64* %t4
  %t424 = add i64 %t423, 8
  %t425 = load i64, i64* %t14
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t424, i64 %t425)
  %t426 = load i64, i64* %t39
  %t427 = add i64 %t426, 24
  %t428 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t427, i64 %t428)
  br label %hmir_normalized_95
hmir_normalized_95:
  %t429 = load i64, i64* %t39
  %t430 = add i64 %t429, 16
  %t431 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t430)
  %t432 = icmp ne i64 %t431, 0
  br i1 %t432, label %hmir_normalized_96, label %hmir_normalized_97
hmir_normalized_96:
  %t433 = load i64, i64* %t39
  %t434 = add i64 %t433, 16
  %t435 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t434)
  %t436 = load i64, i64* %t39
  %t437 = add i64 %t436, 32
  %t438 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t437)
  %t439 = load i64, i64* %t39
  %t440 = add i64 %t439, 24
  %t441 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t440)
  %t442 = ptrtoint void (i64)* @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_s_u_l_t___f_r_e_e__u_6_4 to i64
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___o_w_n_e_d___u_6_4__u_6_4_i_3_2_u_6_4_a_d_d_r_e_s_s(i64 %t435, i32 %t438, i64 %t441, i64 %t442)
  %t443 = load i64, i64* %t39
  call void @free(i64 %t443)
  br label %hmir_normalized_98
hmir_normalized_97:
  %t444 = load i64, i64* %t40
  %t445 = add i64 %t444, 16
  call void @hmje_async_plat_mutex_lock(i64 %t445)
  %t446 = load i64, i64* %t39
  %t447 = add i64 %t446, 40
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t447, i32 1)
  %t448 = load i64, i64* %t39
  %t449 = add i64 %t448, 104
  call void @hmje_async_plat_cond_signal(i64 %t449)
  %t450 = load i64, i64* %t40
  %t451 = add i64 %t450, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t451)
  br label %hmir_normalized_98
hmir_normalized_98:
  br label %hmir_normalized_0
hmir_normalized_99:
  ret i64 0
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___c_r_e_a_t_e__u_6_4_a_d_d_r_e_s_s(i64 %s_t_a_t_e, i64 %c_a_l_l_b_a_c_k) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %s_t_a_t_e, i64* %t3
  store i64 %c_a_l_l_b_a_c_k, i64* %t2
  %t4 = load i64, i64* %t2
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t6 = call i64 @hmje_async_plat_calloc(i64 1, i64 160)
  store i64 %t6, i64* %t1
  %t7 = load i64, i64* %t1
  %t8 = icmp eq i64 %t7, 0
  br i1 %t8, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 0
hmir_normalized_3:
  %t9 = load i64, i64* %t1
  %t10 = add i64 %t9, 64
  %t11 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t10, i64 %t11)
  %t12 = load i64, i64* %t1
  %t13 = add i64 %t12, 56
  %t14 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t13, i64 %t14)
  %t15 = load i64, i64* %t1
  %t16 = add i64 %t15, 16
  %t17 = call i32 @hmje_async_plat_mutex_init(i64 %t16, i64 0)
  %t18 = icmp ne i32 %t17, 0
  br i1 %t18, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t19 = load i64, i64* %t1
  call void @free(i64 %t19)
  ret i64 0
hmir_normalized_5:
  %t20 = load i64, i64* %t1
  %t21 = add i64 %t20, 24
  %t22 = call i32 @hmje_async_plat_condition_init(i64 %t21)
  %t23 = icmp ne i32 %t22, 0
  br i1 %t23, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t24 = load i64, i64* %t1
  %t25 = add i64 %t24, 16
  %t26 = call i32 @hmje_async_plat_mutex_destroy(i64 %t25)
  %t27 = load i64, i64* %t1
  call void @free(i64 %t27)
  ret i64 0
hmir_normalized_7:
  %t28 = load i64, i64* %t1
  %t29 = add i64 %t28, 8
  %t30 = ptrtoint i64 (i64)* @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___r_u_n__a_d_d_r_e_s_s to i64
  %t31 = load i64, i64* %t1
  %t32 = call i32 @hmje_async_plat_create(i64 %t29, i64 0, i64 %t30, i64 %t31)
  %t33 = icmp ne i32 %t32, 0
  br i1 %t33, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t34 = load i64, i64* %t1
  %t35 = add i64 %t34, 24
  %t36 = call i32 @hmje_async_plat_cond_destroy(i64 %t35)
  %t37 = load i64, i64* %t1
  %t38 = add i64 %t37, 16
  %t39 = call i32 @hmje_async_plat_mutex_destroy(i64 %t38)
  %t40 = load i64, i64* %t1
  call void @free(i64 %t40)
  ret i64 0
hmir_normalized_9:
  %t41 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t41)
  %t42 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___n_e_x_t___i_d_e_n_t_i_f_i_e_r
  store i64 %t42, i64* %t0
  %t43 = load i64, i64* %t0
  %t44 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t43)
  store i64 %t44, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___n_e_x_t___i_d_e_n_t_i_f_i_e_r
  %t45 = load i64, i64* %t1
  %t46 = add i64 %t45, 0
  %t47 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t46, i64 %t47)
  %t48 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___n_e_x_t___i_d_e_n_t_i_f_i_e_r
  %t49 = icmp eq i64 %t48, 0
  br i1 %t49, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  call void @abort()
  br label %hmir_normalized_11
hmir_normalized_11:
  %t50 = load i64, i64* %t1
  %t51 = add i64 %t50, 152
  %t52 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___w_o_r_k_e_r_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t51, i64 %t52)
  %t53 = load i64, i64* %t1
  store i64 %t53, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___w_o_r_k_e_r_s
  %t54 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t54)
  %t55 = load i64, i64* %t1
  %t56 = add i64 %t55, 0
  %t57 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t56)
  ret i64 %t57
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___c_r_e_a_t_e___t_r_a_n_s_a_c_t_i_o_n_a_l__u_6_4_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %s_t_a_t_e, i64 %c_a_l_l_b_a_c_k, i64 %b_e_g_i_n___o_p_c_o_d_e, i64 %c_o_m_m_i_t___o_p_c_o_d_e, i64 %r_o_l_l_b_a_c_k___o_p_c_o_d_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i1
  %t6 = alloca i1
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  store i64 %s_t_a_t_e, i64* %t11
  store i64 %c_a_l_l_b_a_c_k, i64* %t10
  store i64 %b_e_g_i_n___o_p_c_o_d_e, i64* %t9
  store i64 %c_o_m_m_i_t___o_p_c_o_d_e, i64* %t8
  store i64 %r_o_l_l_b_a_c_k___o_p_c_o_d_e, i64* %t7
  %t12 = load i64, i64* %t9
  %t13 = icmp eq i64 %t12, 0
  store i1 %t13, i1* %t6
  br i1 %t13, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t14 = load i64, i64* %t8
  %t15 = icmp eq i64 %t14, 0
  store i1 %t15, i1* %t6
  br label %hmir_normalized_1
hmir_normalized_1:
  %t16 = load i1, i1* %t6
  store i1 %t16, i1* %t5
  br i1 %t16, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t17 = load i64, i64* %t7
  %t18 = icmp eq i64 %t17, 0
  store i1 %t18, i1* %t5
  br label %hmir_normalized_3
hmir_normalized_3:
  %t19 = load i1, i1* %t5
  store i1 %t19, i1* %t4
  br i1 %t19, label %hmir_normalized_5, label %hmir_normalized_4
hmir_normalized_4:
  %t20 = load i64, i64* %t9
  %t21 = load i64, i64* %t8
  %t22 = icmp eq i64 %t20, %t21
  store i1 %t22, i1* %t4
  br label %hmir_normalized_5
hmir_normalized_5:
  %t23 = load i1, i1* %t4
  store i1 %t23, i1* %t3
  br i1 %t23, label %hmir_normalized_7, label %hmir_normalized_6
hmir_normalized_6:
  %t24 = load i64, i64* %t9
  %t25 = load i64, i64* %t7
  %t26 = icmp eq i64 %t24, %t25
  store i1 %t26, i1* %t3
  br label %hmir_normalized_7
hmir_normalized_7:
  %t27 = load i1, i1* %t3
  store i1 %t27, i1* %t2
  br i1 %t27, label %hmir_normalized_9, label %hmir_normalized_8
hmir_normalized_8:
  %t28 = load i64, i64* %t8
  %t29 = load i64, i64* %t7
  %t30 = icmp eq i64 %t28, %t29
  store i1 %t30, i1* %t2
  br label %hmir_normalized_9
hmir_normalized_9:
  %t31 = load i1, i1* %t2
  br i1 %t31, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  ret i64 0
hmir_normalized_11:
  %t32 = load i64, i64* %t11
  %t33 = load i64, i64* %t10
  %t34 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___c_r_e_a_t_e__u_6_4_a_d_d_r_e_s_s(i64 %t32, i64 %t33)
  store i64 %t34, i64* %t1
  %t35 = load i64, i64* %t1
  %t36 = icmp ne i64 %t35, 0
  br i1 %t36, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t37 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t37)
  %t38 = load i64, i64* %t1
  %t39 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_i_n_d___w_o_r_k_e_r___l_o_c_k_e_d__u_6_4(i64 %t38)
  store i64 %t39, i64* %t0
  %t40 = load i64, i64* %t0
  %t41 = add i64 %t40, 16
  call void @hmje_async_plat_mutex_lock(i64 %t41)
  %t42 = load i64, i64* %t0
  %t43 = add i64 %t42, 120
  %t44 = load i64, i64* %t9
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t43, i64 %t44)
  %t45 = load i64, i64* %t0
  %t46 = add i64 %t45, 128
  %t47 = load i64, i64* %t8
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t46, i64 %t47)
  %t48 = load i64, i64* %t0
  %t49 = add i64 %t48, 136
  %t50 = load i64, i64* %t7
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t49, i64 %t50)
  %t51 = load i64, i64* %t0
  %t52 = add i64 %t51, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t52)
  %t53 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t53)
  br label %hmir_normalized_13
hmir_normalized_13:
  %t54 = load i64, i64* %t1
  ret i64 %t54
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___e_n_q_u_e_u_e__u_6_4_u_6_4_u_6_4_u_6_4_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %h_a_n_d_l_e, i64 %r_e_q_u_e_s_t, i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64 %t_o_k_e_n, i64 %o_u_t___j_o_b, i64 %o_u_t___w_o_r_k_e_r) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i1
  %t7 = alloca i1
  %t8 = alloca i1
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t14
  store i64 %r_e_q_u_e_s_t, i64* %t13
  store i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64* %t12
  store i64 %t_o_k_e_n, i64* %t11
  store i64 %o_u_t___j_o_b, i64* %t10
  store i64 %o_u_t___w_o_r_k_e_r, i64* %t9
  %t15 = load i64, i64* %t14
  %t16 = icmp eq i64 %t15, 0
  store i1 %t16, i1* %t8
  br i1 %t16, label %hmir_normalized_3, label %hmir_normalized_0
hmir_normalized_0:
  %t17 = load i64, i64* %t13
  %t18 = icmp eq i64 %t17, 0
  store i1 %t18, i1* %t7
  br i1 %t18, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t19 = load i64, i64* %t12
  %t20 = icmp ne i64 %t19, 0
  store i1 %t20, i1* %t7
  br label %hmir_normalized_2
hmir_normalized_2:
  %t21 = load i1, i1* %t7
  store i1 %t21, i1* %t8
  br label %hmir_normalized_3
hmir_normalized_3:
  %t22 = load i1, i1* %t8
  store i1 %t22, i1* %t6
  br i1 %t22, label %hmir_normalized_5, label %hmir_normalized_4
hmir_normalized_4:
  %t23 = load i64, i64* %t12
  %t24 = icmp ugt i64 %t23, -1
  store i1 %t24, i1* %t6
  br label %hmir_normalized_5
hmir_normalized_5:
  %t25 = load i1, i1* %t6
  br i1 %t25, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i32 22
hmir_normalized_7:
  %t26 = call i64 @hmje_async_plat_calloc(i64 1, i64 120)
  store i64 %t26, i64* %t5
  %t27 = load i64, i64* %t5
  %t28 = icmp eq i64 %t27, 0
  br i1 %t28, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  ret i32 12
hmir_normalized_9:
  %t29 = load i64, i64* %t12
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %hmir_normalized_10, label %hmir_normalized_13
hmir_normalized_10:
  %t31 = load i64, i64* %t5
  %t32 = add i64 %t31, 0
  %t33 = load i64, i64* %t12
  %t34 = call i64 @hmje_async_plat_malloc(i64 %t33)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t32, i64 %t34)
  %t35 = load i64, i64* %t5
  %t36 = add i64 %t35, 0
  %t37 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t36)
  %t38 = icmp eq i64 %t37, 0
  br i1 %t38, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t39 = load i64, i64* %t5
  call void @free(i64 %t39)
  ret i32 12
hmir_normalized_12:
  %t40 = load i64, i64* %t5
  %t41 = add i64 %t40, 0
  %t42 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t41)
  %t43 = load i64, i64* %t13
  %t44 = load i64, i64* %t12
  %t45 = call i64 @memcpy(i64 %t42, i64 %t43, i64 %t44)
  br label %hmir_normalized_13
hmir_normalized_13:
  %t46 = load i64, i64* %t5
  %t47 = add i64 %t46, 8
  %t48 = load i64, i64* %t12
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t47, i64 %t48)
  %t49 = load i64, i64* %t5
  %t50 = add i64 %t49, 16
  %t51 = load i64, i64* %t11
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t50, i64 %t51)
  store i64 0, i64* %t4
  %t52 = call i64 @hmje_async_plat_tls_get(i64 0)
  %t53 = icmp eq i64 %t52, 0
  br i1 %t53, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  store i64 0, i64* %t4
  br label %hmir_normalized_16
hmir_normalized_15:
  %t54 = call i64 @hmje_async_plat_tls_get(i64 0)
  %t55 = add i64 %t54, 0
  %t56 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t55)
  store i64 %t56, i64* %t4
  br label %hmir_normalized_16
hmir_normalized_16:
  %t57 = load i64, i64* %t5
  %t58 = add i64 %t57, 64
  %t59 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t58, i64 %t59)
  %t60 = load i64, i64* %t5
  %t61 = add i64 %t60, 80
  %t62 = call i64 @hmje_async_plat_db_milliseconds()
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t61, i64 %t62)
  %t63 = load i64, i64* %t11
  %t64 = icmp eq i64 %t63, 0
  store i1 %t64, i1* %t3
  br i1 %t64, label %hmir_normalized_17, label %hmir_normalized_18
hmir_normalized_17:
  %t65 = load i64, i64* %t5
  %t66 = add i64 %t65, 104
  %t67 = call i32 @hmje_async_plat_cond_init(i64 %t66, i64 0)
  %t68 = icmp ne i32 %t67, 0
  store i1 %t68, i1* %t3
  br label %hmir_normalized_18
hmir_normalized_18:
  %t69 = load i1, i1* %t3
  br i1 %t69, label %hmir_normalized_19, label %hmir_normalized_20
hmir_normalized_19:
  %t70 = load i64, i64* %t5
  %t71 = add i64 %t70, 0
  %t72 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t71)
  call void @free(i64 %t72)
  %t73 = load i64, i64* %t5
  %t74 = add i64 %t73, 96
  %t75 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t74)
  call void @free(i64 %t75)
  %t76 = load i64, i64* %t5
  call void @free(i64 %t76)
  ret i32 12
hmir_normalized_20:
  %t77 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t77)
  %t78 = load i64, i64* %t14
  %t79 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_i_n_d___w_o_r_k_e_r___l_o_c_k_e_d__u_6_4(i64 %t78)
  store i64 %t79, i64* %t2
  %t80 = load i64, i64* %t2
  %t81 = icmp eq i64 %t80, 0
  br i1 %t81, label %hmir_normalized_21, label %hmir_normalized_24
hmir_normalized_21:
  %t82 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t82)
  %t83 = load i64, i64* %t11
  %t84 = icmp eq i64 %t83, 0
  br i1 %t84, label %hmir_normalized_22, label %hmir_normalized_23
hmir_normalized_22:
  %t85 = load i64, i64* %t5
  %t86 = add i64 %t85, 104
  %t87 = call i32 @hmje_async_plat_cond_destroy(i64 %t86)
  br label %hmir_normalized_23
hmir_normalized_23:
  %t88 = load i64, i64* %t5
  %t89 = add i64 %t88, 0
  %t90 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t89)
  call void @free(i64 %t90)
  %t91 = load i64, i64* %t5
  call void @free(i64 %t91)
  ret i32 9
hmir_normalized_24:
  %t92 = load i64, i64* %t2
  %t93 = add i64 %t92, 16
  call void @hmje_async_plat_mutex_lock(i64 %t93)
  %t94 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t94)
  %t95 = load i64, i64* %t2
  %t96 = add i64 %t95, 72
  %t97 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t96)
  %t98 = icmp ne i32 %t97, 0
  br i1 %t98, label %hmir_normalized_25, label %hmir_normalized_28
hmir_normalized_25:
  %t99 = load i64, i64* %t2
  %t100 = add i64 %t99, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t100)
  %t101 = load i64, i64* %t11
  %t102 = icmp eq i64 %t101, 0
  br i1 %t102, label %hmir_normalized_26, label %hmir_normalized_27
hmir_normalized_26:
  %t103 = load i64, i64* %t5
  %t104 = add i64 %t103, 104
  %t105 = call i32 @hmje_async_plat_cond_destroy(i64 %t104)
  br label %hmir_normalized_27
hmir_normalized_27:
  %t106 = load i64, i64* %t5
  %t107 = add i64 %t106, 0
  %t108 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t107)
  call void @free(i64 %t108)
  %t109 = load i64, i64* %t5
  %t110 = add i64 %t109, 96
  %t111 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t110)
  call void @free(i64 %t111)
  %t112 = load i64, i64* %t5
  call void @free(i64 %t112)
  ret i32 125
hmir_normalized_28:
  %t113 = load i64, i64* %t2
  %t114 = add i64 %t113, 120
  %t115 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t114)
  %t116 = icmp ne i64 %t115, 0
  store i1 %t116, i1* %t1
  br i1 %t116, label %hmir_normalized_29, label %hmir_normalized_30
hmir_normalized_29:
  %t117 = load i64, i64* %t12
  %t118 = icmp uge i64 %t117, 16
  store i1 %t118, i1* %t1
  br label %hmir_normalized_30
hmir_normalized_30:
  %t119 = load i1, i1* %t1
  store i1 %t119, i1* %t0
  br i1 %t119, label %hmir_normalized_31, label %hmir_normalized_32
hmir_normalized_31:
  %t120 = load i64, i64* %t5
  %t121 = add i64 %t120, 0
  %t122 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t121)
  %t123 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t122)
  %t124 = icmp eq i64 %t123, 1
  store i1 %t124, i1* %t0
  br label %hmir_normalized_32
hmir_normalized_32:
  %t125 = load i1, i1* %t0
  br i1 %t125, label %hmir_normalized_33, label %hmir_normalized_34
hmir_normalized_33:
  %t126 = load i64, i64* %t5
  %t127 = add i64 %t126, 72
  %t128 = load i64, i64* %t5
  %t129 = add i64 %t128, 0
  %t130 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t129)
  %t131 = call i64 @__hmje_checked_mul_u64(i64 8, i64 1)
  %t132 = add i64 %t130, %t131
  %t133 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_a_d___u_6_4__a_d_d_r_e_s_s(i64 %t132)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t127, i64 %t133)
  br label %hmir_normalized_34
hmir_normalized_34:
  %t134 = load i64, i64* %t5
  %t135 = add i64 %t134, 72
  %t136 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t135)
  %t137 = load i64, i64* %t2
  %t138 = add i64 %t137, 120
  %t139 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t138)
  %t140 = icmp eq i64 %t136, %t139
  br i1 %t140, label %hmir_normalized_35, label %hmir_normalized_36
hmir_normalized_35:
  %t141 = load i64, i64* %t5
  %t142 = add i64 %t141, 96
  %t143 = load i64, i64* %t5
  %t144 = add i64 %t143, 0
  %t145 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t144)
  %t146 = load i64, i64* %t5
  %t147 = add i64 %t146, 8
  %t148 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t147)
  %t149 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_q_u_e_s_t___l_o_c_a_t_i_o_n__a_d_d_r_e_s_s_u_6_4(i64 %t145, i64 %t148)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t142, i64 %t149)
  br label %hmir_normalized_36
hmir_normalized_36:
  %t150 = load i64, i64* %t2
  %t151 = add i64 %t150, 40
  %t152 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t151)
  %t153 = icmp eq i64 %t152, 0
  br i1 %t153, label %hmir_normalized_37, label %hmir_normalized_38
hmir_normalized_37:
  %t154 = load i64, i64* %t2
  %t155 = add i64 %t154, 32
  %t156 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t155, i64 %t156)
  br label %hmir_normalized_39
hmir_normalized_38:
  %t157 = load i64, i64* %t2
  %t158 = add i64 %t157, 40
  %t159 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t158)
  %t160 = add i64 %t159, 112
  %t161 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t160, i64 %t161)
  br label %hmir_normalized_39
hmir_normalized_39:
  %t162 = load i64, i64* %t2
  %t163 = add i64 %t162, 40
  %t164 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t163, i64 %t164)
  %t165 = load i64, i64* %t11
  %t166 = icmp eq i64 %t165, 0
  br i1 %t166, label %hmir_normalized_40, label %hmir_normalized_41
hmir_normalized_40:
  %t167 = load i64, i64* %t2
  %t168 = add i64 %t167, 80
  %t169 = load i64, i64* %t2
  %t170 = add i64 %t169, 80
  %t171 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t170)
  %t172 = call i32 @__hmje_checked_add_u32(i32 %t171, i32 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t168, i32 %t172)
  br label %hmir_normalized_41
hmir_normalized_41:
  %t173 = load i64, i64* %t2
  %t174 = add i64 %t173, 24
  call void @hmje_async_plat_cond_signal(i64 %t174)
  %t175 = load i64, i64* %t2
  %t176 = add i64 %t175, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t176)
  %t177 = load i64, i64* %t10
  %t178 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t177, i64 %t178)
  %t179 = load i64, i64* %t9
  %t180 = icmp ne i64 %t179, 0
  br i1 %t180, label %hmir_normalized_42, label %hmir_normalized_43
hmir_normalized_42:
  %t181 = load i64, i64* %t9
  %t182 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t181, i64 %t182)
  br label %hmir_normalized_43
hmir_normalized_43:
  ret i32 0
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___s_u_b_m_i_t__u_6_4_u_6_4_u_6_4_u_6_4(i64 %w_o_r_k_e_r, i64 %r_e_q_u_e_s_t, i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %w_o_r_k_e_r, i64* %t4
  store i64 %r_e_q_u_e_s_t, i64* %t3
  store i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64* %t2
  store i64 %t_o_k_e_n, i64* %t1
  %t5 = load i64, i64* %t1
  %t6 = icmp eq i64 %t5, 0
  br i1 %t6, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i32 22
hmir_normalized_1:
  store i64 0, i64* %t0
  %t7 = load i64, i64* %t4
  %t8 = load i64, i64* %t3
  %t9 = load i64, i64* %t2
  %t10 = load i64, i64* %t1
  %t11 = ptrtoint i64* %t0 to i64
  %t12 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___e_n_q_u_e_u_e__u_6_4_u_6_4_u_6_4_u_6_4_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t7, i64 %t8, i64 %t9, i64 %t10, i64 %t11, i64 0)
  ret i32 %t12
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___e_x_e_c_u_t_e__u_6_4_u_6_4_u_6_4_u_6_4(i64 %w_o_r_k_e_r, i64 %r_e_q_u_e_s_t, i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %w_o_r_k_e_r, i64* %t4
  store i64 %r_e_q_u_e_s_t, i64* %t3
  store i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64* %t2
  store i64 %t_o_k_e_n, i64* %t1
  %t5 = load i64, i64* %t4
  %t6 = load i64, i64* %t3
  %t7 = load i64, i64* %t2
  %t8 = load i64, i64* %t1
  %t9 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___s_u_b_m_i_t__u_6_4_u_6_4_u_6_4_u_6_4(i64 %t5, i64 %t6, i64 %t7, i64 %t8)
  store i32 %t9, i32* %t0
  %t10 = load i32, i32* %t0
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t12 = load i64, i64* %t1
  %t13 = load i32, i32* %t0
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___u_6_4__u_6_4_i_3_2_u_6_4(i64 %t12, i32 %t13, i64 0)
  br label %hmir_normalized_1
hmir_normalized_1:
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___s_u_b_m_i_t___s_y_n_c__u_6_4_u_6_4_u_6_4_u_6_4(i64 %w_o_r_k_e_r, i64 %r_e_q_u_e_s_t, i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64 %r_e_s_u_l_t___a_d_d_r_e_s_s) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  store i64 %w_o_r_k_e_r, i64* %t7
  store i64 %r_e_q_u_e_s_t, i64* %t6
  store i64 %r_e_q_u_e_s_t___l_e_n_g_t_h, i64* %t5
  store i64 %r_e_s_u_l_t___a_d_d_r_e_s_s, i64* %t4
  %t8 = load i64, i64* %t4
  %t9 = icmp eq i64 %t8, 0
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i32 22
hmir_normalized_1:
  %t10 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t10, i64 0)
  %t11 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t11)
  %t12 = load i64, i64* %t7
  %t13 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_i_n_d___w_o_r_k_e_r___l_o_c_k_e_d__u_6_4(i64 %t12)
  store i64 %t13, i64* %t3
  %t14 = load i64, i64* %t3
  %t15 = icmp ne i64 %t14, 0
  store i1 %t15, i1* %t2
  br i1 %t15, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t16 = call i64 @hmje_async_plat_self()
  %t17 = load i64, i64* %t3
  %t18 = add i64 %t17, 8
  %t19 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t18)
  %t20 = call i32 @hmje_async_plat_equal(i64 %t16, i64 %t19)
  %t21 = icmp ne i32 %t20, 0
  store i1 %t21, i1* %t2
  br label %hmir_normalized_3
hmir_normalized_3:
  %t22 = load i1, i1* %t2
  br i1 %t22, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t23 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t23)
  ret i32 35
hmir_normalized_5:
  %t24 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t24)
  store i64 0, i64* %t1
  %t25 = load i64, i64* %t7
  %t26 = load i64, i64* %t6
  %t27 = load i64, i64* %t5
  %t28 = ptrtoint i64* %t1 to i64
  %t29 = ptrtoint i64* %t3 to i64
  %t30 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___e_n_q_u_e_u_e__u_6_4_u_6_4_u_6_4_u_6_4_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t25, i64 %t26, i64 %t27, i64 0, i64 %t28, i64 %t29)
  store i32 %t30, i32* %t0
  %t31 = load i32, i32* %t0
  %t32 = icmp ne i32 %t31, 0
  br i1 %t32, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t33 = load i32, i32* %t0
  ret i32 %t33
hmir_normalized_7:
  %t34 = load i64, i64* %t3
  %t35 = add i64 %t34, 16
  call void @hmje_async_plat_mutex_lock(i64 %t35)
  br label %hmir_normalized_8
hmir_normalized_8:
  %t36 = load i64, i64* %t1
  %t37 = add i64 %t36, 40
  %t38 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t37)
  %t39 = icmp ne i32 %t38, 0
  %t40 = icmp eq i1 %t39, 0
  br i1 %t40, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t41 = load i64, i64* %t1
  %t42 = add i64 %t41, 104
  %t43 = load i64, i64* %t3
  %t44 = add i64 %t43, 16
  %t45 = call i32 @hmje_async_plat_cond_wait(i64 %t42, i64 %t44)
  br label %hmir_normalized_8
hmir_normalized_10:
  %t46 = load i64, i64* %t3
  %t47 = add i64 %t46, 80
  %t48 = load i64, i64* %t3
  %t49 = add i64 %t48, 80
  %t50 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t49)
  %t51 = call i32 @__hmje_checked_sub_u32(i32 %t50, i32 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t47, i32 %t51)
  %t52 = load i64, i64* %t3
  %t53 = add i64 %t52, 24
  call void @hmje_async_plat_cond_signal(i64 %t53)
  %t54 = load i64, i64* %t3
  %t55 = add i64 %t54, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t55)
  %t56 = load i64, i64* %t4
  %t57 = load i64, i64* %t1
  %t58 = add i64 %t57, 24
  %t59 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t58)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t56, i64 %t59)
  %t60 = load i64, i64* %t1
  %t61 = add i64 %t60, 32
  %t62 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t61)
  store i32 %t62, i32* %t0
  %t63 = load i64, i64* %t1
  %t64 = add i64 %t63, 104
  %t65 = call i32 @hmje_async_plat_cond_destroy(i64 %t64)
  %t66 = load i64, i64* %t1
  call void @free(i64 %t66)
  %t67 = load i32, i32* %t0
  ret i32 %t67
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___d_e_s_t_r_o_y__u_6_4(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t4
  %t5 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t5)
  %t6 = load i64, i64* %t4
  %t7 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_i_n_d___w_o_r_k_e_r___l_o_c_k_e_d__u_6_4(i64 %t6)
  store i64 %t7, i64* %t3
  %t8 = load i64, i64* %t3
  %t9 = icmp eq i64 %t8, 0
  store i1 %t9, i1* %t2
  br i1 %t9, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t10 = call i64 @hmje_async_plat_self()
  %t11 = load i64, i64* %t3
  %t12 = add i64 %t11, 8
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t12)
  %t14 = call i32 @hmje_async_plat_equal(i64 %t10, i64 %t13)
  %t15 = icmp ne i32 %t14, 0
  store i1 %t15, i1* %t2
  br label %hmir_normalized_1
hmir_normalized_1:
  %t16 = load i1, i1* %t2
  br i1 %t16, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t17 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t17)
  ret void
hmir_normalized_3:
  %t18 = load i64, i64* %t3
  %t19 = add i64 %t18, 16
  call void @hmje_async_plat_mutex_lock(i64 %t19)
  %t20 = load i64, i64* %t3
  %t21 = add i64 %t20, 72
  %t22 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t21)
  %t23 = icmp ne i32 %t22, 0
  br i1 %t23, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t24 = load i64, i64* %t3
  %t25 = add i64 %t24, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t25)
  %t26 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t26)
  ret void
hmir_normalized_5:
  %t27 = load i64, i64* %t3
  %t28 = add i64 %t27, 72
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t28, i32 1)
  %t29 = load i64, i64* %t3
  %t30 = add i64 %t29, 24
  call void @hmje_async_plat_cond_signal(i64 %t30)
  %t31 = load i64, i64* %t3
  %t32 = add i64 %t31, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t32)
  %t33 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t33)
  %t34 = load i64, i64* %t3
  %t35 = add i64 %t34, 8
  %t36 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t35)
  %t37 = call i32 @hmje_async_plat_join(i64 %t36, i64 0)
  %t38 = load i64, i64* %t3
  %t39 = add i64 %t38, 16
  call void @hmje_async_plat_mutex_lock(i64 %t39)
  br label %hmir_normalized_6
hmir_normalized_6:
  %t40 = load i64, i64* %t3
  %t41 = add i64 %t40, 80
  %t42 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t41)
  %t43 = icmp ne i32 %t42, 0
  br i1 %t43, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t44 = load i64, i64* %t3
  %t45 = add i64 %t44, 24
  %t46 = load i64, i64* %t3
  %t47 = add i64 %t46, 16
  %t48 = call i32 @hmje_async_plat_cond_wait(i64 %t45, i64 %t47)
  br label %hmir_normalized_6
hmir_normalized_8:
  %t49 = load i64, i64* %t3
  %t50 = add i64 %t49, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t50)
  %t51 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_lock(i64 %t51)
  %t52 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_b___w_o_r_k_e_r_s to i64
  store i64 %t52, i64* %t1
  br label %hmir_normalized_9
hmir_normalized_9:
  %t53 = load i64, i64* %t1
  %t54 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t53)
  %t55 = icmp ne i64 %t54, 0
  store i1 %t55, i1* %t0
  br i1 %t55, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t56 = load i64, i64* %t1
  %t57 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t56)
  %t58 = load i64, i64* %t3
  %t59 = icmp ne i64 %t57, %t58
  store i1 %t59, i1* %t0
  br label %hmir_normalized_11
hmir_normalized_11:
  %t60 = load i1, i1* %t0
  br i1 %t60, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t61 = load i64, i64* %t1
  %t62 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t61)
  %t63 = add i64 %t62, 152
  store i64 %t63, i64* %t1
  br label %hmir_normalized_9
hmir_normalized_13:
  %t64 = load i64, i64* %t1
  %t65 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t64)
  %t66 = load i64, i64* %t3
  %t67 = icmp eq i64 %t65, %t66
  br i1 %t67, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t68 = load i64, i64* %t1
  %t69 = load i64, i64* %t3
  %t70 = add i64 %t69, 152
  %t71 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t70)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t68, i64 %t71)
  br label %hmir_normalized_15
hmir_normalized_15:
  %t72 = call i64 @hmje_async_plat_global_lock(i64 2)
  call void @hmje_async_plat_mutex_unlock(i64 %t72)
  %t73 = load i64, i64* %t3
  %t74 = add i64 %t73, 16
  call void @hmje_async_plat_mutex_lock(i64 %t74)
  %t75 = load i64, i64* %t3
  %t76 = add i64 %t75, 16
  call void @hmje_async_plat_mutex_unlock(i64 %t76)
  %t77 = load i64, i64* %t3
  %t78 = add i64 %t77, 24
  %t79 = call i32 @hmje_async_plat_cond_destroy(i64 %t78)
  %t80 = load i64, i64* %t3
  %t81 = add i64 %t80, 16
  %t82 = call i32 @hmje_async_plat_mutex_destroy(i64 %t81)
  %t83 = load i64, i64* %t3
  %t84 = add i64 %t83, 104
  %t85 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t84)
  call void @free(i64 %t85)
  %t86 = load i64, i64* %t3
  call void @free(i64 %t86)
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___r_e_a_p__a_d_d_r_e_s_s(i64 %a_r_g_u_m_e_n_t) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %a_r_g_u_m_e_n_t, i64* %t1
  %t2 = load i64, i64* %t1
  store i64 %t2, i64* %t0
  %t3 = load i64, i64* %t0
  %t4 = add i64 %t3, 0
  %t5 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t4)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___d_e_s_t_r_o_y__u_6_4(i64 %t5)
  %t6 = load i64, i64* %t0
  %t7 = add i64 %t6, 8
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t7)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t8, i32 0)
  %t9 = load i64, i64* %t0
  call void @free(i64 %t9)
  ret i64 0
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___d_e_s_t_r_o_y___a_s_y_n_c__u_6_4_u_6_4(i64 %w_o_r_k_e_r, i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i32
  %t2 = alloca i32
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  store i64 %w_o_r_k_e_r, i64* %t6
  store i64 %t_o_k_e_n, i64* %t5
  %t7 = call i64 @hmje_async_plat_malloc(i64 16)
  store i64 %t7, i64* %t4
  %t8 = load i64, i64* %t4
  %t9 = icmp eq i64 %t8, 0
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t10 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t10, i32 12)
  ret void
hmir_normalized_1:
  %t11 = load i64, i64* %t4
  %t12 = add i64 %t11, 0
  %t13 = load i64, i64* %t6
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t12, i64 %t13)
  %t14 = load i64, i64* %t4
  %t15 = add i64 %t14, 8
  %t16 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t15, i64 %t16)
  store i64 0, i64* %t3
  %t17 = ptrtoint i64* %t3 to i64
  %t18 = call i32 @hmje_async_plat_attr_init(i64 %t17)
  store i32 %t18, i32* %t2
  %t19 = load i32, i32* %t2
  store i32 %t19, i32* %t1
  %t20 = load i32, i32* %t1
  %t21 = icmp eq i32 %t20, 0
  br i1 %t21, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t22 = ptrtoint i64* %t3 to i64
  %t23 = call i32 @hmje_async_plat_attr_setdetachstate(i64 %t22, i32 1)
  store i32 %t23, i32* %t1
  br label %hmir_normalized_3
hmir_normalized_3:
  store i64 0, i64* %t0
  %t24 = load i32, i32* %t1
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t26 = ptrtoint i64* %t0 to i64
  %t27 = ptrtoint i64* %t3 to i64
  %t28 = ptrtoint i64 (i64)* @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___r_e_a_p__a_d_d_r_e_s_s to i64
  %t29 = load i64, i64* %t4
  %t30 = call i32 @hmje_async_plat_create(i64 %t26, i64 %t27, i64 %t28, i64 %t29)
  store i32 %t30, i32* %t1
  br label %hmir_normalized_5
hmir_normalized_5:
  %t31 = load i32, i32* %t2
  %t32 = icmp eq i32 %t31, 0
  br i1 %t32, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t33 = ptrtoint i64* %t3 to i64
  %t34 = call i32 @hmje_async_plat_attr_destroy(i64 %t33)
  br label %hmir_normalized_7
hmir_normalized_7:
  %t35 = load i32, i32* %t1
  %t36 = icmp ne i32 %t35, 0
  br i1 %t36, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t37 = load i64, i64* %t4
  call void @free(i64 %t37)
  %t38 = load i64, i64* %t5
  %t39 = load i32, i32* %t1
  %t40 = call i32 @hmje_async_plat_error(i32 %t39)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t38, i32 %t40)
  ret void
hmir_normalized_9:
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_t_i_m_e_r___w_o_r_k_e_r__a_d_d_r_e_s_s(i64 %u_n_u_s_e_d) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %u_n_u_s_e_d, i64* %t4
  br label %hmir_normalized_0
hmir_normalized_0:
  br i1 1, label %hmir_normalized_1, label %hmir_normalized_10
hmir_normalized_1:
  %t5 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_lock(i64 %t5)
  br label %hmir_normalized_2
hmir_normalized_2:
  %t6 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s
  %t7 = icmp eq i64 %t6, 0
  br i1 %t7, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t8 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n to i64
  %t9 = call i64 @hmje_async_plat_global_lock(i64 3)
  %t10 = call i32 @hmje_async_plat_cond_wait(i64 %t8, i64 %t9)
  br label %hmir_normalized_2
hmir_normalized_4:
  %t11 = call i64 @hmje_async_plat_monotonic_milliseconds()
  store i64 %t11, i64* %t3
  %t12 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s
  store i64 %t12, i64* %t2
  %t13 = load i64, i64* %t2
  %t14 = add i64 %t13, 0
  %t15 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t14)
  %t16 = load i64, i64* %t3
  %t17 = icmp ugt i64 %t15, %t16
  br i1 %t17, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t18 = load i64, i64* %t2
  %t19 = add i64 %t18, 0
  %t20 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t19)
  %t21 = load i64, i64* %t3
  %t22 = call i64 @__hmje_checked_sub_u64(i64 %t20, i64 %t21)
  %t23 = call i64 @hmje_async_plat_monotonic_after(i64 %t22)
  store i64 %t23, i64* %t1
  %t24 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n to i64
  %t25 = call i64 @hmje_async_plat_global_lock(i64 3)
  %t26 = ptrtoint i64* %t1 to i64
  %t27 = call i32 @hmje_async_plat_condition_wait_until(i64 %t24, i64 %t25, i64 %t26)
  %t28 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_unlock(i64 %t28)
  br label %hmir_normalized_0
hmir_normalized_6:
  %t29 = load i64, i64* %t2
  %t30 = add i64 %t29, 40
  %t31 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t30)
  store i64 %t31, i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s
  %t32 = load i64, i64* %t2
  %t33 = add i64 %t32, 32
  %t34 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t33)
  %t35 = icmp eq i32 %t34, 1
  br i1 %t35, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t36 = load i64, i64* %t2
  %t37 = add i64 %t36, 16
  %t38 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t37)
  store i64 %t38, i64* %t0
  %t39 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_unlock(i64 %t39)
  %t40 = load i64, i64* %t0
  %t41 = load i64, i64* %t2
  %t42 = add i64 %t41, 24
  %t43 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t42)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___p_u_b_l_i_s_h___f_a_i_l_u_r_e__a_d_d_r_e_s_s_u_6_4(i64 %t40, i64 %t43)
  br label %hmir_normalized_9
hmir_normalized_8:
  %t44 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_unlock(i64 %t44)
  %t45 = load i64, i64* %t2
  %t46 = add i64 %t45, 8
  %t47 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t46)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t47, i32 0)
  br label %hmir_normalized_9
hmir_normalized_9:
  %t48 = load i64, i64* %t2
  call void @free(i64 %t48)
  br label %hmir_normalized_0
hmir_normalized_10:
  ret i64 0
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_t_i_m_e_r___s_t_a_r_t___w_o_r_k_e_r__void() noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  %t2 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n to i64
  %t3 = call i32 @hmje_async_plat_condition_init(i64 %t2)
  %t4 = call i32 @hmje_async_plat_error(i32 %t3)
  store i32 %t4, i32* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___s_t_a_r_t___s_t_a_t_u_s
  %t5 = load i32, i32* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___s_t_a_r_t___s_t_a_t_u_s
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret void
hmir_normalized_1:
  store i64 0, i64* %t1
  %t7 = ptrtoint i64* %t1 to i64
  %t8 = ptrtoint i64 (i64)* @hmje_fn_A_s_y_n_c_C_o_r_e_t_i_m_e_r___w_o_r_k_e_r__a_d_d_r_e_s_s to i64
  %t9 = call i32 @hmje_async_plat_create(i64 %t7, i64 0, i64 %t8, i64 0)
  store i32 %t9, i32* %t0
  %t10 = load i32, i32* %t0
  %t11 = icmp ne i32 %t10, 0
  br i1 %t11, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t12 = load i32, i32* %t0
  %t13 = call i32 @hmje_async_plat_error(i32 %t12)
  store i32 %t13, i32* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___s_t_a_r_t___s_t_a_t_u_s
  ret void
hmir_normalized_3:
  %t14 = load i64, i64* %t1
  %t15 = call i32 @hmje_async_plat_detach(i64 %t14)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_t_i_m_e_r___w_a_i_t__u_6_4_u_6_4(i64 %d_e_l_a_y___m_i_l_l_i_s_e_c_o_n_d_s, i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i32
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  store i64 %d_e_l_a_y___m_i_l_l_i_s_e_c_o_n_d_s, i64* %t8
  store i64 %t_o_k_e_n, i64* %t7
  %t9 = call i64 @hmje_async_plat_malloc(i64 48)
  store i64 %t9, i64* %t6
  %t10 = load i64, i64* %t6
  %t11 = icmp eq i64 %t10, 0
  br i1 %t11, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t12 = load i64, i64* %t7
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t12, i32 12)
  ret void
hmir_normalized_1:
  %t13 = call i64 @hmje_async_plat_global_once(i64 0)
  %t14 = ptrtoint void ()* @hmje_fn_A_s_y_n_c_C_o_r_e_t_i_m_e_r___s_t_a_r_t___w_o_r_k_e_r__void to i64
  call void @hmje_async_plat_once(i64 %t13, i64 %t14)
  %t15 = load i32, i32* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___s_t_a_r_t___s_t_a_t_u_s
  %t16 = icmp ne i32 %t15, 0
  br i1 %t16, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t17 = load i32, i32* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___s_t_a_r_t___s_t_a_t_u_s
  store i32 %t17, i32* %t5
  %t18 = load i64, i64* %t6
  call void @free(i64 %t18)
  %t19 = load i64, i64* %t7
  %t20 = load i32, i32* %t5
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t19, i32 %t20)
  ret void
hmir_normalized_3:
  %t21 = call i64 @hmje_async_plat_monotonic_milliseconds()
  store i64 %t21, i64* %t4
  store i64 0, i64* %t3
  %t22 = load i64, i64* %t8
  %t23 = load i64, i64* %t4
  %t24 = call i64 @__hmje_checked_sub_u64(i64 -1, i64 %t23)
  %t25 = icmp ugt i64 %t22, %t24
  br i1 %t25, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  store i64 -1, i64* %t3
  br label %hmir_normalized_6
hmir_normalized_5:
  %t26 = load i64, i64* %t4
  %t27 = load i64, i64* %t8
  %t28 = call i64 @__hmje_checked_add_u64(i64 %t26, i64 %t27)
  store i64 %t28, i64* %t3
  br label %hmir_normalized_6
hmir_normalized_6:
  %t29 = load i64, i64* %t6
  %t30 = add i64 %t29, 0
  %t31 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t30, i64 %t31)
  %t32 = load i64, i64* %t6
  %t33 = add i64 %t32, 8
  %t34 = load i64, i64* %t7
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t33, i64 %t34)
  %t35 = load i64, i64* %t6
  %t36 = add i64 %t35, 16
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t36, i64 0)
  %t37 = load i64, i64* %t6
  %t38 = add i64 %t37, 32
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t38, i32 0)
  %t39 = load i64, i64* %t6
  %t40 = add i64 %t39, 40
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t40, i64 0)
  %t41 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_lock(i64 %t41)
  %t42 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s to i64
  store i64 %t42, i64* %t2
  br label %hmir_normalized_7
hmir_normalized_7:
  %t43 = load i64, i64* %t2
  %t44 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t43)
  %t45 = icmp ne i64 %t44, 0
  store i1 %t45, i1* %t1
  br i1 %t45, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t46 = load i64, i64* %t2
  %t47 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t46)
  %t48 = add i64 %t47, 0
  %t49 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t48)
  %t50 = load i64, i64* %t6
  %t51 = add i64 %t50, 0
  %t52 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t51)
  %t53 = icmp ule i64 %t49, %t52
  store i1 %t53, i1* %t1
  br label %hmir_normalized_9
hmir_normalized_9:
  %t54 = load i1, i1* %t1
  br i1 %t54, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t55 = load i64, i64* %t2
  %t56 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t55)
  %t57 = add i64 %t56, 40
  store i64 %t57, i64* %t2
  br label %hmir_normalized_7
hmir_normalized_11:
  %t58 = load i64, i64* %t2
  %t59 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s to i64
  %t60 = icmp eq i64 %t58, %t59
  %t61 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t60)
  store i32 %t61, i32* %t0
  %t62 = load i64, i64* %t6
  %t63 = add i64 %t62, 40
  %t64 = load i64, i64* %t2
  %t65 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t64)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t63, i64 %t65)
  %t66 = load i64, i64* %t2
  %t67 = load i64, i64* %t6
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t66, i64 %t67)
  %t68 = load i32, i32* %t0
  %t69 = icmp ne i32 %t68, 0
  br i1 %t69, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t70 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n to i64
  call void @hmje_async_plat_cond_signal(i64 %t70)
  br label %hmir_normalized_13
hmir_normalized_13:
  %t71 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_unlock(i64 %t71)
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___b_e_g_i_n__u_6_4_a_d_d_r_e_s_s(i64 %d_e_l_a_y___m_i_l_l_i_s_e_c_o_n_d_s, i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  store i64 %d_e_l_a_y___m_i_l_l_i_s_e_c_o_n_d_s, i64* %t10
  store i64 %h_a_n_d_l_e, i64* %t9
  %t11 = load i64, i64* %t9
  %t12 = icmp eq i64 %t11, 0
  br i1 %t12, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @abort()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t13 = call i64 @hmje_async_plat_malloc(i64 48)
  store i64 %t13, i64* %t8
  %t14 = load i64, i64* %t8
  %t15 = icmp eq i64 %t14, 0
  br i1 %t15, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_3
hmir_normalized_3:
  %t16 = call i64 @hmje_async_plat_global_once(i64 0)
  %t17 = ptrtoint void ()* @hmje_fn_A_s_y_n_c_C_o_r_e_t_i_m_e_r___s_t_a_r_t___w_o_r_k_e_r__void to i64
  call void @hmje_async_plat_once(i64 %t16, i64 %t17)
  %t18 = load i32, i32* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___s_t_a_r_t___s_t_a_t_u_s
  %t19 = icmp ne i32 %t18, 0
  br i1 %t19, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t20 = load i64, i64* %t8
  call void @free(i64 %t20)
  call void @abort()
  br label %hmir_normalized_5
hmir_normalized_5:
  %t21 = call i64 @hmje_async_plat_monotonic_milliseconds()
  store i64 %t21, i64* %t7
  store i64 0, i64* %t6
  %t22 = load i64, i64* %t10
  %t23 = load i64, i64* %t7
  %t24 = call i64 @__hmje_checked_sub_u64(i64 -1, i64 %t23)
  %t25 = icmp ugt i64 %t22, %t24
  br i1 %t25, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  store i64 -1, i64* %t6
  br label %hmir_normalized_8
hmir_normalized_7:
  %t26 = load i64, i64* %t7
  %t27 = load i64, i64* %t10
  %t28 = call i64 @__hmje_checked_add_u64(i64 %t26, i64 %t27)
  store i64 %t28, i64* %t6
  br label %hmir_normalized_8
hmir_normalized_8:
  %t29 = load i64, i64* %t8
  %t30 = add i64 %t29, 0
  %t31 = load i64, i64* %t6
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t30, i64 %t31)
  %t32 = load i64, i64* %t8
  %t33 = add i64 %t32, 16
  %t34 = load i64, i64* %t9
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t33, i64 %t34)
  %t35 = load i64, i64* %t8
  %t36 = add i64 %t35, 24
  %t37 = load i64, i64* %t9
  %t38 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___h_a_n_d_l_e___g_e_n_e_r_a_t_i_o_n__a_d_d_r_e_s_s(i64 %t37)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t36, i64 %t38)
  %t39 = load i64, i64* %t8
  %t40 = add i64 %t39, 32
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t40, i32 1)
  %t41 = load i64, i64* %t8
  %t42 = add i64 %t41, 40
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t42, i64 0)
  %t43 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_lock(i64 %t43)
  %t44 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___d_e_a_d_l_i_n_e___t_o_k_e_n
  store i64 %t44, i64* %t5
  %t45 = load i64, i64* %t5
  %t46 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t45)
  store i64 %t46, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___d_e_a_d_l_i_n_e___t_o_k_e_n
  %t47 = load i64, i64* %t8
  %t48 = add i64 %t47, 8
  %t49 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t48, i64 %t49)
  %t50 = load i64, i64* %t8
  %t51 = add i64 %t50, 8
  %t52 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t51)
  %t53 = icmp eq i64 %t52, 0
  br i1 %t53, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t54 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___d_e_a_d_l_i_n_e___t_o_k_e_n
  store i64 %t54, i64* %t4
  %t55 = load i64, i64* %t4
  %t56 = call i64 @__hmje_checked_add_u64(i64 %t55, i64 1)
  store i64 %t56, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___d_e_a_d_l_i_n_e___t_o_k_e_n
  %t57 = load i64, i64* %t8
  %t58 = add i64 %t57, 8
  %t59 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t58, i64 %t59)
  br label %hmir_normalized_10
hmir_normalized_10:
  %t60 = load i64, i64* %t8
  %t61 = add i64 %t60, 8
  %t62 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t61)
  store i64 %t62, i64* %t3
  %t63 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s to i64
  store i64 %t63, i64* %t2
  br label %hmir_normalized_11
hmir_normalized_11:
  %t64 = load i64, i64* %t2
  %t65 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t64)
  %t66 = icmp ne i64 %t65, 0
  store i1 %t66, i1* %t1
  br i1 %t66, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t67 = load i64, i64* %t2
  %t68 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t67)
  %t69 = add i64 %t68, 0
  %t70 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t69)
  %t71 = load i64, i64* %t8
  %t72 = add i64 %t71, 0
  %t73 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t72)
  %t74 = icmp ule i64 %t70, %t73
  store i1 %t74, i1* %t1
  br label %hmir_normalized_13
hmir_normalized_13:
  %t75 = load i1, i1* %t1
  br i1 %t75, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t76 = load i64, i64* %t2
  %t77 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t76)
  %t78 = add i64 %t77, 40
  store i64 %t78, i64* %t2
  br label %hmir_normalized_11
hmir_normalized_15:
  %t79 = load i64, i64* %t2
  %t80 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s to i64
  %t81 = icmp eq i64 %t79, %t80
  %t82 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t81)
  store i32 %t82, i32* %t0
  %t83 = load i64, i64* %t8
  %t84 = add i64 %t83, 40
  %t85 = load i64, i64* %t2
  %t86 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t85)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t84, i64 %t86)
  %t87 = load i64, i64* %t2
  %t88 = load i64, i64* %t8
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t87, i64 %t88)
  %t89 = load i32, i32* %t0
  %t90 = icmp ne i32 %t89, 0
  br i1 %t90, label %hmir_normalized_16, label %hmir_normalized_17
hmir_normalized_16:
  %t91 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n to i64
  call void @hmje_async_plat_cond_signal(i64 %t91)
  br label %hmir_normalized_17
hmir_normalized_17:
  %t92 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_unlock(i64 %t92)
  %t93 = load i64, i64* %t3
  ret i64 %t93
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___e_n_d__u_6_4(i64 %d_e_a_d_l_i_n_e___t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %d_e_a_d_l_i_n_e___t_o_k_e_n, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s to i64
  store i64 %t5, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_0:
  %t6 = load i64, i64* %t2
  %t7 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %hmir_normalized_1, label %hmir_normalized_6
hmir_normalized_1:
  %t9 = load i64, i64* %t2
  %t10 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t9)
  store i64 %t10, i64* %t1
  %t11 = load i64, i64* %t1
  %t12 = add i64 %t11, 32
  %t13 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t12)
  %t14 = icmp eq i32 %t13, 1
  store i1 %t14, i1* %t0
  br i1 %t14, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t15 = load i64, i64* %t1
  %t16 = add i64 %t15, 8
  %t17 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t16)
  %t18 = load i64, i64* %t3
  %t19 = icmp eq i64 %t17, %t18
  store i1 %t19, i1* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t20 = load i1, i1* %t0
  br i1 %t20, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t21 = load i64, i64* %t2
  %t22 = load i64, i64* %t1
  %t23 = add i64 %t22, 40
  %t24 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t23)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t21, i64 %t24)
  %t25 = load i64, i64* %t1
  call void @free(i64 %t25)
  %t26 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n to i64
  call void @hmje_async_plat_cond_signal(i64 %t26)
  br label %hmir_normalized_6
hmir_normalized_5:
  %t27 = load i64, i64* %t1
  %t28 = add i64 %t27, 40
  store i64 %t28, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_6:
  %t29 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_unlock(i64 %t29)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___c_a_n_c_e_l___f_o_r___h_a_n_d_l_e__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i32
  %t4 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t4
  %t5 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_lock(i64 %t5)
  store i32 0, i32* %t3
  %t6 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r_s to i64
  store i64 %t6, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_0:
  %t7 = load i64, i64* %t2
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t7)
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %hmir_normalized_1, label %hmir_normalized_6
hmir_normalized_1:
  %t10 = load i64, i64* %t2
  %t11 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t10)
  store i64 %t11, i64* %t1
  %t12 = load i64, i64* %t1
  %t13 = add i64 %t12, 32
  %t14 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t13)
  %t15 = icmp eq i32 %t14, 1
  store i1 %t15, i1* %t0
  br i1 %t15, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t16 = load i64, i64* %t1
  %t17 = add i64 %t16, 16
  %t18 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t17)
  %t19 = load i64, i64* %t4
  %t20 = icmp eq i64 %t18, %t19
  store i1 %t20, i1* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t21 = load i1, i1* %t0
  br i1 %t21, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t22 = load i64, i64* %t2
  %t23 = load i64, i64* %t1
  %t24 = add i64 %t23, 40
  %t25 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t24)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t22, i64 %t25)
  %t26 = load i64, i64* %t1
  call void @free(i64 %t26)
  store i32 1, i32* %t3
  br label %hmir_normalized_0
hmir_normalized_5:
  %t27 = load i64, i64* %t1
  %t28 = add i64 %t27, 40
  store i64 %t28, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_6:
  %t29 = load i32, i32* %t3
  %t30 = icmp ne i32 %t29, 0
  br i1 %t30, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t31 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___t_i_m_e_r___c_o_n_d_i_t_i_o_n to i64
  call void @hmje_async_plat_cond_signal(i64 %t31)
  br label %hmir_normalized_8
hmir_normalized_8:
  %t32 = call i64 @hmje_async_plat_global_lock(i64 3)
  call void @hmje_async_plat_mutex_unlock(i64 %t32)
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___e_v_e_n_t___l_o_c_k_e_d__u_6_4(i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %t_o_k_e_n, i64* %t2
  %t3 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___e_v_e_n_t_s
  store i64 %t3, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_0:
  %t4 = load i64, i64* %t1
  %t5 = icmp ne i64 %t4, 0
  store i1 %t5, i1* %t0
  br i1 %t5, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t6 = load i64, i64* %t1
  %t7 = add i64 %t6, 0
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t7)
  %t9 = load i64, i64* %t2
  %t10 = icmp ne i64 %t8, %t9
  store i1 %t10, i1* %t0
  br label %hmir_normalized_2
hmir_normalized_2:
  %t11 = load i1, i1* %t0
  br i1 %t11, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t12 = load i64, i64* %t1
  %t13 = add i64 %t12, 48
  %t14 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t13)
  store i64 %t14, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_4:
  %t15 = load i64, i64* %t1
  ret i64 %t15
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t2
  %t3 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  store i64 %t3, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_0:
  %t4 = load i64, i64* %t1
  %t5 = icmp ne i64 %t4, 0
  store i1 %t5, i1* %t0
  br i1 %t5, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t6 = load i64, i64* %t1
  %t7 = add i64 %t6, 0
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t7)
  %t9 = load i64, i64* %t2
  %t10 = icmp ne i64 %t8, %t9
  store i1 %t10, i1* %t0
  br label %hmir_normalized_2
hmir_normalized_2:
  %t11 = load i1, i1* %t0
  br i1 %t11, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t12 = load i64, i64* %t1
  %t13 = add i64 %t12, 48
  %t14 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t13)
  store i64 %t14, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_4:
  %t15 = load i64, i64* %t1
  ret i64 %t15
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___h_a_n_d_l_e___g_e_n_e_r_a_t_i_o_n__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t3
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t5)
  store i64 %t6, i64* %t2
  %t7 = load i64, i64* %t2
  %t8 = icmp eq i64 %t7, 0
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_3
hmir_normalized_0:
  %t9 = call i64 @hmje_async_plat_calloc(i64 1, i64 56)
  store i64 %t9, i64* %t2
  %t10 = load i64, i64* %t2
  %t11 = icmp eq i64 %t10, 0
  br i1 %t11, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_2
hmir_normalized_2:
  %t12 = load i64, i64* %t2
  %t13 = add i64 %t12, 0
  %t14 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t13, i64 %t14)
  %t15 = load i64, i64* %t2
  %t16 = add i64 %t15, 48
  %t17 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t16, i64 %t17)
  %t18 = load i64, i64* %t2
  store i64 %t18, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  br label %hmir_normalized_3
hmir_normalized_3:
  %t19 = load i64, i64* %t2
  %t20 = add i64 %t19, 32
  %t21 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t20)
  %t22 = icmp eq i64 %t21, 0
  br i1 %t22, label %hmir_normalized_4, label %hmir_normalized_7
hmir_normalized_4:
  %t23 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___h_a_n_d_l_e___g_e_n_e_r_a_t_i_o_n
  store i64 %t23, i64* %t1
  %t24 = load i64, i64* %t1
  %t25 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t24)
  store i64 %t25, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___h_a_n_d_l_e___g_e_n_e_r_a_t_i_o_n
  %t26 = load i64, i64* %t2
  %t27 = add i64 %t26, 32
  %t28 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t27, i64 %t28)
  %t29 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___h_a_n_d_l_e___g_e_n_e_r_a_t_i_o_n
  %t30 = icmp eq i64 %t29, 0
  br i1 %t30, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  call void @abort()
  br label %hmir_normalized_6
hmir_normalized_6:
  br label %hmir_normalized_7
hmir_normalized_7:
  %t31 = load i64, i64* %t2
  %t32 = add i64 %t31, 32
  %t33 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t32)
  store i64 %t33, i64* %t0
  %t34 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t34)
  %t35 = load i64, i64* %t0
  ret i64 %t35
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___p_u_b_l_i_s_h___f_a_i_l_u_r_e__a_d_d_r_e_s_s_u_6_4(i64 %h_a_n_d_l_e, i64 %g_e_n_e_r_a_t_i_o_n) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i32
  %t4 = alloca i64
  %t5 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t5
  store i64 %g_e_n_e_r_a_t_i_o_n, i64* %t4
  store i32 0, i32* %t3
  %t6 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t6)
  %t7 = load i64, i64* %t5
  %t8 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t7)
  store i64 %t8, i64* %t2
  %t9 = load i64, i64* %t2
  %t10 = icmp ne i64 %t9, 0
  store i1 %t10, i1* %t1
  br i1 %t10, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t11 = load i64, i64* %t2
  %t12 = add i64 %t11, 32
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t12)
  %t14 = load i64, i64* %t4
  %t15 = icmp eq i64 %t13, %t14
  store i1 %t15, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t16 = load i1, i1* %t1
  store i1 %t16, i1* %t0
  br i1 %t16, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t17 = load i64, i64* %t2
  %t18 = add i64 %t17, 40
  %t19 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t18)
  %t20 = icmp eq i64 %t19, 0
  store i1 %t20, i1* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t21 = load i1, i1* %t0
  br i1 %t21, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t22 = load i64, i64* %t2
  %t23 = add i64 %t22, 40
  %t24 = call i64 @__hmje_checked_sub_i64(i64 0, i64 110)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_6_4__a_d_d_r_e_s_s_i_6_4(i64 %t23, i64 %t24)
  %t25 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t26 = call i64 @__hmje_checked_add_u64(i64 %t25, i64 1)
  store i64 %t26, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t27 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t28 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t27)
  store i64 %t28, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t29 = call i64 @hmje_async_plat_global_condition()
  call void @hmje_async_plat_cond_signal(i64 %t29)
  store i32 1, i32* %t3
  br label %hmir_normalized_5
hmir_normalized_5:
  %t30 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t30)
  %t31 = load i32, i32* %t3
  %t32 = icmp ne i32 %t31, 0
  br i1 %t32, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  call void @hmje_async_host_wake()
  br label %hmir_normalized_7
hmir_normalized_7:
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___l_i_m_i_t___l_o_c_k_e_d__u_6_4(i64 %i_d_e_n_t_i_f_i_e_r) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %i_d_e_n_t_i_f_i_e_r, i64* %t2
  %t3 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___l_i_m_i_t_s
  store i64 %t3, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_0:
  %t4 = load i64, i64* %t1
  %t5 = icmp ne i64 %t4, 0
  store i1 %t5, i1* %t0
  br i1 %t5, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t6 = load i64, i64* %t1
  %t7 = add i64 %t6, 0
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t7)
  %t9 = load i64, i64* %t2
  %t10 = icmp ne i64 %t8, %t9
  store i1 %t10, i1* %t0
  br label %hmir_normalized_2
hmir_normalized_2:
  %t11 = load i1, i1* %t0
  br i1 %t11, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t12 = load i64, i64* %t1
  %t13 = add i64 %t12, 40
  %t14 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t13)
  store i64 %t14, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_4:
  %t15 = load i64, i64* %t1
  ret i64 %t15
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_n_e_x_t___n_o_n_z_e_r_o___i_d_e_n_t_i_f_i_e_r__a_d_d_r_e_s_s(i64 %n_e_x_t) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %n_e_x_t, i64* %t3
  %t4 = load i64, i64* %t3
  %t5 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t4)
  store i64 %t5, i64* %t2
  %t6 = load i64, i64* %t3
  %t7 = load i64, i64* %t2
  %t8 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t7)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t6, i64 %t8)
  %t9 = load i64, i64* %t2
  store i64 %t9, i64* %t1
  %t10 = load i64, i64* %t1
  %t11 = icmp eq i64 %t10, 0
  br i1 %t11, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t12 = load i64, i64* %t3
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t12)
  store i64 %t13, i64* %t0
  %t14 = load i64, i64* %t3
  %t15 = load i64, i64* %t0
  %t16 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t15)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t14, i64 %t16)
  %t17 = load i64, i64* %t0
  store i64 %t17, i64* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t18 = load i64, i64* %t1
  ret i64 %t18
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___c_r_e_a_t_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %l_i_m_i_t) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %l_i_m_i_t, i64* %t1
  %t2 = call i64 @hmje_async_plat_malloc(i64 24)
  store i64 %t2, i64* %t0
  %t3 = load i64, i64* %t0
  %t4 = icmp eq i64 %t3, 0
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t5 = load i64, i64* %t0
  %t6 = add i64 %t5, 0
  %t7 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___p_e_r_m_i_t___i_d_e_n_t_i_f_i_e_r to i64
  %t8 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_n_e_x_t___n_o_n_z_e_r_o___i_d_e_n_t_i_f_i_e_r__a_d_d_r_e_s_s(i64 %t7)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t6, i64 %t8)
  %t9 = load i64, i64* %t0
  %t10 = add i64 %t9, 8
  %t11 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t10, i64 %t11)
  %t12 = load i64, i64* %t0
  %t13 = add i64 %t12, 16
  %t14 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_r_m_i_t_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t13, i64 %t14)
  %t15 = load i64, i64* %t0
  store i64 %t15, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_r_m_i_t_s
  %t16 = load i64, i64* %t1
  %t17 = add i64 %t16, 16
  %t18 = load i64, i64* %t1
  %t19 = add i64 %t18, 16
  %t20 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t19)
  %t21 = call i64 @__hmje_checked_add_u64(i64 %t20, i64 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t17, i64 %t21)
  %t22 = load i64, i64* %t0
  ret i64 %t22
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___c_l_e_a_n_u_p__u_6_4(i64 %p_e_r_m_i_t) noredzone {
entry:
  %t0 = alloca i64
  store i64 %p_e_r_m_i_t, i64* %t0
  %t1 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___r_e_l_e_a_s_e__u_6_4(i64 %t1)
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_l_i_m_i_t___c_r_e_a_t_e__u_6_4(i64 %c_a_p_a_c_i_t_y) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %c_a_p_a_c_i_t_y, i64* %t1
  %t2 = load i64, i64* %t1
  %t3 = icmp eq i64 %t2, 0
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t4 = call i64 @hmje_async_plat_calloc(i64 1, i64 48)
  store i64 %t4, i64* %t0
  %t5 = load i64, i64* %t0
  %t6 = icmp eq i64 %t5, 0
  br i1 %t6, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 0
hmir_normalized_3:
  %t7 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t7)
  %t8 = load i64, i64* %t0
  %t9 = add i64 %t8, 0
  %t10 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___l_i_m_i_t___i_d_e_n_t_i_f_i_e_r to i64
  %t11 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_n_e_x_t___n_o_n_z_e_r_o___i_d_e_n_t_i_f_i_e_r__a_d_d_r_e_s_s(i64 %t10)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t9, i64 %t11)
  %t12 = load i64, i64* %t0
  %t13 = add i64 %t12, 8
  %t14 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t13, i64 %t14)
  %t15 = load i64, i64* %t0
  %t16 = add i64 %t15, 40
  %t17 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___l_i_m_i_t_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t16, i64 %t17)
  %t18 = load i64, i64* %t0
  store i64 %t18, i64* @hmje_global_h_m_j_e___a_s_y_n_c___l_i_m_i_t_s
  %t19 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t19)
  %t20 = load i64, i64* %t0
  %t21 = add i64 %t20, 0
  %t22 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t21)
  ret i64 %t22
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_l_i_m_i_t___a_c_q_u_i_r_e__u_6_4_u_6_4(i64 %i_d_e_n_t_i_f_i_e_r, i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %i_d_e_n_t_i_f_i_e_r, i64* %t4
  store i64 %t_o_k_e_n, i64* %t3
  %t5 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t5)
  %t6 = load i64, i64* %t4
  %t7 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___l_i_m_i_t___l_o_c_k_e_d__u_6_4(i64 %t6)
  store i64 %t7, i64* %t2
  %t8 = load i64, i64* %t2
  %t9 = icmp eq i64 %t8, 0
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t10 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t10)
  %t11 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t11, i32 22)
  ret void
hmir_normalized_1:
  %t12 = load i64, i64* %t2
  %t13 = add i64 %t12, 16
  %t14 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t13)
  %t15 = load i64, i64* %t2
  %t16 = add i64 %t15, 8
  %t17 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t16)
  %t18 = icmp ult i64 %t14, %t17
  br i1 %t18, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t19 = load i64, i64* %t2
  %t20 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___c_r_e_a_t_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t19)
  store i64 %t20, i64* %t1
  %t21 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t21)
  %t22 = load i64, i64* %t1
  %t23 = icmp eq i64 %t22, 0
  br i1 %t23, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t24 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t24, i32 12)
  ret void
hmir_normalized_4:
  %t25 = load i64, i64* %t3
  %t26 = load i64, i64* %t1
  %t27 = add i64 %t26, 0
  %t28 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t27)
  %t29 = ptrtoint void (i64)* @hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___c_l_e_a_n_u_p__u_6_4 to i64
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___o_w_n_e_d___u_6_4__u_6_4_i_3_2_u_6_4_a_d_d_r_e_s_s(i64 %t25, i32 0, i64 %t28, i64 %t29)
  ret void
hmir_normalized_5:
  %t30 = call i64 @hmje_async_plat_malloc(i64 16)
  store i64 %t30, i64* %t0
  %t31 = load i64, i64* %t0
  %t32 = icmp eq i64 %t31, 0
  br i1 %t32, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t33 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t33)
  %t34 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t34, i32 12)
  ret void
hmir_normalized_7:
  %t35 = load i64, i64* %t0
  %t36 = add i64 %t35, 0
  %t37 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t36, i64 %t37)
  %t38 = load i64, i64* %t0
  %t39 = add i64 %t38, 8
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t39, i64 0)
  %t40 = load i64, i64* %t2
  %t41 = add i64 %t40, 32
  %t42 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t41)
  %t43 = icmp eq i64 %t42, 0
  br i1 %t43, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t44 = load i64, i64* %t2
  %t45 = add i64 %t44, 24
  %t46 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t45, i64 %t46)
  br label %hmir_normalized_10
hmir_normalized_9:
  %t47 = load i64, i64* %t2
  %t48 = add i64 %t47, 32
  %t49 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t48)
  %t50 = add i64 %t49, 8
  %t51 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t50, i64 %t51)
  br label %hmir_normalized_10
hmir_normalized_10:
  %t52 = load i64, i64* %t2
  %t53 = add i64 %t52, 32
  %t54 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t53, i64 %t54)
  %t55 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t55)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___r_e_l_e_a_s_e__u_6_4(i64 %i_d_e_n_t_i_f_i_e_r) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i1
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  store i64 %i_d_e_n_t_i_f_i_e_r, i64* %t9
  store i64 0, i64* %t8
  store i64 0, i64* %t7
  %t10 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t10)
  %t11 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_r_m_i_t_s to i64
  store i64 %t11, i64* %t6
  br label %hmir_normalized_0
hmir_normalized_0:
  %t12 = load i64, i64* %t6
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t12)
  %t14 = icmp ne i64 %t13, 0
  store i1 %t14, i1* %t5
  br i1 %t14, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t15 = load i64, i64* %t6
  %t16 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t15)
  %t17 = add i64 %t16, 0
  %t18 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t17)
  %t19 = load i64, i64* %t9
  %t20 = icmp ne i64 %t18, %t19
  store i1 %t20, i1* %t5
  br label %hmir_normalized_2
hmir_normalized_2:
  %t21 = load i1, i1* %t5
  br i1 %t21, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t22 = load i64, i64* %t6
  %t23 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t22)
  %t24 = add i64 %t23, 16
  store i64 %t24, i64* %t6
  br label %hmir_normalized_0
hmir_normalized_4:
  %t25 = load i64, i64* %t6
  %t26 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t25)
  store i64 %t26, i64* %t4
  %t27 = load i64, i64* %t4
  %t28 = icmp eq i64 %t27, 0
  store i1 %t28, i1* %t3
  br i1 %t28, label %hmir_normalized_6, label %hmir_normalized_5
hmir_normalized_5:
  %t29 = load i64, i64* %t4
  %t30 = add i64 %t29, 8
  %t31 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t30)
  %t32 = icmp eq i64 %t31, 0
  store i1 %t32, i1* %t3
  br label %hmir_normalized_6
hmir_normalized_6:
  %t33 = load i1, i1* %t3
  store i1 %t33, i1* %t2
  br i1 %t33, label %hmir_normalized_8, label %hmir_normalized_7
hmir_normalized_7:
  %t34 = load i64, i64* %t4
  %t35 = add i64 %t34, 8
  %t36 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t35)
  %t37 = add i64 %t36, 16
  %t38 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t37)
  %t39 = icmp eq i64 %t38, 0
  store i1 %t39, i1* %t2
  br label %hmir_normalized_8
hmir_normalized_8:
  %t40 = load i1, i1* %t2
  br i1 %t40, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t41 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t41)
  call void @abort()
  br label %hmir_normalized_10
hmir_normalized_10:
  %t42 = load i64, i64* %t4
  %t43 = add i64 %t42, 8
  %t44 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t43)
  store i64 %t44, i64* %t1
  %t45 = load i64, i64* %t1
  %t46 = add i64 %t45, 24
  %t47 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t46)
  store i64 %t47, i64* %t0
  %t48 = load i64, i64* %t0
  %t49 = icmp ne i64 %t48, 0
  br i1 %t49, label %hmir_normalized_11, label %hmir_normalized_14
hmir_normalized_11:
  %t50 = load i64, i64* %t1
  %t51 = add i64 %t50, 24
  %t52 = load i64, i64* %t0
  %t53 = add i64 %t52, 8
  %t54 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t53)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t51, i64 %t54)
  %t55 = load i64, i64* %t1
  %t56 = add i64 %t55, 24
  %t57 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t56)
  %t58 = icmp eq i64 %t57, 0
  br i1 %t58, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t59 = load i64, i64* %t1
  %t60 = add i64 %t59, 32
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t60, i64 0)
  br label %hmir_normalized_13
hmir_normalized_13:
  %t61 = load i64, i64* %t4
  %t62 = add i64 %t61, 0
  %t63 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___p_e_r_m_i_t___i_d_e_n_t_i_f_i_e_r to i64
  %t64 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_n_e_x_t___n_o_n_z_e_r_o___i_d_e_n_t_i_f_i_e_r__a_d_d_r_e_s_s(i64 %t63)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t62, i64 %t64)
  %t65 = load i64, i64* %t0
  %t66 = add i64 %t65, 0
  %t67 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t66)
  store i64 %t67, i64* %t8
  %t68 = load i64, i64* %t4
  %t69 = add i64 %t68, 0
  %t70 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t69)
  store i64 %t70, i64* %t7
  %t71 = load i64, i64* %t0
  call void @free(i64 %t71)
  br label %hmir_normalized_15
hmir_normalized_14:
  %t72 = load i64, i64* %t6
  %t73 = load i64, i64* %t4
  %t74 = add i64 %t73, 16
  %t75 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t74)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t72, i64 %t75)
  %t76 = load i64, i64* %t1
  %t77 = add i64 %t76, 16
  %t78 = load i64, i64* %t1
  %t79 = add i64 %t78, 16
  %t80 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t79)
  %t81 = call i64 @__hmje_checked_sub_u64(i64 %t80, i64 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t77, i64 %t81)
  %t82 = load i64, i64* %t4
  call void @free(i64 %t82)
  br label %hmir_normalized_15
hmir_normalized_15:
  %t83 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t83)
  %t84 = load i64, i64* %t8
  %t85 = icmp ne i64 %t84, 0
  br i1 %t85, label %hmir_normalized_16, label %hmir_normalized_17
hmir_normalized_16:
  %t86 = load i64, i64* %t8
  %t87 = load i64, i64* %t7
  %t88 = ptrtoint void (i64)* @hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___c_l_e_a_n_u_p__u_6_4 to i64
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___o_w_n_e_d___u_6_4__u_6_4_i_3_2_u_6_4_a_d_d_r_e_s_s(i64 %t86, i32 0, i64 %t87, i64 %t88)
  br label %hmir_normalized_17
hmir_normalized_17:
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_l_i_m_i_t___d_e_s_t_r_o_y__u_6_4(i64 %i_d_e_n_t_i_f_i_e_r) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %i_d_e_n_t_i_f_i_e_r, i64* %t4
  %t5 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t5)
  %t6 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___l_i_m_i_t_s to i64
  store i64 %t6, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_0:
  %t7 = load i64, i64* %t3
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t7)
  %t9 = icmp ne i64 %t8, 0
  store i1 %t9, i1* %t2
  br i1 %t9, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t10 = load i64, i64* %t3
  %t11 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t10)
  %t12 = add i64 %t11, 0
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t12)
  %t14 = load i64, i64* %t4
  %t15 = icmp ne i64 %t13, %t14
  store i1 %t15, i1* %t2
  br label %hmir_normalized_2
hmir_normalized_2:
  %t16 = load i1, i1* %t2
  br i1 %t16, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t17 = load i64, i64* %t3
  %t18 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t17)
  %t19 = add i64 %t18, 40
  store i64 %t19, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_4:
  %t20 = load i64, i64* %t3
  %t21 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t20)
  store i64 %t21, i64* %t1
  %t22 = load i64, i64* %t1
  %t23 = icmp eq i64 %t22, 0
  br i1 %t23, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t24 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t24)
  %t25 = call i64 @__hmje_checked_sub_i64(i64 0, i64 22)
  ret i64 %t25
hmir_normalized_6:
  %t26 = load i64, i64* %t1
  %t27 = add i64 %t26, 16
  %t28 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t27)
  %t29 = icmp ne i64 %t28, 0
  store i1 %t29, i1* %t0
  br i1 %t29, label %hmir_normalized_8, label %hmir_normalized_7
hmir_normalized_7:
  %t30 = load i64, i64* %t1
  %t31 = add i64 %t30, 24
  %t32 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t31)
  %t33 = icmp ne i64 %t32, 0
  store i1 %t33, i1* %t0
  br label %hmir_normalized_8
hmir_normalized_8:
  %t34 = load i1, i1* %t0
  br i1 %t34, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t35 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t35)
  %t36 = call i64 @__hmje_checked_sub_i64(i64 0, i64 16)
  ret i64 %t36
hmir_normalized_10:
  %t37 = load i64, i64* %t3
  %t38 = load i64, i64* %t1
  %t39 = add i64 %t38, 40
  %t40 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t39)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t37, i64 %t40)
  %t41 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t41)
  %t42 = load i64, i64* %t1
  call void @free(i64 %t42)
  ret i64 0
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___c_r_e_a_t_e__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = call i64 @hmje_async_plat_calloc(i64 1, i64 56)
  store i64 %t3, i64* %t2
  %t4 = load i64, i64* %t2
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t6 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t6)
  %t7 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___t_o_k_e_n
  store i64 %t7, i64* %t1
  %t8 = load i64, i64* %t1
  %t9 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t8)
  store i64 %t9, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___t_o_k_e_n
  %t10 = load i64, i64* %t2
  %t11 = add i64 %t10, 0
  %t12 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t11, i64 %t12)
  %t13 = load i64, i64* %t2
  %t14 = add i64 %t13, 0
  %t15 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t14)
  %t16 = icmp eq i64 %t15, 0
  br i1 %t16, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t17 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___t_o_k_e_n
  store i64 %t17, i64* %t0
  %t18 = load i64, i64* %t0
  %t19 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t18)
  store i64 %t19, i64* @hmje_global_h_m_j_e___a_s_y_n_c___n_e_x_t___t_o_k_e_n
  %t20 = load i64, i64* %t2
  %t21 = add i64 %t20, 0
  %t22 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t21, i64 %t22)
  br label %hmir_normalized_3
hmir_normalized_3:
  %t23 = load i64, i64* %t2
  %t24 = add i64 %t23, 48
  %t25 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___e_v_e_n_t_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t24, i64 %t25)
  %t26 = load i64, i64* %t2
  store i64 %t26, i64* @hmje_global_h_m_j_e___a_s_y_n_c___e_v_e_n_t_s
  %t27 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t27)
  %t28 = load i64, i64* %t2
  %t29 = add i64 %t28, 0
  %t30 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t29)
  ret i64 %t30
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___o_w_n_e_d___u_6_4__u_6_4_i_3_2_u_6_4_a_d_d_r_e_s_s(i64 %t_o_k_e_n, i32 %s_t_a_t_u_s, i64 %v_a_l_u_e, i64 %c_l_e_a_n_u_p) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i32
  %t7 = alloca i64
  store i64 %t_o_k_e_n, i64* %t7
  store i32 %s_t_a_t_u_s, i32* %t6
  store i64 %v_a_l_u_e, i64* %t5
  store i64 %c_l_e_a_n_u_p, i64* %t4
  %t8 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t8)
  %t9 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___e_v_e_n_t_s to i64
  store i64 %t9, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_0:
  %t10 = load i64, i64* %t3
  %t11 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t10)
  %t12 = icmp ne i64 %t11, 0
  store i1 %t12, i1* %t2
  br i1 %t12, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t13 = load i64, i64* %t3
  %t14 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t13)
  %t15 = add i64 %t14, 0
  %t16 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t15)
  %t17 = load i64, i64* %t7
  %t18 = icmp ne i64 %t16, %t17
  store i1 %t18, i1* %t2
  br label %hmir_normalized_2
hmir_normalized_2:
  %t19 = load i1, i1* %t2
  br i1 %t19, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t20 = load i64, i64* %t3
  %t21 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t20)
  %t22 = add i64 %t21, 48
  store i64 %t22, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_4:
  %t23 = load i64, i64* %t3
  %t24 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t23)
  store i64 %t24, i64* %t1
  %t25 = load i64, i64* %t1
  %t26 = icmp eq i64 %t25, 0
  store i1 %t26, i1* %t0
  br i1 %t26, label %hmir_normalized_6, label %hmir_normalized_5
hmir_normalized_5:
  %t27 = load i64, i64* %t1
  %t28 = add i64 %t27, 24
  %t29 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t28)
  %t30 = icmp ne i32 %t29, 0
  store i1 %t30, i1* %t0
  br label %hmir_normalized_6
hmir_normalized_6:
  %t31 = load i1, i1* %t0
  br i1 %t31, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t32 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t32)
  call void @abort()
  br label %hmir_normalized_8
hmir_normalized_8:
  %t33 = load i64, i64* %t1
  %t34 = add i64 %t33, 32
  %t35 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t34)
  %t36 = icmp ne i32 %t35, 0
  br i1 %t36, label %hmir_normalized_9, label %hmir_normalized_12
hmir_normalized_9:
  %t37 = load i64, i64* %t3
  %t38 = load i64, i64* %t1
  %t39 = add i64 %t38, 48
  %t40 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t39)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t37, i64 %t40)
  %t41 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t41)
  %t42 = load i64, i64* %t4
  %t43 = icmp ne i64 %t42, 0
  br i1 %t43, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t44 = load i64, i64* %t4
  %t45 = load i64, i64* %t5
  call void @hmje_async_plat_cleanup(i64 %t44, i64 %t45)
  br label %hmir_normalized_11
hmir_normalized_11:
  %t46 = load i64, i64* %t1
  call void @free(i64 %t46)
  ret void
hmir_normalized_12:
  %t47 = load i64, i64* %t1
  %t48 = add i64 %t47, 8
  %t49 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t48, i64 %t49)
  %t50 = load i64, i64* %t1
  %t51 = add i64 %t50, 16
  %t52 = load i32, i32* %t6
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t51, i32 %t52)
  %t53 = load i64, i64* %t1
  %t54 = add i64 %t53, 40
  %t55 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t54, i64 %t55)
  %t56 = load i64, i64* %t1
  %t57 = add i64 %t56, 24
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t57, i32 1)
  %t58 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t59 = call i64 @__hmje_checked_add_u64(i64 %t58, i64 1)
  store i64 %t59, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t60 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t61 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t60)
  store i64 %t61, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t62 = call i64 @hmje_async_plat_global_condition()
  call void @hmje_async_plat_cond_signal(i64 %t62)
  %t63 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t63)
  call void @hmje_async_host_wake()
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___u_6_4__u_6_4_i_3_2_u_6_4(i64 %t_o_k_e_n, i32 %s_t_a_t_u_s, i64 %v_a_l_u_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i32
  %t2 = alloca i64
  store i64 %t_o_k_e_n, i64* %t2
  store i32 %s_t_a_t_u_s, i32* %t1
  store i64 %v_a_l_u_e, i64* %t0
  %t3 = load i64, i64* %t2
  %t4 = load i32, i32* %t1
  %t5 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___o_w_n_e_d___u_6_4__u_6_4_i_3_2_u_6_4_a_d_d_r_e_s_s(i64 %t3, i32 %t4, i64 %t5, i64 0)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(i64 %t_o_k_e_n, i32 %s_t_a_t_u_s) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  store i64 %t_o_k_e_n, i64* %t1
  store i32 %s_t_a_t_u_s, i32* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i32, i32* %t0
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___u_6_4__u_6_4_i_3_2_u_6_4(i64 %t2, i32 %t3, i64 0)
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___i_s___r_e_a_d_y__u_6_4(i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %t_o_k_e_n, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t3
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___e_v_e_n_t___l_o_c_k_e_d__u_6_4(i64 %t5)
  store i64 %t6, i64* %t2
  %t7 = load i64, i64* %t2
  %t8 = icmp ne i64 %t7, 0
  store i1 %t8, i1* %t1
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t9 = load i64, i64* %t2
  %t10 = add i64 %t9, 24
  %t11 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t10)
  %t12 = icmp ne i32 %t11, 0
  store i1 %t12, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t13 = load i1, i1* %t1
  %t14 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t13)
  store i32 %t14, i32* %t0
  %t15 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t15)
  %t16 = load i32, i32* %t0
  ret i32 %t16
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___t_a_k_e___u_6_4__u_6_4_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t_o_k_e_n, i64 %v_a_l_u_e, i64 %s_t_a_t_u_s) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  store i64 %t_o_k_e_n, i64* %t6
  store i64 %v_a_l_u_e, i64* %t5
  store i64 %s_t_a_t_u_s, i64* %t4
  %t7 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t7)
  %t8 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___e_v_e_n_t_s to i64
  store i64 %t8, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_0:
  %t9 = load i64, i64* %t3
  %t10 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t9)
  %t11 = icmp ne i64 %t10, 0
  store i1 %t11, i1* %t2
  br i1 %t11, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t12 = load i64, i64* %t3
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t12)
  %t14 = add i64 %t13, 0
  %t15 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t14)
  %t16 = load i64, i64* %t6
  %t17 = icmp ne i64 %t15, %t16
  store i1 %t17, i1* %t2
  br label %hmir_normalized_2
hmir_normalized_2:
  %t18 = load i1, i1* %t2
  br i1 %t18, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t19 = load i64, i64* %t3
  %t20 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t19)
  %t21 = add i64 %t20, 48
  store i64 %t21, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_4:
  %t22 = load i64, i64* %t3
  %t23 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t22)
  store i64 %t23, i64* %t1
  %t24 = load i64, i64* %t1
  %t25 = icmp eq i64 %t24, 0
  store i1 %t25, i1* %t0
  br i1 %t25, label %hmir_normalized_6, label %hmir_normalized_5
hmir_normalized_5:
  %t26 = load i64, i64* %t1
  %t27 = add i64 %t26, 24
  %t28 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t27)
  %t29 = icmp ne i32 %t28, 0
  %t30 = icmp eq i1 %t29, 0
  store i1 %t30, i1* %t0
  br label %hmir_normalized_6
hmir_normalized_6:
  %t31 = load i1, i1* %t0
  br i1 %t31, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t32 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t32)
  ret i32 0
hmir_normalized_8:
  %t33 = load i64, i64* %t3
  %t34 = load i64, i64* %t1
  %t35 = add i64 %t34, 48
  %t36 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t35)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t33, i64 %t36)
  %t37 = load i64, i64* %t5
  %t38 = icmp ne i64 %t37, 0
  br i1 %t38, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t39 = load i64, i64* %t5
  %t40 = load i64, i64* %t1
  %t41 = add i64 %t40, 8
  %t42 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t41)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t39, i64 %t42)
  br label %hmir_normalized_10
hmir_normalized_10:
  %t43 = load i64, i64* %t4
  %t44 = icmp ne i64 %t43, 0
  br i1 %t44, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t45 = load i64, i64* %t4
  %t46 = load i64, i64* %t1
  %t47 = add i64 %t46, 16
  %t48 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t47)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t45, i32 %t48)
  br label %hmir_normalized_12
hmir_normalized_12:
  %t49 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t50 = icmp ugt i64 %t49, 0
  br i1 %t50, label %hmir_normalized_13, label %hmir_normalized_14
hmir_normalized_13:
  %t51 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t52 = call i64 @__hmje_checked_sub_u64(i64 %t51, i64 1)
  store i64 %t52, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  br label %hmir_normalized_14
hmir_normalized_14:
  %t53 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t53)
  %t54 = load i64, i64* %t1
  call void @free(i64 %t54)
  ret i32 1
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___a_b_a_n_d_o_n__u_6_4(i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %t_o_k_e_n, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___e_v_e_n_t_s to i64
  store i64 %t5, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_0:
  %t6 = load i64, i64* %t2
  %t7 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  store i1 %t8, i1* %t1
  br i1 %t8, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t9 = load i64, i64* %t2
  %t10 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t9)
  %t11 = add i64 %t10, 0
  %t12 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t11)
  %t13 = load i64, i64* %t3
  %t14 = icmp ne i64 %t12, %t13
  store i1 %t14, i1* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t15 = load i1, i1* %t1
  br i1 %t15, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t16 = load i64, i64* %t2
  %t17 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t16)
  %t18 = add i64 %t17, 48
  store i64 %t18, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_4:
  %t19 = load i64, i64* %t2
  %t20 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t19)
  store i64 %t20, i64* %t0
  %t21 = load i64, i64* %t0
  %t22 = icmp eq i64 %t21, 0
  br i1 %t22, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t23 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t23)
  ret i32 0
hmir_normalized_6:
  %t24 = load i64, i64* %t0
  %t25 = add i64 %t24, 24
  %t26 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t25)
  %t27 = icmp ne i32 %t26, 0
  br i1 %t27, label %hmir_normalized_7, label %hmir_normalized_12
hmir_normalized_7:
  %t28 = load i64, i64* %t2
  %t29 = load i64, i64* %t0
  %t30 = add i64 %t29, 48
  %t31 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t30)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t28, i64 %t31)
  %t32 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t33 = icmp ugt i64 %t32, 0
  br i1 %t33, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t34 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t35 = call i64 @__hmje_checked_sub_u64(i64 %t34, i64 1)
  store i64 %t35, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  br label %hmir_normalized_9
hmir_normalized_9:
  %t36 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t36)
  %t37 = load i64, i64* %t0
  %t38 = add i64 %t37, 40
  %t39 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t38)
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t41 = load i64, i64* %t0
  %t42 = add i64 %t41, 40
  %t43 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t42)
  %t44 = load i64, i64* %t0
  %t45 = add i64 %t44, 8
  %t46 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t45)
  call void @hmje_async_plat_cleanup(i64 %t43, i64 %t46)
  br label %hmir_normalized_11
hmir_normalized_11:
  %t47 = load i64, i64* %t0
  call void @free(i64 %t47)
  ret i32 1
hmir_normalized_12:
  %t48 = load i64, i64* %t0
  %t49 = add i64 %t48, 32
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t49, i32 1)
  %t50 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t50)
  ret i32 1
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___i_s___a_b_a_n_d_o_n_e_d__u_6_4(i64 %t_o_k_e_n) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %t_o_k_e_n, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t3
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___e_v_e_n_t___l_o_c_k_e_d__u_6_4(i64 %t5)
  store i64 %t6, i64* %t2
  %t7 = load i64, i64* %t2
  %t8 = icmp ne i64 %t7, 0
  store i1 %t8, i1* %t1
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t9 = load i64, i64* %t2
  %t10 = add i64 %t9, 32
  %t11 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t10)
  %t12 = icmp ne i32 %t11, 0
  store i1 %t12, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t13 = load i1, i1* %t1
  %t14 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t13)
  store i32 %t14, i32* %t0
  %t15 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t15)
  %t16 = load i32, i32* %t0
  ret i32 %t16
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___s_e_t___b_l_o_c_k_e_d__a_d_d_r_e_s_s_i_3_2(i64 %h_a_n_d_l_e, i32 %b_l_o_c_k_e_d) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i32
  %t2 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t2
  store i32 %b_l_o_c_k_e_d, i32* %t1
  %t3 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t3)
  %t4 = load i64, i64* %t2
  %t5 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t4)
  store i64 %t5, i64* %t0
  %t6 = load i64, i64* %t0
  %t7 = icmp eq i64 %t6, 0
  br i1 %t7, label %hmir_normalized_0, label %hmir_normalized_3
hmir_normalized_0:
  %t8 = call i64 @hmje_async_plat_calloc(i64 1, i64 56)
  store i64 %t8, i64* %t0
  %t9 = load i64, i64* %t0
  %t10 = icmp eq i64 %t9, 0
  br i1 %t10, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t11 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t11)
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_2
hmir_normalized_2:
  %t12 = load i64, i64* %t0
  %t13 = add i64 %t12, 0
  %t14 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t13, i64 %t14)
  %t15 = load i64, i64* %t0
  %t16 = add i64 %t15, 16
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t16, i32 0)
  %t17 = load i64, i64* %t0
  %t18 = add i64 %t17, 24
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t18, i32 0)
  %t19 = load i64, i64* %t0
  %t20 = add i64 %t19, 40
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_6_4__a_d_d_r_e_s_s_i_6_4(i64 %t20, i64 0)
  %t21 = load i64, i64* %t0
  %t22 = add i64 %t21, 48
  %t23 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t22, i64 %t23)
  %t24 = load i64, i64* %t0
  store i64 %t24, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  br label %hmir_normalized_3
hmir_normalized_3:
  %t25 = load i64, i64* %t0
  %t26 = add i64 %t25, 8
  %t27 = load i32, i32* %t1
  %t28 = icmp ne i32 %t27, 0
  %t29 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t28)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t26, i32 %t29)
  %t30 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t30)
  %t31 = load i32, i32* %t1
  %t32 = icmp ne i32 %t31, 0
  br i1 %t32, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t33 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_g_i_s_t_e_r___c_h_i_l_d__a_d_d_r_e_s_s(i64 %t33)
  br label %hmir_normalized_5
hmir_normalized_5:
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___b_l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t3
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t5)
  store i64 %t6, i64* %t2
  %t7 = load i64, i64* %t2
  %t8 = icmp ne i64 %t7, 0
  store i1 %t8, i1* %t1
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t9 = load i64, i64* %t2
  %t10 = add i64 %t9, 8
  %t11 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t10)
  %t12 = icmp ne i32 %t11, 0
  store i1 %t12, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t13 = load i1, i1* %t1
  %t14 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t13)
  store i32 %t14, i32* %t0
  %t15 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t15)
  %t16 = load i32, i32* %t0
  ret i32 %t16
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t1
  %t2 = load i64, i64* %t1
  %t3 = icmp eq i64 %t2, 0
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret void
hmir_normalized_1:
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t1
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t5)
  store i64 %t6, i64* %t0
  %t7 = load i64, i64* %t0
  %t8 = icmp eq i64 %t7, 0
  br i1 %t8, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t9 = call i64 @hmje_async_plat_calloc(i64 1, i64 56)
  store i64 %t9, i64* %t0
  %t10 = load i64, i64* %t0
  %t11 = icmp eq i64 %t10, 0
  br i1 %t11, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t12 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t12)
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_4
hmir_normalized_4:
  %t13 = load i64, i64* %t0
  %t14 = add i64 %t13, 0
  %t15 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t14, i64 %t15)
  %t16 = load i64, i64* %t0
  %t17 = add i64 %t16, 48
  %t18 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t17, i64 %t18)
  %t19 = load i64, i64* %t0
  store i64 %t19, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  br label %hmir_normalized_5
hmir_normalized_5:
  %t20 = load i64, i64* %t0
  %t21 = add i64 %t20, 16
  %t22 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t21)
  %t23 = icmp ne i32 %t22, 0
  %t24 = icmp eq i1 %t23, 0
  br i1 %t24, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t25 = load i64, i64* %t0
  %t26 = add i64 %t25, 16
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t26, i32 1)
  %t27 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t28 = call i64 @__hmje_checked_add_u64(i64 %t27, i64 1)
  store i64 %t28, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t29 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t30 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t29)
  store i64 %t30, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t31 = call i64 @hmje_async_plat_global_condition()
  call void @hmje_async_plat_cond_signal(i64 %t31)
  br label %hmir_normalized_7
hmir_normalized_7:
  %t32 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t32)
  %t33 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___c_a_n_c_e_l___o_w_n_e_r__a_d_d_r_e_s_s_i_3_2(i64 %t33, i32 1)
  call void @hmje_async_host_wake()
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l___a_d_d_r_e_s_s__u_6_4(i64 %h_a_n_d_l_e___a_d_d_r_e_s_s) noredzone {
entry:
  %t0 = alloca i64
  store i64 %h_a_n_d_l_e___a_d_d_r_e_s_s, i64* %t0
  %t1 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l__a_d_d_r_e_s_s(i64 %t1)
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___c_a_n_c_e_l_l_e_d__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t4
  %t5 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t5)
  %t6 = load i64, i64* %t4
  %t7 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t6)
  store i64 %t7, i64* %t3
  %t8 = load i64, i64* %t3
  %t9 = icmp ne i64 %t8, 0
  store i1 %t9, i1* %t2
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t10 = load i64, i64* %t3
  %t11 = add i64 %t10, 16
  %t12 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t11)
  %t13 = icmp ne i32 %t12, 0
  store i1 %t13, i1* %t2
  br label %hmir_normalized_1
hmir_normalized_1:
  %t14 = load i1, i1* %t2
  store i1 %t14, i1* %t1
  br i1 %t14, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t15 = load i64, i64* %t3
  %t16 = add i64 %t15, 24
  %t17 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t16)
  %t18 = icmp eq i32 %t17, 0
  store i1 %t18, i1* %t1
  br label %hmir_normalized_3
hmir_normalized_3:
  %t19 = load i1, i1* %t1
  %t20 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t19)
  store i32 %t20, i32* %t0
  %t21 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t21)
  %t22 = load i32, i32* %t0
  ret i32 %t22
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_a_n_c_e_l_l_a_t_i_o_n___s_h_i_e_l_d___e_n_t_e_r__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t1
  %t2 = load i64, i64* %t1
  %t3 = icmp eq i64 %t2, 0
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @abort()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t1
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t5)
  store i64 %t6, i64* %t0
  %t7 = load i64, i64* %t0
  %t8 = icmp eq i64 %t7, 0
  br i1 %t8, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t9 = call i64 @hmje_async_plat_calloc(i64 1, i64 56)
  store i64 %t9, i64* %t0
  %t10 = load i64, i64* %t0
  %t11 = icmp eq i64 %t10, 0
  br i1 %t11, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t12 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t12)
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_4
hmir_normalized_4:
  %t13 = load i64, i64* %t0
  %t14 = add i64 %t13, 0
  %t15 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t14, i64 %t15)
  %t16 = load i64, i64* %t0
  %t17 = add i64 %t16, 48
  %t18 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t17, i64 %t18)
  %t19 = load i64, i64* %t0
  store i64 %t19, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  br label %hmir_normalized_5
hmir_normalized_5:
  %t20 = load i64, i64* %t0
  %t21 = add i64 %t20, 24
  %t22 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t21)
  %t23 = zext i32 %t22 to i64
  %t24 = icmp eq i64 %t23, 4294967295
  br i1 %t24, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t25 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t25)
  call void @abort()
  br label %hmir_normalized_7
hmir_normalized_7:
  %t26 = load i64, i64* %t0
  %t27 = add i64 %t26, 24
  %t28 = load i64, i64* %t0
  %t29 = add i64 %t28, 24
  %t30 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t29)
  %t31 = call i32 @__hmje_checked_add_u32(i32 %t30, i32 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t27, i32 %t31)
  %t32 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t32)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_c_a_n_c_e_l_l_a_t_i_o_n___s_h_i_e_l_d___e_x_i_t__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  %t4 = load i64, i64* %t3
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @abort()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t6 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t6)
  %t7 = load i64, i64* %t3
  %t8 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t7)
  store i64 %t8, i64* %t2
  %t9 = load i64, i64* %t2
  %t10 = icmp eq i64 %t9, 0
  store i1 %t10, i1* %t1
  br i1 %t10, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t11 = load i64, i64* %t2
  %t12 = add i64 %t11, 24
  %t13 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t12)
  %t14 = icmp eq i32 %t13, 0
  store i1 %t14, i1* %t1
  br label %hmir_normalized_3
hmir_normalized_3:
  %t15 = load i1, i1* %t1
  br i1 %t15, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t16 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t16)
  call void @abort()
  br label %hmir_normalized_5
hmir_normalized_5:
  %t17 = load i64, i64* %t2
  %t18 = add i64 %t17, 24
  %t19 = load i64, i64* %t2
  %t20 = add i64 %t19, 24
  %t21 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t20)
  %t22 = call i32 @__hmje_checked_sub_u32(i32 %t21, i32 1)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_3_2__a_d_d_r_e_s_s_u_3_2(i64 %t18, i32 %t22)
  %t23 = load i64, i64* %t2
  %t24 = add i64 %t23, 24
  %t25 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_U_3_2__a_d_d_r_e_s_s(i64 %t24)
  %t26 = icmp eq i32 %t25, 0
  store i1 %t26, i1* %t0
  br i1 %t26, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t27 = load i64, i64* %t2
  %t28 = add i64 %t27, 16
  %t29 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t28)
  %t30 = icmp ne i32 %t29, 0
  store i1 %t30, i1* %t0
  br label %hmir_normalized_7
hmir_normalized_7:
  %t31 = load i1, i1* %t0
  br i1 %t31, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t32 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t33 = call i64 @__hmje_checked_add_u64(i64 %t32, i64 1)
  store i64 %t33, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t34 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t35 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t34)
  store i64 %t35, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t36 = call i64 @hmje_async_plat_global_condition()
  call void @hmje_async_plat_cond_signal(i64 %t36)
  br label %hmir_normalized_9
hmir_normalized_9:
  %t37 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t37)
  call void @hmje_async_host_wake()
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___s_e_t___f_a_i_l_u_r_e__a_d_d_r_e_s_s_i_6_4(i64 %h_a_n_d_l_e, i64 %s_t_a_t_u_s) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t4
  store i64 %s_t_a_t_u_s, i64* %t3
  %t5 = load i64, i64* %t3
  store i64 %t5, i64* %t2
  %t6 = load i64, i64* %t4
  %t7 = icmp eq i64 %t6, 0
  store i1 %t7, i1* %t1
  br i1 %t7, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t8 = load i64, i64* %t2
  %t9 = icmp eq i64 %t8, 0
  store i1 %t9, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t10 = load i1, i1* %t1
  br i1 %t10, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret void
hmir_normalized_3:
  %t11 = load i64, i64* %t2
  %t12 = icmp sgt i64 %t11, 0
  br i1 %t12, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t13 = load i64, i64* %t2
  %t14 = call i64 @__hmje_checked_sub_i64(i64 0, i64 %t13)
  store i64 %t14, i64* %t2
  br label %hmir_normalized_5
hmir_normalized_5:
  %t15 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t15)
  %t16 = load i64, i64* %t4
  %t17 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t16)
  store i64 %t17, i64* %t0
  %t18 = load i64, i64* %t0
  %t19 = icmp eq i64 %t18, 0
  br i1 %t19, label %hmir_normalized_6, label %hmir_normalized_9
hmir_normalized_6:
  %t20 = call i64 @hmje_async_plat_calloc(i64 1, i64 56)
  store i64 %t20, i64* %t0
  %t21 = load i64, i64* %t0
  %t22 = icmp eq i64 %t21, 0
  br i1 %t22, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t23 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t23)
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_8
hmir_normalized_8:
  %t24 = load i64, i64* %t0
  %t25 = add i64 %t24, 0
  %t26 = load i64, i64* %t4
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t25, i64 %t26)
  %t27 = load i64, i64* %t0
  %t28 = add i64 %t27, 48
  %t29 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t28, i64 %t29)
  %t30 = load i64, i64* %t0
  store i64 %t30, i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s
  br label %hmir_normalized_9
hmir_normalized_9:
  %t31 = load i64, i64* %t0
  %t32 = add i64 %t31, 40
  %t33 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t32)
  %t34 = icmp eq i64 %t33, 0
  br i1 %t34, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t35 = load i64, i64* %t0
  %t36 = add i64 %t35, 40
  %t37 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_6_4__a_d_d_r_e_s_s_i_6_4(i64 %t36, i64 %t37)
  %t38 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t39 = call i64 @__hmje_checked_add_u64(i64 %t38, i64 1)
  store i64 %t39, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t40 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t41 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t40)
  store i64 %t41, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t42 = call i64 @hmje_async_plat_global_condition()
  call void @hmje_async_plat_cond_signal(i64 %t42)
  br label %hmir_normalized_11
hmir_normalized_11:
  %t43 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t43)
  call void @hmje_async_host_wake()
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t3
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t5)
  store i64 %t6, i64* %t2
  store i64 0, i64* %t1
  %t7 = load i64, i64* %t2
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t9 = load i64, i64* %t2
  %t10 = add i64 %t9, 40
  %t11 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t10)
  store i64 %t11, i64* %t1
  br label %hmir_normalized_2
hmir_normalized_1:
  store i64 0, i64* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t12 = load i64, i64* %t1
  store i64 %t12, i64* %t0
  %t13 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t13)
  %t14 = load i64, i64* %t0
  ret i64 %t14
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___t_a_k_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t4)
  %t5 = load i64, i64* %t3
  %t6 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_f_i_n_d___h_a_n_d_l_e___l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t5)
  store i64 %t6, i64* %t2
  store i64 0, i64* %t1
  %t7 = load i64, i64* %t2
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t9 = load i64, i64* %t2
  %t10 = add i64 %t9, 40
  %t11 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t10)
  store i64 %t11, i64* %t1
  br label %hmir_normalized_2
hmir_normalized_1:
  store i64 0, i64* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t12 = load i64, i64* %t1
  store i64 %t12, i64* %t0
  %t13 = load i64, i64* %t2
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t15 = load i64, i64* %t2
  %t16 = add i64 %t15, 40
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_6_4__a_d_d_r_e_s_s_i_6_4(i64 %t16, i64 0)
  br label %hmir_normalized_4
hmir_normalized_4:
  %t17 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t17)
  %t18 = load i64, i64* %t0
  ret i64 %t18
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_o_r_g_e_t__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  %t4 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___c_a_n_c_e_l___o_w_n_e_r__a_d_d_r_e_s_s_i_3_2(i64 %t4, i32 0)
  %t5 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_d_b___f_o_r_g_e_t___c_h_i_l_d__a_d_d_r_e_s_s(i64 %t5)
  %t6 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t6)
  %t7 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___h_a_n_d_l_e_s to i64
  store i64 %t7, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_0:
  %t8 = load i64, i64* %t2
  %t9 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t8)
  %t10 = icmp ne i64 %t9, 0
  store i1 %t10, i1* %t1
  br i1 %t10, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t11 = load i64, i64* %t2
  %t12 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t11)
  %t13 = add i64 %t12, 0
  %t14 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t13)
  %t15 = load i64, i64* %t3
  %t16 = icmp ne i64 %t14, %t15
  store i1 %t16, i1* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t17 = load i1, i1* %t1
  br i1 %t17, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t18 = load i64, i64* %t2
  %t19 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t18)
  %t20 = add i64 %t19, 48
  store i64 %t20, i64* %t2
  br label %hmir_normalized_0
hmir_normalized_4:
  %t21 = load i64, i64* %t2
  %t22 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t21)
  store i64 %t22, i64* %t0
  %t23 = load i64, i64* %t0
  %t24 = icmp ne i64 %t23, 0
  br i1 %t24, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t25 = load i64, i64* %t2
  %t26 = load i64, i64* %t0
  %t27 = add i64 %t26, 48
  %t28 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t27)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t25, i64 %t28)
  br label %hmir_normalized_6
hmir_normalized_6:
  %t29 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t29)
  %t30 = load i64, i64* %t0
  call void @free(i64 %t30)
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___p_o_l_l___o_n_c_e__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = call i32 @hmje_async_plat_poll(i64 %t1)
  ret i32 %t2
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___d_e_s_t_r_o_y__a_d_d_r_e_s_s(i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t2
  %t3 = load i64, i64* %t2
  %t4 = icmp eq i64 %t3, 0
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret void
hmir_normalized_1:
  %t5 = load i64, i64* %t2
  store i64 %t5, i64* %t1
  %t6 = load i64, i64* %t1
  %t7 = add i64 %t6, 8
  %t8 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t7)
  store i64 %t8, i64* %t0
  %t9 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_o_r_g_e_t__a_d_d_r_e_s_s(i64 %t9)
  %t10 = load i64, i64* %t0
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t12 = load i64, i64* %t0
  %t13 = load i64, i64* %t2
  call void @hmje_async_plat_entry(i64 %t12, i64 %t13)
  br label %hmir_normalized_3
hmir_normalized_3:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___r_e_l_e_a_s_e___n_o_d_e__a_d_d_r_e_s_s(i64 %n_o_d_e) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  store i64 %n_o_d_e, i64* %t1
  %t2 = load i64, i64* %t1
  %t3 = add i64 %t2, 0
  %t4 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t3)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___d_e_s_t_r_o_y__a_d_d_r_e_s_s(i64 %t4)
  %t5 = load i64, i64* %t1
  %t6 = add i64 %t5, 16
  %t7 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t6)
  %t8 = icmp ne i64 %t7, 0
  store i1 %t8, i1* %t0
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t9 = load i64, i64* %t1
  %t10 = add i64 %t9, 8
  %t11 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t10)
  %t12 = icmp ne i64 %t11, 0
  store i1 %t12, i1* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t13 = load i1, i1* %t0
  br i1 %t13, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t14 = load i64, i64* %t1
  %t15 = add i64 %t14, 16
  %t16 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t15)
  %t17 = load i64, i64* %t1
  %t18 = add i64 %t17, 8
  %t19 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_U_6_4__a_d_d_r_e_s_s(i64 %t18)
  call void @hmje_async_plat_cleanup(i64 %t16, i64 %t19)
  br label %hmir_normalized_3
hmir_normalized_3:
  %t20 = load i64, i64* %t1
  call void @free(i64 %t20)
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___s_h_u_t_d_o_w_n__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___h_e_a_d
  store i64 %t2, i64* %t1
  store i64 0, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___h_e_a_d
  store i64 0, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___t_a_i_l
  br label %hmir_normalized_0
hmir_normalized_0:
  %t3 = load i64, i64* %t1
  %t4 = icmp ne i64 %t3, 0
  br i1 %t4, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t5 = load i64, i64* %t1
  %t6 = add i64 %t5, 24
  %t7 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t6)
  store i64 %t7, i64* %t0
  %t8 = load i64, i64* %t1
  %t9 = add i64 %t8, 0
  %t10 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t9)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l__a_d_d_r_e_s_s(i64 %t10)
  %t11 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___r_e_l_e_a_s_e___n_o_d_e__a_d_d_r_e_s_s(i64 %t11)
  %t12 = load i64, i64* %t0
  store i64 %t12, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_2:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___a_d_d__a_d_d_r_e_s_s_u_6_4_u_6_4(i64 %h_a_n_d_l_e, i64 %c_l_o_s_u_r_e___c_o_n_t_e_x_t, i64 %c_l_o_s_u_r_e___r_e_l_e_a_s_e___a_d_d_r_e_s_s) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %h_a_n_d_l_e, i64* %t3
  store i64 %c_l_o_s_u_r_e___c_o_n_t_e_x_t, i64* %t2
  store i64 %c_l_o_s_u_r_e___r_e_l_e_a_s_e___a_d_d_r_e_s_s, i64* %t1
  %t4 = load i64, i64* %t3
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @abort()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t6 = call i64 @hmje_async_plat_calloc(i64 1, i64 32)
  store i64 %t6, i64* %t0
  %t7 = load i64, i64* %t0
  %t8 = icmp eq i64 %t7, 0
  br i1 %t8, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_3
hmir_normalized_3:
  %t9 = load i64, i64* %t0
  %t10 = add i64 %t9, 0
  %t11 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t10, i64 %t11)
  %t12 = load i64, i64* %t0
  %t13 = add i64 %t12, 8
  %t14 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_U_6_4__a_d_d_r_e_s_s_u_6_4(i64 %t13, i64 %t14)
  %t15 = load i64, i64* %t0
  %t16 = add i64 %t15, 16
  %t17 = load i64, i64* %t1
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t16, i64 %t17)
  %t18 = load i64, i64* %t3
  %t19 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___p_o_l_l___o_n_c_e__a_d_d_r_e_s_s(i64 %t18)
  %t20 = icmp ne i32 %t19, 0
  br i1 %t20, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t21 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___r_e_l_e_a_s_e___n_o_d_e__a_d_d_r_e_s_s(i64 %t21)
  ret void
hmir_normalized_5:
  %t22 = load i32, i32* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___a_t_e_x_i_t___r_e_g_i_s_t_e_r_e_d
  %t23 = icmp ne i32 %t22, 0
  %t24 = icmp eq i1 %t23, 0
  br i1 %t24, label %hmir_normalized_6, label %hmir_normalized_9
hmir_normalized_6:
  %t25 = ptrtoint void ()* @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___s_h_u_t_d_o_w_n__void to i64
  %t26 = call i32 @hmje_async_plat_atexit(i64 %t25)
  %t27 = icmp ne i32 %t26, 0
  br i1 %t27, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  call void @abort()
  br label %hmir_normalized_8
hmir_normalized_8:
  store i32 1, i32* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___a_t_e_x_i_t___r_e_g_i_s_t_e_r_e_d
  br label %hmir_normalized_9
hmir_normalized_9:
  %t28 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___t_a_i_l
  %t29 = icmp eq i64 %t28, 0
  br i1 %t29, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t30 = load i64, i64* %t0
  store i64 %t30, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___h_e_a_d
  br label %hmir_normalized_12
hmir_normalized_11:
  %t31 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___t_a_i_l
  %t32 = add i64 %t31, 24
  %t33 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t32, i64 %t33)
  br label %hmir_normalized_12
hmir_normalized_12:
  %t34 = load i64, i64* %t0
  store i64 %t34, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___t_a_i_l
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___p_o_l_l__void() noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i32
  store i32 1, i32* %t4
  %t5 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t5)
  %t6 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  store i64 %t6, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n
  %t7 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t7)
  %t8 = ptrtoint i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___h_e_a_d to i64
  store i64 %t8, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_0:
  %t9 = load i64, i64* %t3
  %t10 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t9)
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %hmir_normalized_1, label %hmir_normalized_6
hmir_normalized_1:
  %t12 = load i64, i64* %t3
  %t13 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t12)
  store i64 %t13, i64* %t2
  %t14 = load i64, i64* %t2
  %t15 = add i64 %t14, 0
  %t16 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t15)
  %t17 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___p_o_l_l___o_n_c_e__a_d_d_r_e_s_s(i64 %t16)
  %t18 = icmp ne i32 %t17, 0
  %t19 = icmp eq i1 %t18, 0
  br i1 %t19, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t20 = load i64, i64* %t2
  %t21 = add i64 %t20, 0
  %t22 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t21)
  %t23 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___b_l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t22)
  %t24 = icmp ne i32 %t23, 0
  %t25 = icmp eq i1 %t24, 0
  br i1 %t25, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  store i32 0, i32* %t4
  br label %hmir_normalized_4
hmir_normalized_4:
  %t26 = load i64, i64* %t2
  %t27 = add i64 %t26, 24
  store i64 %t27, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_5:
  %t28 = load i64, i64* %t3
  %t29 = load i64, i64* %t2
  %t30 = add i64 %t29, 24
  %t31 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t30)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t28, i64 %t31)
  %t32 = load i64, i64* %t2
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___r_e_l_e_a_s_e___n_o_d_e__a_d_d_r_e_s_s(i64 %t32)
  br label %hmir_normalized_0
hmir_normalized_6:
  store i64 0, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___t_a_i_l
  %t33 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___h_e_a_d
  store i64 %t33, i64* %t1
  br label %hmir_normalized_7
hmir_normalized_7:
  %t34 = load i64, i64* %t1
  %t35 = icmp ne i64 %t34, 0
  br i1 %t35, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t36 = load i64, i64* %t1
  store i64 %t36, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___t_a_i_l
  %t37 = load i64, i64* %t1
  %t38 = add i64 %t37, 24
  %t39 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t38)
  store i64 %t39, i64* %t1
  br label %hmir_normalized_7
hmir_normalized_9:
  %t40 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___u_n_s_t_r_u_c_t_u_r_e_d___h_e_a_d
  %t41 = icmp eq i64 %t40, 0
  br i1 %t41, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  ret i32 2
hmir_normalized_11:
  store i32 0, i32* %t0
  %t42 = load i32, i32* %t4
  %t43 = icmp ne i32 %t42, 0
  br i1 %t43, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  store i32 1, i32* %t0
  br label %hmir_normalized_14
hmir_normalized_13:
  store i32 0, i32* %t0
  br label %hmir_normalized_14
hmir_normalized_14:
  %t44 = load i32, i32* %t0
  ret i32 %t44
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___t_i_c_k__void() noredzone {
entry:
  %t0 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___p_o_l_l__void()
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___c_r_e_a_t_e__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = call i64 @hmje_async_plat_calloc(i64 1, i64 32)
  store i64 %t1, i64* %t0
  %t2 = load i64, i64* %t0
  %t3 = icmp eq i64 %t2, 0
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t4 = load i64, i64* %t0
  ret i64 %t4
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___a_d_d__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %o_p_a_q_u_e___g_r_o_u_p, i64 %h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %o_p_a_q_u_e___g_r_o_u_p, i64* %t4
  store i64 %h_a_n_d_l_e, i64* %t3
  %t5 = load i64, i64* %t4
  store i64 %t5, i64* %t2
  %t6 = load i64, i64* %t2
  %t7 = icmp eq i64 %t6, 0
  store i1 %t7, i1* %t1
  br i1 %t7, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t8 = load i64, i64* %t3
  %t9 = icmp eq i64 %t8, 0
  store i1 %t9, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t10 = load i1, i1* %t1
  br i1 %t10, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  call void @abort()
  br label %hmir_normalized_3
hmir_normalized_3:
  %t11 = call i64 @hmje_async_plat_malloc(i64 16)
  store i64 %t11, i64* %t0
  %t12 = load i64, i64* %t0
  %t13 = icmp eq i64 %t12, 0
  br i1 %t13, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  call void @hmje_async_plat_trap()
  br label %hmir_normalized_5
hmir_normalized_5:
  %t14 = load i64, i64* %t0
  %t15 = add i64 %t14, 0
  %t16 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t15, i64 %t16)
  %t17 = load i64, i64* %t0
  %t18 = add i64 %t17, 8
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t18, i64 0)
  %t19 = load i64, i64* %t2
  %t20 = add i64 %t19, 8
  %t21 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t20)
  %t22 = icmp eq i64 %t21, 0
  br i1 %t22, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t23 = load i64, i64* %t2
  %t24 = add i64 %t23, 0
  %t25 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t24, i64 %t25)
  br label %hmir_normalized_8
hmir_normalized_7:
  %t26 = load i64, i64* %t2
  %t27 = add i64 %t26, 8
  %t28 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t27)
  %t29 = add i64 %t28, 8
  %t30 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t29, i64 %t30)
  br label %hmir_normalized_8
hmir_normalized_8:
  %t31 = load i64, i64* %t2
  %t32 = add i64 %t31, 8
  %t33 = load i64, i64* %t0
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t32, i64 %t33)
  ret void
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___p_o_l_l__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %o_p_a_q_u_e___g_r_o_u_p, i64 %p_a_r_e_n_t___h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i1
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i32
  %t9 = alloca i1
  %t10 = alloca i1
  %t11 = alloca i64
  %t12 = alloca i32
  %t13 = alloca i1
  %t14 = alloca i32
  %t15 = alloca i1
  %t16 = alloca i64
  %t17 = alloca i64
  %t18 = alloca i64
  store i64 %o_p_a_q_u_e___g_r_o_u_p, i64* %t18
  store i64 %p_a_r_e_n_t___h_a_n_d_l_e, i64* %t17
  %t19 = load i64, i64* %t18
  store i64 %t19, i64* %t16
  %t20 = load i64, i64* %t16
  %t21 = icmp eq i64 %t20, 0
  br i1 %t21, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @abort()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t22 = load i64, i64* %t17
  %t23 = icmp ne i64 %t22, 0
  store i1 %t23, i1* %t15
  br i1 %t23, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t24 = load i64, i64* %t17
  %t25 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___c_a_n_c_e_l_l_e_d__a_d_d_r_e_s_s(i64 %t24)
  %t26 = icmp ne i32 %t25, 0
  store i1 %t26, i1* %t15
  br label %hmir_normalized_3
hmir_normalized_3:
  %t27 = load i1, i1* %t15
  %t28 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t27)
  store i32 %t28, i32* %t14
  %t29 = load i64, i64* %t17
  %t30 = icmp ne i64 %t29, 0
  store i1 %t30, i1* %t13
  br i1 %t30, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t31 = load i64, i64* %t17
  %t32 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s(i64 %t31)
  %t33 = icmp ne i64 %t32, 0
  store i1 %t33, i1* %t13
  br label %hmir_normalized_5
hmir_normalized_5:
  %t34 = load i1, i1* %t13
  %t35 = call i32 @hmje_fn_A_s_y_n_c_B_o_o_l__b_o_o_l(i1 %t34)
  store i32 %t35, i32* %t12
  %t36 = load i64, i64* %t16
  %t37 = add i64 %t36, 0
  %t38 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t37)
  store i64 %t38, i64* %t11
  br label %hmir_normalized_6
hmir_normalized_6:
  %t39 = load i64, i64* %t11
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %hmir_normalized_7, label %hmir_normalized_14
hmir_normalized_7:
  %t41 = load i32, i32* %t14
  %t42 = icmp ne i32 %t41, 0
  store i1 %t42, i1* %t10
  br i1 %t42, label %hmir_normalized_9, label %hmir_normalized_8
hmir_normalized_8:
  %t43 = load i32, i32* %t12
  %t44 = icmp ne i32 %t43, 0
  store i1 %t44, i1* %t10
  br label %hmir_normalized_9
hmir_normalized_9:
  %t45 = load i1, i1* %t10
  store i1 %t45, i1* %t9
  br i1 %t45, label %hmir_normalized_11, label %hmir_normalized_10
hmir_normalized_10:
  %t46 = load i64, i64* %t16
  %t47 = add i64 %t46, 16
  %t48 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t47)
  %t49 = icmp ne i64 %t48, 0
  store i1 %t49, i1* %t9
  br label %hmir_normalized_11
hmir_normalized_11:
  %t50 = load i1, i1* %t9
  br i1 %t50, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t51 = load i64, i64* %t11
  %t52 = add i64 %t51, 0
  %t53 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t52)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l__a_d_d_r_e_s_s(i64 %t53)
  br label %hmir_normalized_13
hmir_normalized_13:
  %t54 = load i64, i64* %t11
  %t55 = add i64 %t54, 8
  %t56 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t55)
  store i64 %t56, i64* %t11
  br label %hmir_normalized_6
hmir_normalized_14:
  store i32 1, i32* %t8
  %t57 = load i64, i64* %t16
  %t58 = add i64 %t57, 0
  store i64 %t58, i64* %t7
  br label %hmir_normalized_15
hmir_normalized_15:
  %t59 = load i64, i64* %t7
  %t60 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t59)
  %t61 = icmp ne i64 %t60, 0
  br i1 %t61, label %hmir_normalized_16, label %hmir_normalized_27
hmir_normalized_16:
  %t62 = load i64, i64* %t7
  %t63 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t62)
  store i64 %t63, i64* %t6
  %t64 = load i64, i64* %t6
  %t65 = add i64 %t64, 0
  %t66 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t65)
  %t67 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___p_o_l_l___o_n_c_e__a_d_d_r_e_s_s(i64 %t66)
  %t68 = icmp ne i32 %t67, 0
  %t69 = icmp eq i1 %t68, 0
  br i1 %t69, label %hmir_normalized_17, label %hmir_normalized_20
hmir_normalized_17:
  %t70 = load i64, i64* %t6
  %t71 = add i64 %t70, 0
  %t72 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t71)
  %t73 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___b_l_o_c_k_e_d__a_d_d_r_e_s_s(i64 %t72)
  %t74 = icmp ne i32 %t73, 0
  %t75 = icmp eq i1 %t74, 0
  br i1 %t75, label %hmir_normalized_18, label %hmir_normalized_19
hmir_normalized_18:
  store i32 0, i32* %t8
  br label %hmir_normalized_19
hmir_normalized_19:
  %t76 = load i64, i64* %t6
  %t77 = add i64 %t76, 8
  store i64 %t77, i64* %t7
  br label %hmir_normalized_15
hmir_normalized_20:
  %t78 = load i64, i64* %t6
  %t79 = add i64 %t78, 0
  %t80 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t79)
  %t81 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s(i64 %t80)
  store i64 %t81, i64* %t5
  %t82 = load i64, i64* %t16
  %t83 = add i64 %t82, 16
  %t84 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t83)
  %t85 = icmp eq i64 %t84, 0
  store i1 %t85, i1* %t4
  br i1 %t85, label %hmir_normalized_21, label %hmir_normalized_22
hmir_normalized_21:
  %t86 = load i64, i64* %t5
  %t87 = icmp ne i64 %t86, 0
  store i1 %t87, i1* %t4
  br label %hmir_normalized_22
hmir_normalized_22:
  %t88 = load i1, i1* %t4
  br i1 %t88, label %hmir_normalized_23, label %hmir_normalized_24
hmir_normalized_23:
  %t89 = load i64, i64* %t16
  %t90 = add i64 %t89, 16
  %t91 = load i64, i64* %t5
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_6_4__a_d_d_r_e_s_s_i_6_4(i64 %t90, i64 %t91)
  br label %hmir_normalized_24
hmir_normalized_24:
  %t92 = load i64, i64* %t6
  %t93 = add i64 %t92, 0
  %t94 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t93)
  %t95 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___c_a_n_c_e_l_l_e_d__a_d_d_r_e_s_s(i64 %t94)
  %t96 = icmp ne i32 %t95, 0
  br i1 %t96, label %hmir_normalized_25, label %hmir_normalized_26
hmir_normalized_25:
  %t97 = load i64, i64* %t16
  %t98 = add i64 %t97, 24
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_I_3_2__a_d_d_r_e_s_s_i_3_2(i64 %t98, i32 1)
  br label %hmir_normalized_26
hmir_normalized_26:
  %t99 = load i64, i64* %t7
  %t100 = load i64, i64* %t6
  %t101 = add i64 %t100, 8
  %t102 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t101)
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t99, i64 %t102)
  %t103 = load i64, i64* %t6
  %t104 = add i64 %t103, 0
  %t105 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t104)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___d_e_s_t_r_o_y__a_d_d_r_e_s_s(i64 %t105)
  %t106 = load i64, i64* %t6
  call void @free(i64 %t106)
  br label %hmir_normalized_15
hmir_normalized_27:
  %t107 = load i64, i64* %t16
  %t108 = add i64 %t107, 8
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t108, i64 0)
  %t109 = load i64, i64* %t16
  %t110 = add i64 %t109, 0
  %t111 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t110)
  store i64 %t111, i64* %t3
  br label %hmir_normalized_28
hmir_normalized_28:
  %t112 = load i64, i64* %t3
  %t113 = icmp ne i64 %t112, 0
  br i1 %t113, label %hmir_normalized_29, label %hmir_normalized_30
hmir_normalized_29:
  %t114 = load i64, i64* %t16
  %t115 = add i64 %t114, 8
  %t116 = load i64, i64* %t3
  call void @hmje_fn_A_s_y_n_c_W_r_i_t_e_A_d_d_r_e_s_s__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t115, i64 %t116)
  %t117 = load i64, i64* %t3
  %t118 = add i64 %t117, 8
  %t119 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t118)
  store i64 %t119, i64* %t3
  br label %hmir_normalized_28
hmir_normalized_30:
  %t120 = load i64, i64* %t16
  %t121 = add i64 %t120, 0
  %t122 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t121)
  %t123 = icmp ne i64 %t122, 0
  store i1 %t123, i1* %t2
  br i1 %t123, label %hmir_normalized_31, label %hmir_normalized_32
hmir_normalized_31:
  %t124 = load i64, i64* %t16
  %t125 = add i64 %t124, 16
  %t126 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t125)
  %t127 = icmp ne i64 %t126, 0
  store i1 %t127, i1* %t2
  br label %hmir_normalized_32
hmir_normalized_32:
  %t128 = load i1, i1* %t2
  br i1 %t128, label %hmir_normalized_33, label %hmir_normalized_37
hmir_normalized_33:
  %t129 = load i64, i64* %t16
  %t130 = add i64 %t129, 0
  %t131 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t130)
  store i64 %t131, i64* %t1
  br label %hmir_normalized_34
hmir_normalized_34:
  %t132 = load i64, i64* %t1
  %t133 = icmp ne i64 %t132, 0
  br i1 %t133, label %hmir_normalized_35, label %hmir_normalized_36
hmir_normalized_35:
  %t134 = load i64, i64* %t1
  %t135 = add i64 %t134, 0
  %t136 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t135)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l__a_d_d_r_e_s_s(i64 %t136)
  %t137 = load i64, i64* %t1
  %t138 = add i64 %t137, 8
  %t139 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t138)
  store i64 %t139, i64* %t1
  br label %hmir_normalized_34
hmir_normalized_36:
  br label %hmir_normalized_37
hmir_normalized_37:
  %t140 = load i64, i64* %t16
  %t141 = add i64 %t140, 0
  %t142 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t141)
  %t143 = icmp eq i64 %t142, 0
  br i1 %t143, label %hmir_normalized_38, label %hmir_normalized_39
hmir_normalized_38:
  ret i32 2
hmir_normalized_39:
  store i32 0, i32* %t0
  %t144 = load i32, i32* %t8
  %t145 = icmp ne i32 %t144, 0
  br i1 %t145, label %hmir_normalized_40, label %hmir_normalized_41
hmir_normalized_40:
  store i32 1, i32* %t0
  br label %hmir_normalized_42
hmir_normalized_41:
  store i32 0, i32* %t0
  br label %hmir_normalized_42
hmir_normalized_42:
  %t146 = load i32, i32* %t0
  ret i32 %t146
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___f_i_n_i_s_h__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %o_p_a_q_u_e___g_r_o_u_p, i64 %p_a_r_e_n_t___h_a_n_d_l_e) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i32
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  store i64 %o_p_a_q_u_e___g_r_o_u_p, i64* %t9
  store i64 %p_a_r_e_n_t___h_a_n_d_l_e, i64* %t8
  %t10 = load i64, i64* %t9
  store i64 %t10, i64* %t7
  %t11 = load i64, i64* %t7
  %t12 = icmp eq i64 %t11, 0
  br i1 %t12, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  call void @abort()
  br label %hmir_normalized_1
hmir_normalized_1:
  %t13 = load i64, i64* %t7
  %t14 = add i64 %t13, 16
  %t15 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_I_6_4__a_d_d_r_e_s_s(i64 %t14)
  store i64 %t15, i64* %t6
  %t16 = load i64, i64* %t7
  %t17 = add i64 %t16, 24
  %t18 = call i32 @hmje_fn_A_s_y_n_c_R_e_a_d_I_3_2__a_d_d_r_e_s_s(i64 %t17)
  store i32 %t18, i32* %t5
  %t19 = load i64, i64* %t7
  %t20 = add i64 %t19, 0
  %t21 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t20)
  store i64 %t21, i64* %t4
  br label %hmir_normalized_2
hmir_normalized_2:
  %t22 = load i64, i64* %t4
  %t23 = icmp ne i64 %t22, 0
  br i1 %t23, label %hmir_normalized_3, label %hmir_normalized_10
hmir_normalized_3:
  %t24 = load i64, i64* %t4
  %t25 = add i64 %t24, 8
  %t26 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t25)
  store i64 %t26, i64* %t3
  %t27 = load i64, i64* %t4
  %t28 = add i64 %t27, 0
  %t29 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t28)
  %t30 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s(i64 %t29)
  store i64 %t30, i64* %t2
  %t31 = load i64, i64* %t6
  %t32 = icmp eq i64 %t31, 0
  store i1 %t32, i1* %t1
  br i1 %t32, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t33 = load i64, i64* %t2
  %t34 = icmp ne i64 %t33, 0
  store i1 %t34, i1* %t1
  br label %hmir_normalized_5
hmir_normalized_5:
  %t35 = load i1, i1* %t1
  br i1 %t35, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t36 = load i64, i64* %t2
  store i64 %t36, i64* %t6
  br label %hmir_normalized_7
hmir_normalized_7:
  %t37 = load i64, i64* %t4
  %t38 = add i64 %t37, 0
  %t39 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t38)
  %t40 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___c_a_n_c_e_l_l_e_d__a_d_d_r_e_s_s(i64 %t39)
  %t41 = icmp ne i32 %t40, 0
  br i1 %t41, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  store i32 1, i32* %t5
  br label %hmir_normalized_9
hmir_normalized_9:
  %t42 = load i64, i64* %t4
  %t43 = add i64 %t42, 0
  %t44 = call i64 @hmje_fn_A_s_y_n_c_R_e_a_d_A_d_d_r_e_s_s__a_d_d_r_e_s_s(i64 %t43)
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___d_e_s_t_r_o_y__a_d_d_r_e_s_s(i64 %t44)
  %t45 = load i64, i64* %t4
  call void @free(i64 %t45)
  %t46 = load i64, i64* %t3
  store i64 %t46, i64* %t4
  br label %hmir_normalized_2
hmir_normalized_10:
  %t47 = load i64, i64* %t7
  call void @free(i64 %t47)
  %t48 = load i64, i64* %t8
  %t49 = icmp ne i64 %t48, 0
  br i1 %t49, label %hmir_normalized_11, label %hmir_normalized_19
hmir_normalized_11:
  %t50 = load i64, i64* %t6
  %t51 = icmp ne i64 %t50, 0
  br i1 %t51, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t52 = load i64, i64* %t8
  %t53 = load i64, i64* %t6
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___s_e_t___f_a_i_l_u_r_e__a_d_d_r_e_s_s_i_6_4(i64 %t52, i64 %t53)
  br label %hmir_normalized_18
hmir_normalized_13:
  %t54 = load i32, i32* %t5
  %t55 = icmp ne i32 %t54, 0
  store i1 %t55, i1* %t0
  br i1 %t55, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t56 = load i64, i64* %t8
  %t57 = call i64 @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s(i64 %t56)
  %t58 = icmp eq i64 %t57, 0
  store i1 %t58, i1* %t0
  br label %hmir_normalized_15
hmir_normalized_15:
  %t59 = load i1, i1* %t0
  br i1 %t59, label %hmir_normalized_16, label %hmir_normalized_17
hmir_normalized_16:
  %t60 = load i64, i64* %t8
  call void @hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l__a_d_d_r_e_s_s(i64 %t60)
  br label %hmir_normalized_17
hmir_normalized_17:
  br label %hmir_normalized_18
hmir_normalized_18:
  br label %hmir_normalized_19
hmir_normalized_19:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_b_u_g___q_u_a_n_t_u_m___i_n_i_t_i_a_l_i_z_e__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = getelementptr inbounds [32 x i8], [32 x i8]* @str.121, i64 0, i64 0
  %t6 = ptrtoint i8* %t5 to i64
  %t7 = insertvalue { i64, i64, i64, i64 } undef, i64 %t6, 0
  %t8 = insertvalue { i64, i64, i64, i64 } %t7, i64 32, 1
  %t9 = insertvalue { i64, i64, i64, i64 } %t8, i64 32, 2
  %t10 = insertvalue { i64, i64, i64, i64 } %t9, i64 1, 3
  %t11 = call i64 @hmje_fn_ubb38_uc790_uc5f4_uc8fc_uc18c__t_e_x_t({ i64, i64, i64, i64 } %t10)
  %t12 = call i64 @getenv(i64 %t11)
  store i64 %t12, i64* %t4
  %t13 = load i64, i64* %t4
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %hmir_normalized_0, label %hmir_normalized_6
hmir_normalized_0:
  store i64 0, i64* %t3
  %t15 = load i64, i64* %t4
  store i64 %t15, i64* %t2
  br label %hmir_normalized_1
hmir_normalized_1:
  %t16 = load i64, i64* %t2
  %t17 = call i8 @hmje_fn_A_s_y_n_c_R_e_a_d_U_8__a_d_d_r_e_s_s(i64 %t16)
  %t18 = icmp uge i8 %t17, 48
  store i1 %t18, i1* %t1
  br i1 %t18, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t19 = load i64, i64* %t2
  %t20 = call i8 @hmje_fn_A_s_y_n_c_R_e_a_d_U_8__a_d_d_r_e_s_s(i64 %t19)
  %t21 = icmp ule i8 %t20, 57
  store i1 %t21, i1* %t1
  br label %hmir_normalized_3
hmir_normalized_3:
  %t22 = load i1, i1* %t1
  br i1 %t22, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t23 = load i64, i64* %t3
  %t24 = call i64 @__hmje_checked_mul_u64(i64 %t23, i64 10)
  %t25 = load i64, i64* %t2
  %t26 = call i8 @hmje_fn_A_s_y_n_c_R_e_a_d_U_8__a_d_d_r_e_s_s(i64 %t25)
  %t27 = call i8 @__hmje_checked_sub_u8(i8 %t26, i8 48)
  %t28 = zext i8 %t27 to i64
  %t29 = call i64 @__hmje_checked_add_u64(i64 %t24, i64 %t28)
  store i64 %t29, i64* %t3
  %t30 = load i64, i64* %t2
  store i64 %t30, i64* %t0
  %t31 = load i64, i64* %t0
  %t32 = add i64 %t31, 1
  store i64 %t32, i64* %t2
  br label %hmir_normalized_1
hmir_normalized_5:
  %t33 = load i64, i64* %t3
  store i64 %t33, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_e_b_u_g___q_u_a_n_t_u_m___m_s
  br label %hmir_normalized_6
hmir_normalized_6:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_w_a_i_t___f_o_r___w_a_k_e__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t2)
  br label %hmir_normalized_0
hmir_normalized_0:
  %t3 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t4 = icmp eq i64 %t3, 0
  br i1 %t4, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t5 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___b_l_o_c_k_i_n_g___w_a_i_t___c_o_u_n_t
  %t6 = call i64 @__hmje_checked_add_u64(i64 %t5, i64 1)
  store i64 %t6, i64* @hmje_global_h_m_j_e___a_s_y_n_c___b_l_o_c_k_i_n_g___w_a_i_t___c_o_u_n_t
  %t7 = call i64 @hmje_async_plat_global_condition()
  %t8 = call i64 @hmje_async_plat_global_lock(i64 0)
  %t9 = call i32 @hmje_async_plat_cond_wait(i64 %t7, i64 %t8)
  br label %hmir_normalized_0
hmir_normalized_2:
  %t10 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t11 = call i64 @__hmje_checked_sub_u64(i64 %t10, i64 1)
  store i64 %t11, i64* @hmje_global_h_m_j_e___a_s_y_n_c___p_e_n_d_i_n_g___w_a_k_e_s
  %t12 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t12)
  %t13 = call i64 @hmje_async_plat_global_once(i64 1)
  %t14 = ptrtoint void ()* @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_b_u_g___q_u_a_n_t_u_m___i_n_i_t_i_a_l_i_z_e__void to i64
  call void @hmje_async_plat_once(i64 %t13, i64 %t14)
  %t15 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_e_b_u_g___q_u_a_n_t_u_m___m_s
  %t16 = icmp ne i64 %t15, 0
  br i1 %t16, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t17 = call i64 @hmje_async_plat_monotonic_milliseconds()
  store i64 %t17, i64* %t1
  %t18 = load i64, i64* %t1
  %t19 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_e_b_u_g___q_u_a_n_t_u_m___m_s
  %t20 = call i64 @__hmje_checked_div_u64(i64 %t18, i64 %t19)
  %t21 = call i64 @__hmje_checked_add_u64(i64 %t20, i64 1)
  %t22 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___d_e_b_u_g___q_u_a_n_t_u_m___m_s
  %t23 = call i64 @__hmje_checked_mul_u64(i64 %t21, i64 %t22)
  store i64 %t23, i64* %t0
  %t24 = load i64, i64* %t0
  %t25 = load i64, i64* %t1
  %t26 = call i64 @__hmje_checked_sub_u64(i64 %t24, i64 %t25)
  call void @hmje_async_plat_sleep_ms(i64 %t26)
  br label %hmir_normalized_4
hmir_normalized_4:
  ret void
}
define weak void @hmje_fn_A_s_y_n_c_C_o_r_e_n_o_t_i_f_y___f_r_a_m_e__void() noredzone {
entry:
  %t0 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t0)
  %t1 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n
  %t2 = call i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %t1)
  store i64 %t2, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n
  %t3 = call i64 @hmje_async_plat_global_condition()
  call void @hmje_async_plat_cond_broadcast(i64 %t3)
  %t4 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t4)
  call void @hmje_async_host_wake()
  ret void
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_w_a_k_e___g_e_n_e_r_a_t_i_o_n___s_n_a_p_s_h_o_t__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t1)
  %t2 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  store i64 %t2, i64* %t0
  %t3 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t3)
  %t4 = load i64, i64* %t0
  ret i64 %t4
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_s_l_e_e_p___f_l_a_g_s___l_o_c_k_e_d__void() noredzone {
entry:
  %t0 = alloca i32
  store i32 0, i32* %t0
  %t1 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t2 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n
  %t3 = icmp ne i64 %t1, %t2
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t4 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  store i64 %t4, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n
  %t5 = load i32, i32* %t0
  %t6 = or i32 %t5, 1
  store i32 %t6, i32* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t7 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n
  %t8 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n
  %t9 = icmp ne i64 %t7, %t8
  br i1 %t9, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t10 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n
  store i64 %t10, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n
  %t11 = load i32, i32* %t0
  %t12 = or i32 %t11, 2
  store i32 %t12, i32* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t13 = load i32, i32* %t0
  ret i32 %t13
}
define weak i32 @hmje_fn_A_s_y_n_c_C_o_r_e_s_l_e_e_p___u_n_t_i_l___w_a_k_e___m_s__u_6_4(i64 %t_i_m_e_o_u_t___m_s) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i32
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i32
  %t5 = alloca i32
  %t6 = alloca i32
  %t7 = alloca i64
  store i64 %t_i_m_e_o_u_t___m_s, i64* %t7
  %t8 = call i64 @hmje_async_plat_tls_get(i64 1)
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t10 = load i64, i64* %t7
  call void @hmje_async_plat_sleep_ms(i64 %t10)
  ret i32 0
hmir_normalized_1:
  %t11 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t11)
  %t12 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_s_l_e_e_p___f_l_a_g_s___l_o_c_k_e_d__void()
  store i32 %t12, i32* %t6
  %t13 = load i32, i32* %t6
  %t14 = icmp ne i32 %t13, 0
  br i1 %t14, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t15 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t15)
  %t16 = load i32, i32* %t6
  ret i32 %t16
hmir_normalized_3:
  %t17 = load i64, i64* %t7
  %t18 = icmp eq i64 %t17, 0
  br i1 %t18, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t19 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t19)
  ret i32 0
hmir_normalized_5:
  %t20 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t20)
  %t21 = load i64, i64* %t7
  %t22 = call i32 @hmje_async_host_wait_ms(i64 %t21)
  store i32 %t22, i32* %t5
  %t23 = load i32, i32* %t5
  %t24 = icmp sge i32 %t23, 0
  br i1 %t24, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t25 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t25)
  %t26 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_s_l_e_e_p___f_l_a_g_s___l_o_c_k_e_d__void()
  store i32 %t26, i32* %t4
  %t27 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t27)
  %t28 = load i32, i32* %t4
  %t29 = load i32, i32* %t5
  %t30 = or i32 %t28, %t29
  %t31 = or i32 %t30, 8
  ret i32 %t31
hmir_normalized_7:
  %t32 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t32)
  %t33 = load i64, i64* %t7
  %t34 = call i64 @hmje_async_plat_monotonic_after(i64 %t33)
  store i64 %t34, i64* %t3
  br label %hmir_normalized_8
hmir_normalized_8:
  %t35 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n
  %t36 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___w_a_k_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n
  %t37 = icmp eq i64 %t35, %t36
  store i1 %t37, i1* %t2
  br i1 %t37, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t38 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n
  %t39 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___f_r_a_m_e___g_e_n_e_r_a_t_i_o_n___s_e_e_n
  %t40 = icmp eq i64 %t38, %t39
  store i1 %t40, i1* %t2
  br label %hmir_normalized_10
hmir_normalized_10:
  %t41 = load i1, i1* %t2
  br i1 %t41, label %hmir_normalized_11, label %hmir_normalized_14
hmir_normalized_11:
  %t42 = call i64 @hmje_async_plat_global_condition()
  %t43 = call i64 @hmje_async_plat_global_lock(i64 0)
  %t44 = ptrtoint i64* %t3 to i64
  %t45 = call i32 @hmje_async_plat_condition_wait_until(i64 %t42, i64 %t43, i64 %t44)
  store i32 %t45, i32* %t1
  %t46 = load i32, i32* %t1
  %t47 = icmp eq i32 %t46, 110
  br i1 %t47, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  br label %hmir_normalized_14
hmir_normalized_13:
  br label %hmir_normalized_8
hmir_normalized_14:
  %t48 = call i32 @hmje_fn_A_s_y_n_c_C_o_r_e_s_l_e_e_p___f_l_a_g_s___l_o_c_k_e_d__void()
  store i32 %t48, i32* %t0
  %t49 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t49)
  %t50 = load i32, i32* %t0
  ret i32 %t50
}
define weak i64 @hmje_fn_A_s_y_n_c_C_o_r_e_d_e_b_u_g___b_l_o_c_k_i_n_g___w_a_i_t___c_o_u_n_t__void() noredzone {
entry:
  %t0 = alloca i64
  %t1 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_lock(i64 %t1)
  %t2 = load i64, i64* @hmje_global_h_m_j_e___a_s_y_n_c___b_l_o_c_k_i_n_g___w_a_i_t___c_o_u_n_t
  store i64 %t2, i64* %t0
  %t3 = call i64 @hmje_async_plat_global_lock(i64 0)
  call void @hmje_async_plat_mutex_unlock(i64 %t3)
  %t4 = load i64, i64* %t0
  ret i64 %t4
}
define weak i64 @hmje_fn_A_s_y_n_c_N_e_x_t_U_6_4__u_6_4(i64 %v) noredzone {
entry:
  %t0 = alloca i64
  store i64 %v, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___7_9_5_0_2_9_9_4_9_2_9_4_4_9_5_7_1_8_9___uba54_ubaa8_ub9ac_uc790_uc5f0_uc218_6_4_ucd5c_ub300
  %t3 = icmp eq i64 %t1, %t2
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t4 = load i64, i64* %t0
  %t5 = call i64 @__hmje_checked_add_u64(i64 %t4, i64 1)
  ret i64 %t5
}
declare i64 @hmje_arch_syscall3(i64, i64, i64, i64)
%hmje_t_7e8f0f19ba1b8dbd = type { { i64, i64, i64 }, { i64, i64, i64 }, i1 }
%hmje_t_e388ce766b873bdd = type { i32, i16, i16, i16, i16, i16, i32, i32, i32, i16, i16 }
%hmje_t_ed39cf38118284ef = type { i1, %hmje_t_e476b05c61172463, %hmje_t_e476b05c61172463, i64, i64, i64, i64 }
%hmje_t_f0fd09993c119fb0 = type { i64, { i64, i64, i64, i64 }, { i64, i64, i64, i64 }, { i64, i64, i64, i64 } }
%hmje_t_b19493c9079d25f4 = type { i64, i1, double, { i64, i64, i64, i64 }, { i64, i64, i64 }, { i64, i64, i64 }, { i64, i64, i64 } }
%hmje_t_fa893e56645eba00 = type { i64, i64, i64, i1 }
%hmje_t_ffe11a6837a76548 = type { i1, %hmje_t_b19493c9079d25f4, i64, i64, { i64, i64, i64, i64 } }
%hmje_t_a013509986144e77 = type { i32, i8, i8, i8, i8 }
%hmje_t_4adfc989bb5b11f1 = type { i32, i32, i8, i8 }
%hmje_t_22c0f65bb9d4fd47 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%hmje_t_8d638407f2730bf4 = type { i1, %hmje_t_5ba809c3bb7c0ca8 }
%hmje_t_9802b69f91667db4 = type { i1, i64, i64, { i64, i64, i64 }, { i64, i64, i64, i64 } }
%hmje_t_3927cb0d882c495d = type { i64, i64, i1 }
%hmje_t_75228070138d2ba1 = type { i1, i64, i64, { i64, i64, i64, i64 } }
%hmje_t_cdc19d6a8e3b589 = type { i1, { i64, i64, i64, i64 }, i64, i64, { i64, i64, i64, i64 } }
%hmje_t_541a80858d4c77c3 = type { i1, { i64, i64, i64, i64 }, { i64, i64, i64, i64 }, { i64, i64, i64, i64 } }
%hmje_t_5ba809c3bb7c0ca8 = type { { i64, i64, i64, i64 }, %hmje_t_e476b05c61172463, i64, i64, i64 }
%hmje_t_97fd9624b38c65cc = type { i1, i1, i64 }
%hmje_t_1b4f77e0058594f6 = type { i1, %hmje_t_b19493c9079d25f4 }
%hmje_t_eed5c1c0679e12db = type { %hmje_t_e476b05c61172463, i64, i64, i32 }
%hmje_t_74345530e78726e5 = type { %hmje_t_fa893e56645eba00, i64 }
declare void @hmje_async_channel_notify(i64, i64)
declare void @hmje_async_channel_destroy(i64)
declare i64 @hmje_async_limit_create(i64)
declare void @hmje_async_limit_acquire(i64, i64)
declare void @hmje_async_permit_release(i64)
declare i64 @hmje_async_limit_destroy(i64)
declare i32 @pthread_create(i64, i64, i64, i64)
declare i32 @pthread_join(i64, i64)
declare i32 @pthread_detach(i64)
declare i64 @hmje_platform_performance_cpu_count()
define internal double @__hmje_trunc_f64(double %x) alwaysinline {
entry:
  %bits = bitcast double %x to i64
  %shifted = lshr i64 %bits, 52
  %exponent = and i64 %shifted, 2047
  %whole = icmp uge i64 %exponent, 1075
  br i1 %whole, label %unchanged, label %fractional
unchanged:
  ret double %x
fractional:
  %small = icmp ult i64 %exponent, 1023
  br i1 %small, label %zero, label %mask
zero:
  %sign = and i64 %bits, -9223372036854775808
  %signed_zero = bitcast i64 %sign to double
  ret double %signed_zero
mask:
  %fraction_bits = sub i64 1075, %exponent
  %keep = shl i64 -1, %fraction_bits
  %integral_bits = and i64 %bits, %keep
  %integral = bitcast i64 %integral_bits to double
  ret double %integral
}
define internal void @__hmje_runtime_guard_at(i1 %ok, i64 %file, i64 %line, i64 %address, i64 %length) alwaysinline {
  br i1 %ok, label %done, label %trap
trap:
  call void @__hmje_runtime_error_at(i64 %file, i64 %line, i64 %address, i64 %length)
  unreachable
done:
  ret void
}
define internal void @__hmje_range_u32_i64(i32 %x) alwaysinline {
entry:
  %extended = zext i32 %x to i64
  %high = icmp ule i64 %extended, 9223372036854775807
  call void @__hmje_numeric_guard(i1 %high)
  ret void
}
define internal void @__hmje_range_u64_u16(i64 %x) alwaysinline {
entry:
  %high = icmp ule i64 %x, 65535
  call void @__hmje_numeric_guard(i1 %high)
  ret void
}
define internal void @__hmje_range_u64_u32(i64 %x) alwaysinline {
entry:
  %high = icmp ule i64 %x, 4294967295
  call void @__hmje_numeric_guard(i1 %high)
  ret void
}
define internal void @__hmje_range_u64_i64(i64 %x) alwaysinline {
entry:
  %high = icmp ule i64 %x, 9223372036854775807
  call void @__hmje_numeric_guard(i1 %high)
  ret void
}
define internal void @__hmje_range_i64_u64(i64 %x) alwaysinline {
entry:
  %nonnegative = icmp sge i64 %x, 0
  call void @__hmje_numeric_guard(i1 %nonnegative)
  ret void
}
define internal i64 @__hmje_at_checked_div_u64(i64 %a, i64 %b, i64 %file, i64 %line) alwaysinline {
entry:
  %nonzero = icmp ne i64 %b, 0
  call void @__hmje_runtime_guard_at(i1 %nonzero, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  %value = udiv i64 %a, %b
  ret i64 %value
}
define internal void @__hmje_at_range_u64_u32(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  %high = icmp ule i64 %x, 4294967295
  call void @__hmje_runtime_guard_at(i1 %high, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal void @__hmje_at_range_u64_i32(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  %high = icmp ule i64 %x, 2147483647
  call void @__hmje_runtime_guard_at(i1 %high, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal void @__hmje_at_range_u64_f32(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  ret void
}
define internal void @__hmje_at_range_u64_f64(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  ret void
}
define internal void @__hmje_at_range_i32_u64(i32 %x, i64 %file, i64 %line) alwaysinline {
entry:
  %extended = sext i32 %x to i64
  %nonnegative = icmp sge i64 %extended, 0
  call void @__hmje_runtime_guard_at(i1 %nonnegative, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal void @__hmje_at_range_i32_f32(i32 %x, i64 %file, i64 %line) alwaysinline {
entry:
  ret void
}
define internal void @__hmje_at_range_i64_u64(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  %nonnegative = icmp sge i64 %x, 0
  call void @__hmje_runtime_guard_at(i1 %nonnegative, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal void @__hmje_at_range_i64_i32(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  %high = icmp sle i64 %x, 2147483647
  call void @__hmje_runtime_guard_at(i1 %high, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  %low = icmp sge i64 %x, -2147483648
  call void @__hmje_runtime_guard_at(i1 %low, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal void @__hmje_at_range_i64_f32(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  ret void
}
define internal void @__hmje_at_range_i64_f64(i64 %x, i64 %file, i64 %line) alwaysinline {
entry:
  ret void
}
define internal void @__hmje_at_range_f64_i64(double %x, i64 %file, i64 %line) alwaysinline {
entry:
  %truncated = call double @__hmje_trunc_f64(double %x)
  %low = fcmp oge double %truncated, -9223372036854775808.0
  %high = fcmp olt double %truncated, 9223372036854775808.0
  %ok = and i1 %low, %high
  call void @__hmje_runtime_guard_at(i1 %ok, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal void @__hmje_at_range_f64_f32(double %x, i64 %file, i64 %line) alwaysinline {
entry:
  %low = fcmp oge double %x, -3.4028234663852886e+38
  %high = fcmp ole double %x, 3.4028234663852886e+38
  %ok = and i1 %low, %high
  call void @__hmje_runtime_guard_at(i1 %ok, i64 %file, i64 %line, i64 ptrtoint ([109 x i8]* @__hmje_numeric_message to i64), i64 109)
  ret void
}
define internal void @hmje_cfn_call__void__u32(i64 %fp, i32 %a0) noredzone {
entry:
  %f = inttoptr i64 %fp to void (i32)*
  call void %f(i32 %a0)
  ret void
}
@hmje_global_____h_m_j_e___m_o_d_u_l_e___7_9_5_0_2_9_9_4_9_2_9_4_4_9_5_7_1_8_9___H_o_s_t_P_o_l_i_c_y_C_o_m_m_a_n_d_P_r_e_f_i_x = weak constant [31 x i8] [i8 99, i8 109, i8 100, i8 46, i8 101, i8 120, i8 101, i8 32, i8 47, i8 100, i8 32, i8 47, i8 101, i8 58, i8 79, i8 78, i8 32, i8 47, i8 118, i8 58, i8 79, i8 70, i8 70, i8 32, i8 47, i8 115, i8 32, i8 47, i8 99, i8 32, i8 34]
@hmje_global_____h_m_j_e___m_o_d_u_l_e___7_9_5_0_2_9_9_4_9_2_9_4_4_9_5_7_1_8_9___H_o_s_t_P_o_l_i_c_y_P_e_r_c_e_n_t_E_s_c_a_p_e = weak constant [8 x i8] [i8 37, i8 37, i8 99, i8 100, i8 58, i8 126, i8 44, i8 37]
@hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_ube14_ub85d_ud06c_uae30 = weak constant i64 64
@hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_ucd9c_ub825_ud06c_uae30 = weak constant i64 32
@hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc804_uccb4_uae38_uc774 = weak constant i64 64
@hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c_uae38_uc774 = weak constant i64 72
@hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c = weak constant i64 80
@hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc77c_uc815 = weak constant i64 144
@hmje_global_h_m_j_e___s_h_a_2_5_6___k = weak global [64 x i64] [i64 1116352408, i64 1899447441, i64 3049323471, i64 3921009573, i64 961987163, i64 1508970993, i64 2453635748, i64 2870763221, i64 3624381080, i64 310598401, i64 607225278, i64 1426881987, i64 1925078388, i64 2162078206, i64 2614888103, i64 3248222580, i64 3835390401, i64 4022224774, i64 264347078, i64 604807628, i64 770255983, i64 1249150122, i64 1555081692, i64 1996064986, i64 2554220882, i64 2821834349, i64 2952996808, i64 3210313671, i64 3336571891, i64 3584528711, i64 113926993, i64 338241895, i64 666307205, i64 773529912, i64 1294757372, i64 1396182291, i64 1695183700, i64 1986661051, i64 2177026350, i64 2456956037, i64 2730485921, i64 2820302411, i64 3259730800, i64 3345764771, i64 3516065817, i64 3600352804, i64 4094571909, i64 275423344, i64 430227734, i64 506948616, i64 659060556, i64 883997877, i64 958139571, i64 1322822218, i64 1537002063, i64 1747873779, i64 1955562222, i64 2024104815, i64 2227730452, i64 2361852424, i64 2428436474, i64 2756734187, i64 3204031479, i64 3329325298], section "__DATA,__data", align 16
@host_policy_str.247 = private unnamed_addr constant [17 x i8] c"\67\70\75\5F\65\6E\63\6F\64\65\72\2E\68\6D\6A\65\00"
define weak i64 @hmje_fn_uc790_uc5f0_uc218_uc21c_ud658_uacf1__u_6_4_u_6_4(i64 %uc67c_ucabd, i64 %uc624_ub978_ucabd) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %uc67c_ucabd, i64* %t1
  store i64 %uc624_ub978_ucabd, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i64, i64* %t0
  %t4 = mul i64 %t2, %t3
  ret i64 %t4
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_R_e_s_o_l_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4_i_6_4_a_d_d_r_e_s_s(i64 %ud45c, i64 %uac1c_uc218, i64 %uc5f0_uc0b0, i64 %uc778_uc790_1, i64 %uc778_uc790_2, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i1
  %t6 = alloca i1
  %t7 = alloca i1
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  store i64 %ud45c, i64* %t13
  store i64 %uac1c_uc218, i64* %t12
  store i64 %uc5f0_uc0b0, i64* %t11
  store i64 %uc778_uc790_1, i64* %t10
  store i64 %uc778_uc790_2, i64* %t9
  store i64 %ucd9c_ub825, i64* %t8
  %t14 = load i64, i64* %t8
  %t15 = icmp eq i64 %t14, 0
  br i1 %t15, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 -22
hmir_normalized_1:
  %t16 = load i64, i64* %t8
  %t17 = inttoptr i64 %t16 to i64*
  store i64 0, i64* %t17, align 1
  %t18 = load i64, i64* %t13
  %t19 = icmp eq i64 %t18, 0
  store i1 %t19, i1* %t7
  br i1 %t19, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t20 = load i64, i64* %t11
  %t21 = icmp slt i64 %t20, 0
  store i1 %t21, i1* %t7
  br label %hmir_normalized_3
hmir_normalized_3:
  %t22 = load i1, i1* %t7
  store i1 %t22, i1* %t6
  br i1 %t22, label %hmir_normalized_5, label %hmir_normalized_4
hmir_normalized_4:
  %t23 = load i64, i64* %t11
  call void @__hmje_range_i64_u64(i64 %t23)
  %t24 = load i64, i64* %t12
  %t25 = icmp uge i64 %t23, %t24
  store i1 %t25, i1* %t6
  br label %hmir_normalized_5
hmir_normalized_5:
  %t26 = load i1, i1* %t6
  store i1 %t26, i1* %t5
  br i1 %t26, label %hmir_normalized_11, label %hmir_normalized_6
hmir_normalized_6:
  %t27 = load i64, i64* %t11
  %t28 = icmp sgt i64 %t27, 23
  store i1 %t28, i1* %t4
  br i1 %t28, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t29 = load i64, i64* %t11
  %t30 = icmp ne i64 %t29, 35
  store i1 %t30, i1* %t4
  br label %hmir_normalized_8
hmir_normalized_8:
  %t31 = load i1, i1* %t4
  store i1 %t31, i1* %t3
  br i1 %t31, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t32 = load i64, i64* %t11
  %t33 = icmp ne i64 %t32, 36
  store i1 %t33, i1* %t3
  br label %hmir_normalized_10
hmir_normalized_10:
  %t34 = load i1, i1* %t3
  store i1 %t34, i1* %t5
  br label %hmir_normalized_11
hmir_normalized_11:
  %t35 = load i1, i1* %t5
  br i1 %t35, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  ret i64 -38
hmir_normalized_13:
  %t36 = load i64, i64* %t13
  %t37 = load i64, i64* %t11
  call void @__hmje_range_i64_u64(i64 %t37)
  %t38 = call i64 @__hmje_checked_mul_u64(i64 %t37, i64 8)
  %t39 = add i64 %t36, %t38
  %t40 = inttoptr i64 %t39 to i64*
  %t41 = load i64, i64* %t40, align 1
  store i64 %t41, i64* %t2
  %t42 = load i64, i64* %t2
  %t43 = icmp eq i64 %t42, 0
  br i1 %t43, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  ret i64 -38
hmir_normalized_15:
  %t44 = load i64, i64* %t11
  %t45 = icmp eq i64 %t44, 1
  br i1 %t45, label %hmir_normalized_16, label %hmir_normalized_21
hmir_normalized_16:
  %t46 = load i64, i64* %t10
  %t47 = icmp eq i64 %t46, 0
  store i1 %t47, i1* %t1
  br i1 %t47, label %hmir_normalized_18, label %hmir_normalized_17
hmir_normalized_17:
  %t48 = load i64, i64* %t9
  %t49 = icmp slt i64 %t48, 80
  store i1 %t49, i1* %t1
  br label %hmir_normalized_18
hmir_normalized_18:
  %t50 = load i1, i1* %t1
  br i1 %t50, label %hmir_normalized_19, label %hmir_normalized_20
hmir_normalized_19:
  ret i64 -22
hmir_normalized_20:
  br label %hmir_normalized_21
hmir_normalized_21:
  %t51 = load i64, i64* %t11
  %t52 = icmp eq i64 %t51, 11
  store i1 %t52, i1* %t0
  br i1 %t52, label %hmir_normalized_22, label %hmir_normalized_23
hmir_normalized_22:
  %t53 = load i64, i64* %t10
  %t54 = icmp slt i64 %t53, 0
  store i1 %t54, i1* %t0
  br label %hmir_normalized_23
hmir_normalized_23:
  %t55 = load i1, i1* %t0
  br i1 %t55, label %hmir_normalized_24, label %hmir_normalized_25
hmir_normalized_24:
  ret i64 -22
hmir_normalized_25:
  %t56 = load i64, i64* %t8
  %t57 = load i64, i64* %t2
  %t58 = inttoptr i64 %t56 to i64*
  store i64 %t57, i64* %t58, align 1
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_d_e_L_e_n_g_t_h__a_d_d_r_e_s_s(i64 %ubb38_uad6c) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %ubb38_uad6c, i64* %t1
  store i64 0, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_0:
  %t2 = load i64, i64* %t1
  %t3 = load i64, i64* %t0
  %t4 = call i64 @__hmje_checked_mul_u64(i64 %t3, i64 2)
  %t5 = add i64 %t2, %t4
  %t6 = inttoptr i64 %t5 to i16*
  %t7 = load i16, i16* %t6, align 1
  %t8 = icmp ne i16 %t7, 0
  br i1 %t8, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t9 = load i64, i64* %t0
  %t10 = call i64 @__hmje_checked_add_u64(i64 %t9, i64 1)
  store i64 %t10, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_2:
  %t11 = load i64, i64* %t0
  ret i64 %t11
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_s_L_i_n_e__a_d_d_r_e_s_s_u_6_4_a_d_d_r_e_s_s_u_6_4_a_d_d_r_e_s_s(i64 %uc778_uc790_ub4e4, i64 %uac1c_uc218, i64 %uc2a4_ud06c_ub9bd_ud2b8, i64 %ubc30_uce58, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i1
  %t8 = alloca i1
  %t9 = alloca i1
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i1
  %t15 = alloca i1
  %t16 = alloca i1
  %t17 = alloca i1
  %t18 = alloca i64
  %t19 = alloca i1
  %t20 = alloca i64
  %t21 = alloca i1
  %t22 = alloca i1
  %t23 = alloca i64
  %t24 = alloca i64
  %t25 = alloca i1
  %t26 = alloca i64
  %t27 = alloca i64
  %t28 = alloca i1
  %t29 = alloca i64
  %t30 = alloca i1
  %t31 = alloca i64
  %t32 = alloca i64
  %t33 = alloca i64
  %t34 = alloca i64
  %t35 = alloca i64
  %t36 = alloca i64
  %t37 = alloca i64
  %t38 = alloca i64
  store i64 %uc778_uc790_ub4e4, i64* %t38
  store i64 %uac1c_uc218, i64* %t37
  store i64 %uc2a4_ud06c_ub9bd_ud2b8, i64* %t36
  store i64 %ubc30_uce58, i64* %t35
  store i64 %ucd9c_ub825, i64* %t34
  store i64 1, i64* %t33
  %t39 = load i64, i64* %t35
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t41 = call i64 @__hmje_checked_add_u64(i64 31, i64 4)
  store i64 %t41, i64* %t33
  br label %hmir_normalized_1
hmir_normalized_1:
  store i64 0, i64* %t32
  br label %hmir_normalized_2
hmir_normalized_2:
  %t42 = load i64, i64* %t32
  %t43 = load i64, i64* %t37
  %t44 = icmp ult i64 %t42, %t43
  br i1 %t44, label %hmir_normalized_3, label %hmir_normalized_26
hmir_normalized_3:
  %t45 = load i64, i64* %t38
  %t46 = load i64, i64* %t32
  %t47 = call i64 @__hmje_checked_mul_u64(i64 %t46, i64 8)
  %t48 = add i64 %t45, %t47
  %t49 = inttoptr i64 %t48 to i64*
  %t50 = load i64, i64* %t49, align 1
  store i64 %t50, i64* %t31
  %t51 = load i64, i64* %t35
  %t52 = icmp ne i64 %t51, 0
  store i1 %t52, i1* %t30
  br i1 %t52, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t53 = load i64, i64* %t32
  %t54 = icmp eq i64 %t53, 0
  store i1 %t54, i1* %t30
  br label %hmir_normalized_5
hmir_normalized_5:
  %t55 = load i1, i1* %t30
  br i1 %t55, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t56 = load i64, i64* %t36
  store i64 %t56, i64* %t31
  br label %hmir_normalized_7
hmir_normalized_7:
  %t57 = load i64, i64* %t31
  %t58 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_d_e_L_e_n_g_t_h__a_d_d_r_e_s_s(i64 %t57)
  store i64 %t58, i64* %t29
  %t59 = load i64, i64* %t35
  %t60 = icmp eq i64 %t59, 0
  br i1 %t60, label %hmir_normalized_8, label %hmir_normalized_13
hmir_normalized_8:
  %t61 = load i64, i64* %t33
  %t62 = icmp ugt i64 %t61, 32762
  store i1 %t62, i1* %t28
  br i1 %t62, label %hmir_normalized_10, label %hmir_normalized_9
hmir_normalized_9:
  %t63 = load i64, i64* %t29
  %t64 = load i64, i64* %t33
  %t65 = call i64 @__hmje_checked_sub_u64(i64 32766, i64 %t64)
  %t66 = call i64 @__hmje_checked_sub_u64(i64 %t65, i64 4)
  %t67 = call i64 @__hmje_checked_div_u64(i64 %t66, i64 2)
  %t68 = icmp ugt i64 %t63, %t67
  store i1 %t68, i1* %t28
  br label %hmir_normalized_10
hmir_normalized_10:
  %t69 = load i1, i1* %t28
  br i1 %t69, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t70 = call i64 @__hmje_checked_sub_i64(i64 0, i64 1)
  ret i64 %t70
hmir_normalized_12:
  %t71 = load i64, i64* %t33
  %t72 = load i64, i64* %t29
  %t73 = call i64 @__hmje_checked_mul_u64(i64 %t72, i64 2)
  %t74 = call i64 @__hmje_checked_add_u64(i64 %t71, i64 %t73)
  %t75 = call i64 @__hmje_checked_add_u64(i64 %t74, i64 4)
  store i64 %t75, i64* %t33
  br label %hmir_normalized_25
hmir_normalized_13:
  %t76 = load i64, i64* %t29
  %t77 = icmp ugt i64 %t76, 32766
  br i1 %t77, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t78 = call i64 @__hmje_checked_sub_i64(i64 0, i64 1)
  ret i64 %t78
hmir_normalized_15:
  store i64 0, i64* %t27
  br label %hmir_normalized_16
hmir_normalized_16:
  %t79 = load i64, i64* %t27
  %t80 = load i64, i64* %t29
  %t81 = icmp ult i64 %t79, %t80
  br i1 %t81, label %hmir_normalized_17, label %hmir_normalized_22
hmir_normalized_17:
  %t82 = load i64, i64* %t31
  %t83 = load i64, i64* %t27
  %t84 = call i64 @__hmje_checked_mul_u64(i64 %t83, i64 2)
  %t85 = add i64 %t82, %t84
  %t86 = inttoptr i64 %t85 to i16*
  %t87 = load i16, i16* %t86, align 1
  %t88 = zext i16 %t87 to i64
  store i64 %t88, i64* %t26
  %t89 = load i64, i64* %t26
  %t90 = icmp eq i64 %t89, 10
  store i1 %t90, i1* %t25
  br i1 %t90, label %hmir_normalized_19, label %hmir_normalized_18
hmir_normalized_18:
  %t91 = load i64, i64* %t26
  %t92 = icmp eq i64 %t91, 13
  store i1 %t92, i1* %t25
  br label %hmir_normalized_19
hmir_normalized_19:
  %t93 = load i1, i1* %t25
  br i1 %t93, label %hmir_normalized_20, label %hmir_normalized_21
hmir_normalized_20:
  %t94 = call i64 @__hmje_checked_sub_i64(i64 0, i64 1)
  ret i64 %t94
hmir_normalized_21:
  %t95 = load i64, i64* %t27
  %t96 = call i64 @__hmje_checked_add_u64(i64 %t95, i64 1)
  store i64 %t96, i64* %t27
  br label %hmir_normalized_16
hmir_normalized_22:
  %t97 = load i64, i64* %t33
  %t98 = load i64, i64* %t29
  %t99 = call i64 @__hmje_checked_mul_u64(i64 %t98, i64 8)
  %t100 = call i64 @__hmje_checked_add_u64(i64 %t97, i64 %t99)
  %t101 = call i64 @__hmje_checked_add_u64(i64 %t100, i64 4)
  store i64 %t101, i64* %t33
  %t102 = load i64, i64* %t33
  %t103 = icmp ugt i64 %t102, 32766
  br i1 %t103, label %hmir_normalized_23, label %hmir_normalized_24
hmir_normalized_23:
  %t104 = call i64 @__hmje_checked_sub_i64(i64 0, i64 1)
  ret i64 %t104
hmir_normalized_24:
  br label %hmir_normalized_25
hmir_normalized_25:
  %t105 = load i64, i64* %t32
  %t106 = call i64 @__hmje_checked_add_u64(i64 %t105, i64 1)
  store i64 %t106, i64* %t32
  br label %hmir_normalized_2
hmir_normalized_26:
  %t107 = load i64, i64* %t34
  %t108 = icmp eq i64 %t107, 0
  br i1 %t108, label %hmir_normalized_27, label %hmir_normalized_28
hmir_normalized_27:
  %t109 = load i64, i64* %t33
  call void @__hmje_range_u64_i64(i64 %t109)
  ret i64 %t109
hmir_normalized_28:
  store i64 0, i64* %t24
  %t110 = load i64, i64* %t35
  %t111 = icmp ne i64 %t110, 0
  br i1 %t111, label %hmir_normalized_29, label %hmir_normalized_33
hmir_normalized_29:
  br label %hmir_normalized_30
hmir_normalized_30:
  %t112 = load i64, i64* %t24
  %t113 = icmp ult i64 %t112, 31
  br i1 %t113, label %hmir_normalized_31, label %hmir_normalized_32
hmir_normalized_31:
  %t114 = load i64, i64* %t34
  %t115 = load i64, i64* %t24
  %t116 = call i64 @__hmje_checked_mul_u64(i64 %t115, i64 2)
  %t117 = add i64 %t114, %t116
  %t118 = load i64, i64* %t24
  %t119 = icmp ult i64 %t118, 31
  call void @__hmje_numeric_guard(i1 %t119)
  %t120 = getelementptr inbounds [31 x i8], [31 x i8]* @hmje_global_____h_m_j_e___m_o_d_u_l_e___7_9_5_0_2_9_9_4_9_2_9_4_4_9_5_7_1_8_9___H_o_s_t_P_o_l_i_c_y_C_o_m_m_a_n_d_P_r_e_f_i_x, i64 0, i64 %t118
  %t121 = load i8, i8* %t120
  %t122 = zext i8 %t121 to i16
  %t123 = inttoptr i64 %t117 to i16*
  store i16 %t122, i16* %t123, align 1
  %t124 = load i64, i64* %t24
  %t125 = call i64 @__hmje_checked_add_u64(i64 %t124, i64 1)
  store i64 %t125, i64* %t24
  br label %hmir_normalized_30
hmir_normalized_32:
  br label %hmir_normalized_33
hmir_normalized_33:
  store i64 0, i64* %t32
  br label %hmir_normalized_34
hmir_normalized_34:
  %t126 = load i64, i64* %t32
  %t127 = load i64, i64* %t37
  %t128 = icmp ult i64 %t126, %t127
  br i1 %t128, label %hmir_normalized_35, label %hmir_normalized_107
hmir_normalized_35:
  %t129 = load i64, i64* %t38
  %t130 = load i64, i64* %t32
  %t131 = call i64 @__hmje_checked_mul_u64(i64 %t130, i64 8)
  %t132 = add i64 %t129, %t131
  %t133 = inttoptr i64 %t132 to i64*
  %t134 = load i64, i64* %t133, align 1
  store i64 %t134, i64* %t23
  %t135 = load i64, i64* %t35
  %t136 = icmp ne i64 %t135, 0
  store i1 %t136, i1* %t22
  br i1 %t136, label %hmir_normalized_36, label %hmir_normalized_37
hmir_normalized_36:
  %t137 = load i64, i64* %t32
  %t138 = icmp eq i64 %t137, 0
  store i1 %t138, i1* %t22
  br label %hmir_normalized_37
hmir_normalized_37:
  %t139 = load i1, i1* %t22
  br i1 %t139, label %hmir_normalized_38, label %hmir_normalized_39
hmir_normalized_38:
  %t140 = load i64, i64* %t36
  store i64 %t140, i64* %t23
  br label %hmir_normalized_39
hmir_normalized_39:
  %t141 = load i64, i64* %t32
  %t142 = icmp ne i64 %t141, 0
  br i1 %t142, label %hmir_normalized_40, label %hmir_normalized_41
hmir_normalized_40:
  %t143 = load i64, i64* %t34
  %t144 = load i64, i64* %t24
  %t145 = call i64 @__hmje_checked_mul_u64(i64 %t144, i64 2)
  %t146 = add i64 %t143, %t145
  %t147 = inttoptr i64 %t146 to i16*
  store i16 32, i16* %t147, align 1
  %t148 = load i64, i64* %t24
  %t149 = call i64 @__hmje_checked_add_u64(i64 %t148, i64 1)
  store i64 %t149, i64* %t24
  br label %hmir_normalized_41
hmir_normalized_41:
  store i1 1, i1* %t21
  %t150 = load i64, i64* %t35
  %t151 = icmp eq i64 %t150, 0
  br i1 %t151, label %hmir_normalized_42, label %hmir_normalized_58
hmir_normalized_42:
  %t152 = load i64, i64* %t23
  %t153 = inttoptr i64 %t152 to i16*
  %t154 = load i16, i16* %t153, align 1
  %t155 = icmp eq i16 %t154, 0
  store i1 %t155, i1* %t21
  store i64 0, i64* %t20
  br label %hmir_normalized_43
hmir_normalized_43:
  %t156 = load i1, i1* %t21
  %t157 = icmp eq i1 %t156, 0
  store i1 %t157, i1* %t19
  br i1 %t157, label %hmir_normalized_44, label %hmir_normalized_45
hmir_normalized_44:
  %t158 = load i64, i64* %t23
  %t159 = load i64, i64* %t20
  %t160 = call i64 @__hmje_checked_mul_u64(i64 %t159, i64 2)
  %t161 = add i64 %t158, %t160
  %t162 = inttoptr i64 %t161 to i16*
  %t163 = load i16, i16* %t162, align 1
  %t164 = icmp ne i16 %t163, 0
  store i1 %t164, i1* %t19
  br label %hmir_normalized_45
hmir_normalized_45:
  %t165 = load i1, i1* %t19
  br i1 %t165, label %hmir_normalized_46, label %hmir_normalized_57
hmir_normalized_46:
  %t166 = load i64, i64* %t23
  %t167 = load i64, i64* %t20
  %t168 = call i64 @__hmje_checked_mul_u64(i64 %t167, i64 2)
  %t169 = add i64 %t166, %t168
  %t170 = inttoptr i64 %t169 to i16*
  %t171 = load i16, i16* %t170, align 1
  %t172 = zext i16 %t171 to i64
  store i64 %t172, i64* %t18
  %t173 = load i64, i64* %t18
  %t174 = icmp eq i64 %t173, 32
  store i1 %t174, i1* %t17
  br i1 %t174, label %hmir_normalized_48, label %hmir_normalized_47
hmir_normalized_47:
  %t175 = load i64, i64* %t18
  %t176 = icmp eq i64 %t175, 9
  store i1 %t176, i1* %t17
  br label %hmir_normalized_48
hmir_normalized_48:
  %t177 = load i1, i1* %t17
  store i1 %t177, i1* %t16
  br i1 %t177, label %hmir_normalized_50, label %hmir_normalized_49
hmir_normalized_49:
  %t178 = load i64, i64* %t18
  %t179 = icmp eq i64 %t178, 10
  store i1 %t179, i1* %t16
  br label %hmir_normalized_50
hmir_normalized_50:
  %t180 = load i1, i1* %t16
  store i1 %t180, i1* %t15
  br i1 %t180, label %hmir_normalized_52, label %hmir_normalized_51
hmir_normalized_51:
  %t181 = load i64, i64* %t18
  %t182 = icmp eq i64 %t181, 11
  store i1 %t182, i1* %t15
  br label %hmir_normalized_52
hmir_normalized_52:
  %t183 = load i1, i1* %t15
  store i1 %t183, i1* %t14
  br i1 %t183, label %hmir_normalized_54, label %hmir_normalized_53
hmir_normalized_53:
  %t184 = load i64, i64* %t18
  %t185 = icmp eq i64 %t184, 34
  store i1 %t185, i1* %t14
  br label %hmir_normalized_54
hmir_normalized_54:
  %t186 = load i1, i1* %t14
  br i1 %t186, label %hmir_normalized_55, label %hmir_normalized_56
hmir_normalized_55:
  store i1 1, i1* %t21
  br label %hmir_normalized_56
hmir_normalized_56:
  %t187 = load i64, i64* %t20
  %t188 = call i64 @__hmje_checked_add_u64(i64 %t187, i64 1)
  store i64 %t188, i64* %t20
  br label %hmir_normalized_43
hmir_normalized_57:
  br label %hmir_normalized_58
hmir_normalized_58:
  %t189 = load i1, i1* %t21
  br i1 %t189, label %hmir_normalized_59, label %hmir_normalized_60
hmir_normalized_59:
  %t190 = load i64, i64* %t34
  %t191 = load i64, i64* %t24
  %t192 = call i64 @__hmje_checked_mul_u64(i64 %t191, i64 2)
  %t193 = add i64 %t190, %t192
  %t194 = inttoptr i64 %t193 to i16*
  store i16 34, i16* %t194, align 1
  %t195 = load i64, i64* %t24
  %t196 = call i64 @__hmje_checked_add_u64(i64 %t195, i64 1)
  store i64 %t196, i64* %t24
  br label %hmir_normalized_60
hmir_normalized_60:
  store i64 0, i64* %t13
  store i64 0, i64* %t12
  br label %hmir_normalized_61
hmir_normalized_61:
  %t197 = load i64, i64* %t23
  %t198 = load i64, i64* %t13
  %t199 = call i64 @__hmje_checked_mul_u64(i64 %t198, i64 2)
  %t200 = add i64 %t197, %t199
  %t201 = inttoptr i64 %t200 to i16*
  %t202 = load i16, i16* %t201, align 1
  %t203 = icmp ne i16 %t202, 0
  br i1 %t203, label %hmir_normalized_62, label %hmir_normalized_97
hmir_normalized_62:
  %t204 = load i64, i64* %t23
  %t205 = load i64, i64* %t13
  %t206 = call i64 @__hmje_checked_mul_u64(i64 %t205, i64 2)
  %t207 = add i64 %t204, %t206
  %t208 = inttoptr i64 %t207 to i16*
  %t209 = load i16, i16* %t208, align 1
  %t210 = zext i16 %t209 to i64
  store i64 %t210, i64* %t11
  %t211 = load i64, i64* %t11
  %t212 = icmp eq i64 %t211, 92
  br i1 %t212, label %hmir_normalized_63, label %hmir_normalized_66
hmir_normalized_63:
  %t213 = load i64, i64* %t12
  %t214 = call i64 @__hmje_checked_add_u64(i64 %t213, i64 1)
  store i64 %t214, i64* %t12
  %t215 = load i64, i64* %t35
  %t216 = icmp ne i64 %t215, 0
  br i1 %t216, label %hmir_normalized_64, label %hmir_normalized_65
hmir_normalized_64:
  %t217 = load i64, i64* %t34
  %t218 = load i64, i64* %t24
  %t219 = call i64 @__hmje_checked_mul_u64(i64 %t218, i64 2)
  %t220 = add i64 %t217, %t219
  %t221 = inttoptr i64 %t220 to i16*
  store i16 92, i16* %t221, align 1
  %t222 = load i64, i64* %t24
  %t223 = call i64 @__hmje_checked_add_u64(i64 %t222, i64 1)
  store i64 %t223, i64* %t24
  br label %hmir_normalized_65
hmir_normalized_65:
  br label %hmir_normalized_96
hmir_normalized_66:
  %t224 = load i64, i64* %t12
  store i64 %t224, i64* %t10
  %t225 = load i64, i64* %t35
  %t226 = icmp eq i64 %t225, 0
  store i1 %t226, i1* %t9
  br i1 %t226, label %hmir_normalized_67, label %hmir_normalized_68
hmir_normalized_67:
  %t227 = load i64, i64* %t11
  %t228 = icmp eq i64 %t227, 34
  store i1 %t228, i1* %t9
  br label %hmir_normalized_68
hmir_normalized_68:
  %t229 = load i1, i1* %t9
  br i1 %t229, label %hmir_normalized_69, label %hmir_normalized_70
hmir_normalized_69:
  %t230 = load i64, i64* %t12
  %t231 = call i64 @__hmje_checked_mul_u64(i64 %t230, i64 2)
  %t232 = call i64 @__hmje_checked_add_u64(i64 %t231, i64 1)
  store i64 %t232, i64* %t10
  br label %hmir_normalized_70
hmir_normalized_70:
  %t233 = load i64, i64* %t35
  %t234 = icmp ne i64 %t233, 0
  store i1 %t234, i1* %t8
  br i1 %t234, label %hmir_normalized_71, label %hmir_normalized_72
hmir_normalized_71:
  %t235 = load i64, i64* %t11
  %t236 = icmp ne i64 %t235, 34
  store i1 %t236, i1* %t8
  br label %hmir_normalized_72
hmir_normalized_72:
  %t237 = load i1, i1* %t8
  br i1 %t237, label %hmir_normalized_73, label %hmir_normalized_74
hmir_normalized_73:
  store i64 0, i64* %t10
  br label %hmir_normalized_74
hmir_normalized_74:
  br label %hmir_normalized_75
hmir_normalized_75:
  %t238 = load i64, i64* %t10
  %t239 = icmp ugt i64 %t238, 0
  br i1 %t239, label %hmir_normalized_76, label %hmir_normalized_77
hmir_normalized_76:
  %t240 = load i64, i64* %t34
  %t241 = load i64, i64* %t24
  %t242 = call i64 @__hmje_checked_mul_u64(i64 %t241, i64 2)
  %t243 = add i64 %t240, %t242
  %t244 = inttoptr i64 %t243 to i16*
  store i16 92, i16* %t244, align 1
  %t245 = load i64, i64* %t24
  %t246 = call i64 @__hmje_checked_add_u64(i64 %t245, i64 1)
  store i64 %t246, i64* %t24
  %t247 = load i64, i64* %t10
  %t248 = call i64 @__hmje_checked_sub_u64(i64 %t247, i64 1)
  store i64 %t248, i64* %t10
  br label %hmir_normalized_75
hmir_normalized_77:
  store i64 0, i64* %t12
  %t249 = load i64, i64* %t35
  %t250 = icmp ne i64 %t249, 0
  store i1 %t250, i1* %t7
  br i1 %t250, label %hmir_normalized_78, label %hmir_normalized_79
hmir_normalized_78:
  %t251 = load i64, i64* %t11
  %t252 = icmp eq i64 %t251, 37
  store i1 %t252, i1* %t7
  br label %hmir_normalized_79
hmir_normalized_79:
  %t253 = load i1, i1* %t7
  br i1 %t253, label %hmir_normalized_80, label %hmir_normalized_84
hmir_normalized_80:
  store i64 0, i64* %t6
  br label %hmir_normalized_81
hmir_normalized_81:
  %t254 = load i64, i64* %t6
  %t255 = icmp ult i64 %t254, 8
  br i1 %t255, label %hmir_normalized_82, label %hmir_normalized_83
hmir_normalized_82:
  %t256 = load i64, i64* %t34
  %t257 = load i64, i64* %t24
  %t258 = call i64 @__hmje_checked_mul_u64(i64 %t257, i64 2)
  %t259 = add i64 %t256, %t258
  %t260 = load i64, i64* %t6
  %t261 = icmp ult i64 %t260, 8
  call void @__hmje_numeric_guard(i1 %t261)
  %t262 = getelementptr inbounds [8 x i8], [8 x i8]* @hmje_global_____h_m_j_e___m_o_d_u_l_e___7_9_5_0_2_9_9_4_9_2_9_4_4_9_5_7_1_8_9___H_o_s_t_P_o_l_i_c_y_P_e_r_c_e_n_t_E_s_c_a_p_e, i64 0, i64 %t260
  %t263 = load i8, i8* %t262
  %t264 = zext i8 %t263 to i16
  %t265 = inttoptr i64 %t259 to i16*
  store i16 %t264, i16* %t265, align 1
  %t266 = load i64, i64* %t24
  %t267 = call i64 @__hmje_checked_add_u64(i64 %t266, i64 1)
  store i64 %t267, i64* %t24
  %t268 = load i64, i64* %t6
  %t269 = call i64 @__hmje_checked_add_u64(i64 %t268, i64 1)
  store i64 %t269, i64* %t6
  br label %hmir_normalized_81
hmir_normalized_83:
  br label %hmir_normalized_95
hmir_normalized_84:
  %t270 = load i64, i64* %t11
  store i64 %t270, i64* %t5
  %t271 = load i64, i64* %t35
  %t272 = icmp ne i64 %t271, 0
  store i1 %t272, i1* %t4
  br i1 %t272, label %hmir_normalized_85, label %hmir_normalized_86
hmir_normalized_85:
  %t273 = load i64, i64* %t32
  %t274 = icmp eq i64 %t273, 0
  store i1 %t274, i1* %t4
  br label %hmir_normalized_86
hmir_normalized_86:
  %t275 = load i1, i1* %t4
  store i1 %t275, i1* %t3
  br i1 %t275, label %hmir_normalized_87, label %hmir_normalized_88
hmir_normalized_87:
  %t276 = load i64, i64* %t11
  %t277 = icmp eq i64 %t276, 47
  store i1 %t277, i1* %t3
  br label %hmir_normalized_88
hmir_normalized_88:
  %t278 = load i1, i1* %t3
  br i1 %t278, label %hmir_normalized_89, label %hmir_normalized_90
hmir_normalized_89:
  store i64 92, i64* %t5
  br label %hmir_normalized_90
hmir_normalized_90:
  %t279 = load i64, i64* %t34
  %t280 = load i64, i64* %t24
  %t281 = call i64 @__hmje_checked_mul_u64(i64 %t280, i64 2)
  %t282 = add i64 %t279, %t281
  %t283 = load i64, i64* %t5
  call void @__hmje_range_u64_u16(i64 %t283)
  %t284 = trunc i64 %t283 to i16
  %t285 = inttoptr i64 %t282 to i16*
  store i16 %t284, i16* %t285, align 1
  %t286 = load i64, i64* %t24
  %t287 = call i64 @__hmje_checked_add_u64(i64 %t286, i64 1)
  store i64 %t287, i64* %t24
  %t288 = load i64, i64* %t35
  %t289 = icmp ne i64 %t288, 0
  store i1 %t289, i1* %t2
  br i1 %t289, label %hmir_normalized_91, label %hmir_normalized_92
hmir_normalized_91:
  %t290 = load i64, i64* %t11
  %t291 = icmp eq i64 %t290, 34
  store i1 %t291, i1* %t2
  br label %hmir_normalized_92
hmir_normalized_92:
  %t292 = load i1, i1* %t2
  br i1 %t292, label %hmir_normalized_93, label %hmir_normalized_94
hmir_normalized_93:
  %t293 = load i64, i64* %t34
  %t294 = load i64, i64* %t24
  %t295 = call i64 @__hmje_checked_mul_u64(i64 %t294, i64 2)
  %t296 = add i64 %t293, %t295
  %t297 = inttoptr i64 %t296 to i16*
  store i16 34, i16* %t297, align 1
  %t298 = load i64, i64* %t24
  %t299 = call i64 @__hmje_checked_add_u64(i64 %t298, i64 1)
  store i64 %t299, i64* %t24
  br label %hmir_normalized_94
hmir_normalized_94:
  br label %hmir_normalized_95
hmir_normalized_95:
  br label %hmir_normalized_96
hmir_normalized_96:
  %t300 = load i64, i64* %t13
  %t301 = call i64 @__hmje_checked_add_u64(i64 %t300, i64 1)
  store i64 %t301, i64* %t13
  br label %hmir_normalized_61
hmir_normalized_97:
  %t302 = load i64, i64* %t12
  %t303 = call i64 @__hmje_checked_mul_u64(i64 %t302, i64 2)
  store i64 %t303, i64* %t1
  %t304 = load i64, i64* %t35
  %t305 = icmp ne i64 %t304, 0
  store i1 %t305, i1* %t0
  br i1 %t305, label %hmir_normalized_99, label %hmir_normalized_98
hmir_normalized_98:
  %t306 = load i1, i1* %t21
  %t307 = icmp eq i1 %t306, 0
  store i1 %t307, i1* %t0
  br label %hmir_normalized_99
hmir_normalized_99:
  %t308 = load i1, i1* %t0
  br i1 %t308, label %hmir_normalized_100, label %hmir_normalized_101
hmir_normalized_100:
  %t309 = load i64, i64* %t12
  store i64 %t309, i64* %t1
  br label %hmir_normalized_101
hmir_normalized_101:
  br label %hmir_normalized_102
hmir_normalized_102:
  %t310 = load i64, i64* %t1
  %t311 = icmp ugt i64 %t310, 0
  br i1 %t311, label %hmir_normalized_103, label %hmir_normalized_104
hmir_normalized_103:
  %t312 = load i64, i64* %t34
  %t313 = load i64, i64* %t24
  %t314 = call i64 @__hmje_checked_mul_u64(i64 %t313, i64 2)
  %t315 = add i64 %t312, %t314
  %t316 = inttoptr i64 %t315 to i16*
  store i16 92, i16* %t316, align 1
  %t317 = load i64, i64* %t24
  %t318 = call i64 @__hmje_checked_add_u64(i64 %t317, i64 1)
  store i64 %t318, i64* %t24
  %t319 = load i64, i64* %t1
  %t320 = call i64 @__hmje_checked_sub_u64(i64 %t319, i64 1)
  store i64 %t320, i64* %t1
  br label %hmir_normalized_102
hmir_normalized_104:
  %t321 = load i1, i1* %t21
  br i1 %t321, label %hmir_normalized_105, label %hmir_normalized_106
hmir_normalized_105:
  %t322 = load i64, i64* %t34
  %t323 = load i64, i64* %t24
  %t324 = call i64 @__hmje_checked_mul_u64(i64 %t323, i64 2)
  %t325 = add i64 %t322, %t324
  %t326 = inttoptr i64 %t325 to i16*
  store i16 34, i16* %t326, align 1
  %t327 = load i64, i64* %t24
  %t328 = call i64 @__hmje_checked_add_u64(i64 %t327, i64 1)
  store i64 %t328, i64* %t24
  br label %hmir_normalized_106
hmir_normalized_106:
  %t329 = load i64, i64* %t32
  %t330 = call i64 @__hmje_checked_add_u64(i64 %t329, i64 1)
  store i64 %t330, i64* %t32
  br label %hmir_normalized_34
hmir_normalized_107:
  %t331 = load i64, i64* %t35
  %t332 = icmp ne i64 %t331, 0
  br i1 %t332, label %hmir_normalized_108, label %hmir_normalized_109
hmir_normalized_108:
  %t333 = load i64, i64* %t34
  %t334 = load i64, i64* %t24
  %t335 = call i64 @__hmje_checked_mul_u64(i64 %t334, i64 2)
  %t336 = add i64 %t333, %t335
  %t337 = inttoptr i64 %t336 to i16*
  store i16 34, i16* %t337, align 1
  %t338 = load i64, i64* %t24
  %t339 = call i64 @__hmje_checked_add_u64(i64 %t338, i64 1)
  store i64 %t339, i64* %t24
  br label %hmir_normalized_109
hmir_normalized_109:
  %t340 = load i64, i64* %t34
  %t341 = load i64, i64* %t24
  %t342 = call i64 @__hmje_checked_mul_u64(i64 %t341, i64 2)
  %t343 = add i64 %t340, %t342
  %t344 = inttoptr i64 %t343 to i16*
  store i16 0, i16* %t344, align 1
  %t345 = load i64, i64* %t24
  call void @__hmje_range_u64_i64(i64 %t345)
  ret i64 %t345
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_H_a_s_h__a_d_d_r_e_s_s_u_6_4(i64 %uc790_ub8cc, i64 %uae38_uc774) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %uc790_ub8cc, i64* %t3
  store i64 %uae38_uc774, i64* %t2
  store i64 -3750763034362895579, i64* %t1
  store i64 0, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_0:
  %t4 = load i64, i64* %t0
  %t5 = load i64, i64* %t2
  %t6 = icmp ult i64 %t4, %t5
  br i1 %t6, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t7 = load i64, i64* %t1
  %t8 = load i64, i64* %t3
  %t9 = load i64, i64* %t0
  %t10 = add i64 %t8, %t9
  %t11 = inttoptr i64 %t10 to i8*
  %t12 = load i8, i8* %t11, align 1
  %t13 = zext i8 %t12 to i64
  %t14 = xor i64 %t7, %t13
  %t15 = call i64 @hmje_fn_uc790_uc5f0_uc218_uc21c_ud658_uacf1__u_6_4_u_6_4(i64 %t14, i64 1099511628211)
  store i64 %t15, i64* %t1
  %t16 = load i64, i64* %t0
  %t17 = call i64 @__hmje_checked_add_u64(i64 %t16, i64 1)
  store i64 %t17, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_2:
  %t18 = load i64, i64* %t1
  ret i64 %t18
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_H_e_a_d_e_r__a_d_d_r_e_s_s_u_6_4(i64 %ucd9c_ub825, i64 %uac1c_uc218) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %ucd9c_ub825, i64* %t1
  store i64 %uac1c_uc218, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = inttoptr i64 %t2 to i32*
  store i32 1213028174, i32* %t3, align 1
  %t4 = load i64, i64* %t1
  %t5 = add i64 %t4, 4
  %t6 = inttoptr i64 %t5 to i32*
  store i32 1, i32* %t6, align 1
  %t7 = load i64, i64* %t1
  %t8 = add i64 %t7, 8
  %t9 = load i64, i64* %t0
  call void @__hmje_range_u64_u32(i64 %t9)
  %t10 = trunc i64 %t9 to i32
  %t11 = inttoptr i64 %t8 to i32*
  store i32 %t10, i32* %t11, align 1
  ret void
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_H_e_a_d_e_r_C_o_u_n_t__a_d_d_r_e_s_s(i64 %uc790_ub8cc) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  store i64 %uc790_ub8cc, i64* %t2
  %t3 = load i64, i64* %t2
  %t4 = inttoptr i64 %t3 to i32*
  %t5 = load i32, i32* %t4, align 1
  %t6 = icmp ne i32 %t5, 1213028174
  store i1 %t6, i1* %t1
  br i1 %t6, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t7 = load i64, i64* %t2
  %t8 = add i64 %t7, 4
  %t9 = inttoptr i64 %t8 to i32*
  %t10 = load i32, i32* %t9, align 1
  %t11 = icmp ne i32 %t10, 1
  store i1 %t11, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t12 = load i1, i1* %t1
  store i1 %t12, i1* %t0
  br i1 %t12, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t13 = load i64, i64* %t2
  %t14 = add i64 %t13, 8
  %t15 = inttoptr i64 %t14 to i32*
  %t16 = load i32, i32* %t15, align 1
  %t17 = icmp ugt i32 %t16, 256
  store i1 %t17, i1* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t18 = load i1, i1* %t0
  br i1 %t18, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t19 = call i64 @__hmje_checked_sub_i64(i64 0, i64 1)
  ret i64 %t19
hmir_normalized_5:
  %t20 = load i64, i64* %t2
  %t21 = add i64 %t20, 8
  %t22 = inttoptr i64 %t21 to i32*
  %t23 = load i32, i32* %t22, align 1
  call void @__hmje_range_u32_i64(i32 %t23)
  %t24 = zext i32 %t23 to i64
  ret i64 %t24
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_I_n_f_o_V_a_l_i_d__a_d_d_r_e_s_s(i64 %uc790_ub8cc) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i32
  %t4 = alloca i32
  %t5 = alloca i64
  store i64 %uc790_ub8cc, i64* %t5
  %t6 = load i64, i64* %t5
  %t7 = inttoptr i64 %t6 to i32*
  %t8 = load i32, i32* %t7, align 1
  store i32 %t8, i32* %t4
  %t9 = load i64, i64* %t5
  %t10 = add i64 %t9, 4
  %t11 = inttoptr i64 %t10 to i32*
  %t12 = load i32, i32* %t11, align 1
  store i32 %t12, i32* %t3
  %t13 = load i32, i32* %t4
  %t14 = icmp sgt i32 %t13, 0
  store i1 %t14, i1* %t2
  br i1 %t14, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t15 = load i32, i32* %t4
  %t16 = icmp sle i32 %t15, 65536
  store i1 %t16, i1* %t2
  br label %hmir_normalized_1
hmir_normalized_1:
  %t17 = load i1, i1* %t2
  store i1 %t17, i1* %t1
  br i1 %t17, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t18 = load i32, i32* %t3
  %t19 = icmp sge i32 %t18, 0
  store i1 %t19, i1* %t1
  br label %hmir_normalized_3
hmir_normalized_3:
  %t20 = load i1, i1* %t1
  store i1 %t20, i1* %t0
  br i1 %t20, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t21 = load i32, i32* %t3
  %t22 = icmp sle i32 %t21, 65536
  store i1 %t22, i1* %t0
  br label %hmir_normalized_5
hmir_normalized_5:
  %t23 = load i1, i1* %t0
  ret i1 %t23
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_E_n_v_i_r_o_n_m_e_n_t_N_a_m_e_L_e_n_g_t_h__a_d_d_r_e_s_s(i64 %ud56d_ubaa9) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %ud56d_ubaa9, i64* %t1
  store i64 0, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = inttoptr i64 %t2 to i16*
  %t4 = load i16, i16* %t3, align 1
  %t5 = icmp eq i16 %t4, 61
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  store i64 1, i64* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  br label %hmir_normalized_2
hmir_normalized_2:
  %t6 = load i64, i64* %t1
  %t7 = load i64, i64* %t0
  %t8 = call i64 @__hmje_checked_mul_u64(i64 %t7, i64 2)
  %t9 = add i64 %t6, %t8
  %t10 = inttoptr i64 %t9 to i16*
  %t11 = load i16, i16* %t10, align 1
  %t12 = icmp ne i16 %t11, 0
  br i1 %t12, label %hmir_normalized_3, label %hmir_normalized_6
hmir_normalized_3:
  %t13 = load i64, i64* %t1
  %t14 = load i64, i64* %t0
  %t15 = call i64 @__hmje_checked_mul_u64(i64 %t14, i64 2)
  %t16 = add i64 %t13, %t15
  %t17 = inttoptr i64 %t16 to i16*
  %t18 = load i16, i16* %t17, align 1
  %t19 = icmp eq i16 %t18, 61
  br i1 %t19, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t20 = load i64, i64* %t0
  ret i64 %t20
hmir_normalized_5:
  %t21 = load i64, i64* %t0
  %t22 = call i64 @__hmje_checked_add_u64(i64 %t21, i64 1)
  store i64 %t22, i64* %t0
  br label %hmir_normalized_2
hmir_normalized_6:
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_E_n_v_i_r_o_n_m_e_n_t_P_a_c_k__a_d_d_r_e_s_s_u_6_4_a_d_d_r_e_s_s(i64 %ud56d_ubaa9_ub4e4, i64 %uac1c_uc218, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i1
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  store i64 %ud56d_ubaa9_ub4e4, i64* %t11
  store i64 %uac1c_uc218, i64* %t10
  store i64 %ucd9c_ub825, i64* %t9
  store i64 1, i64* %t8
  store i64 0, i64* %t7
  br label %hmir_normalized_0
hmir_normalized_0:
  %t12 = load i64, i64* %t7
  %t13 = load i64, i64* %t10
  %t14 = icmp ult i64 %t12, %t13
  br i1 %t14, label %hmir_normalized_1, label %hmir_normalized_6
hmir_normalized_1:
  %t15 = load i64, i64* %t11
  %t16 = load i64, i64* %t7
  %t17 = call i64 @__hmje_checked_mul_u64(i64 %t16, i64 8)
  %t18 = add i64 %t15, %t17
  %t19 = inttoptr i64 %t18 to i64*
  %t20 = load i64, i64* %t19, align 1
  store i64 %t20, i64* %t6
  %t21 = load i64, i64* %t6
  %t22 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_d_e_L_e_n_g_t_h__a_d_d_r_e_s_s(i64 %t21)
  store i64 %t22, i64* %t5
  %t23 = load i64, i64* %t8
  %t24 = icmp ugt i64 %t23, 32766
  store i1 %t24, i1* %t4
  br i1 %t24, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t25 = load i64, i64* %t5
  %t26 = load i64, i64* %t8
  %t27 = call i64 @__hmje_checked_sub_u64(i64 32766, i64 %t26)
  %t28 = icmp ugt i64 %t25, %t27
  store i1 %t28, i1* %t4
  br label %hmir_normalized_3
hmir_normalized_3:
  %t29 = load i1, i1* %t4
  br i1 %t29, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t30 = call i64 @__hmje_checked_sub_i64(i64 0, i64 1)
  ret i64 %t30
hmir_normalized_5:
  %t31 = load i64, i64* %t8
  %t32 = load i64, i64* %t5
  %t33 = call i64 @__hmje_checked_add_u64(i64 %t31, i64 %t32)
  %t34 = call i64 @__hmje_checked_add_u64(i64 %t33, i64 1)
  store i64 %t34, i64* %t8
  %t35 = load i64, i64* %t7
  %t36 = call i64 @__hmje_checked_add_u64(i64 %t35, i64 1)
  store i64 %t36, i64* %t7
  br label %hmir_normalized_0
hmir_normalized_6:
  %t37 = load i64, i64* %t10
  %t38 = icmp eq i64 %t37, 0
  br i1 %t38, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  store i64 2, i64* %t8
  br label %hmir_normalized_8
hmir_normalized_8:
  %t39 = load i64, i64* %t9
  %t40 = icmp ne i64 %t39, 0
  br i1 %t40, label %hmir_normalized_9, label %hmir_normalized_19
hmir_normalized_9:
  store i64 0, i64* %t3
  store i64 0, i64* %t7
  br label %hmir_normalized_10
hmir_normalized_10:
  %t41 = load i64, i64* %t7
  %t42 = load i64, i64* %t10
  %t43 = icmp ult i64 %t41, %t42
  br i1 %t43, label %hmir_normalized_11, label %hmir_normalized_15
hmir_normalized_11:
  %t44 = load i64, i64* %t11
  %t45 = load i64, i64* %t7
  %t46 = call i64 @__hmje_checked_mul_u64(i64 %t45, i64 8)
  %t47 = add i64 %t44, %t46
  %t48 = inttoptr i64 %t47 to i64*
  %t49 = load i64, i64* %t48, align 1
  store i64 %t49, i64* %t2
  store i64 0, i64* %t1
  %t50 = load i64, i64* %t2
  %t51 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_d_e_L_e_n_g_t_h__a_d_d_r_e_s_s(i64 %t50)
  store i64 %t51, i64* %t0
  br label %hmir_normalized_12
hmir_normalized_12:
  %t52 = load i64, i64* %t1
  %t53 = load i64, i64* %t0
  %t54 = icmp ule i64 %t52, %t53
  br i1 %t54, label %hmir_normalized_13, label %hmir_normalized_14
hmir_normalized_13:
  %t55 = load i64, i64* %t9
  %t56 = load i64, i64* %t3
  %t57 = call i64 @__hmje_checked_mul_u64(i64 %t56, i64 2)
  %t58 = add i64 %t55, %t57
  %t59 = load i64, i64* %t2
  %t60 = load i64, i64* %t1
  %t61 = call i64 @__hmje_checked_mul_u64(i64 %t60, i64 2)
  %t62 = add i64 %t59, %t61
  %t63 = inttoptr i64 %t62 to i16*
  %t64 = load i16, i16* %t63, align 1
  %t65 = inttoptr i64 %t58 to i16*
  store i16 %t64, i16* %t65, align 1
  %t66 = load i64, i64* %t3
  %t67 = call i64 @__hmje_checked_add_u64(i64 %t66, i64 1)
  store i64 %t67, i64* %t3
  %t68 = load i64, i64* %t1
  %t69 = call i64 @__hmje_checked_add_u64(i64 %t68, i64 1)
  store i64 %t69, i64* %t1
  br label %hmir_normalized_12
hmir_normalized_14:
  %t70 = load i64, i64* %t7
  %t71 = call i64 @__hmje_checked_add_u64(i64 %t70, i64 1)
  store i64 %t71, i64* %t7
  br label %hmir_normalized_10
hmir_normalized_15:
  br label %hmir_normalized_16
hmir_normalized_16:
  %t72 = load i64, i64* %t3
  %t73 = load i64, i64* %t8
  %t74 = icmp ult i64 %t72, %t73
  br i1 %t74, label %hmir_normalized_17, label %hmir_normalized_18
hmir_normalized_17:
  %t75 = load i64, i64* %t9
  %t76 = load i64, i64* %t3
  %t77 = call i64 @__hmje_checked_mul_u64(i64 %t76, i64 2)
  %t78 = add i64 %t75, %t77
  %t79 = inttoptr i64 %t78 to i16*
  store i16 0, i16* %t79, align 1
  %t80 = load i64, i64* %t3
  %t81 = call i64 @__hmje_checked_add_u64(i64 %t80, i64 1)
  store i64 %t81, i64* %t3
  br label %hmir_normalized_16
hmir_normalized_18:
  br label %hmir_normalized_19
hmir_normalized_19:
  %t82 = load i64, i64* %t8
  call void @__hmje_range_u64_i64(i64 %t82)
  ret i64 %t82
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_C_o_m_p_o_n_e_n_t__a_d_d_r_e_s_s_u_6_4(i64 %uc774_ub984, i64 %uc708_ub3c4_uc6b0) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i1
  %t6 = alloca i1
  %t7 = alloca i1
  %t8 = alloca i1
  %t9 = alloca i1
  %t10 = alloca i1
  %t11 = alloca i1
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i1
  %t15 = alloca i1
  %t16 = alloca i64
  %t17 = alloca i64
  store i64 %uc774_ub984, i64* %t17
  store i64 %uc708_ub3c4_uc6b0, i64* %t16
  %t18 = load i64, i64* %t17
  %t19 = icmp eq i64 %t18, 0
  store i1 %t19, i1* %t15
  br i1 %t19, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t20 = load i64, i64* %t17
  %t21 = inttoptr i64 %t20 to i8*
  %t22 = load i8, i8* %t21, align 1
  %t23 = icmp eq i8 %t22, 0
  store i1 %t23, i1* %t15
  br label %hmir_normalized_1
hmir_normalized_1:
  %t24 = load i1, i1* %t15
  br i1 %t24, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i1 0
hmir_normalized_3:
  %t25 = load i64, i64* %t17
  %t26 = inttoptr i64 %t25 to i8*
  %t27 = load i8, i8* %t26, align 1
  %t28 = icmp eq i8 %t27, 46
  br i1 %t28, label %hmir_normalized_4, label %hmir_normalized_11
hmir_normalized_4:
  %t29 = load i64, i64* %t17
  %t30 = add i64 %t29, 1
  %t31 = inttoptr i64 %t30 to i8*
  %t32 = load i8, i8* %t31, align 1
  %t33 = icmp eq i8 %t32, 0
  br i1 %t33, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  ret i1 0
hmir_normalized_6:
  %t34 = load i64, i64* %t17
  %t35 = add i64 %t34, 1
  %t36 = inttoptr i64 %t35 to i8*
  %t37 = load i8, i8* %t36, align 1
  %t38 = icmp eq i8 %t37, 46
  store i1 %t38, i1* %t14
  br i1 %t38, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t39 = load i64, i64* %t17
  %t40 = add i64 %t39, 2
  %t41 = inttoptr i64 %t40 to i8*
  %t42 = load i8, i8* %t41, align 1
  %t43 = icmp eq i8 %t42, 0
  store i1 %t43, i1* %t14
  br label %hmir_normalized_8
hmir_normalized_8:
  %t44 = load i1, i1* %t14
  br i1 %t44, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  ret i1 0
hmir_normalized_10:
  br label %hmir_normalized_11
hmir_normalized_11:
  store i64 0, i64* %t13
  br label %hmir_normalized_12
hmir_normalized_12:
  %t45 = load i64, i64* %t17
  %t46 = load i64, i64* %t13
  %t47 = add i64 %t45, %t46
  %t48 = inttoptr i64 %t47 to i8*
  %t49 = load i8, i8* %t48, align 1
  %t50 = icmp ne i8 %t49, 0
  br i1 %t50, label %hmir_normalized_13, label %hmir_normalized_36
hmir_normalized_13:
  %t51 = load i64, i64* %t17
  %t52 = load i64, i64* %t13
  %t53 = add i64 %t51, %t52
  %t54 = inttoptr i64 %t53 to i8*
  %t55 = load i8, i8* %t54, align 1
  %t56 = zext i8 %t55 to i64
  store i64 %t56, i64* %t12
  %t57 = load i64, i64* %t12
  %t58 = icmp eq i64 %t57, 47
  store i1 %t58, i1* %t11
  br i1 %t58, label %hmir_normalized_15, label %hmir_normalized_14
hmir_normalized_14:
  %t59 = load i64, i64* %t12
  %t60 = icmp eq i64 %t59, 92
  store i1 %t60, i1* %t11
  br label %hmir_normalized_15
hmir_normalized_15:
  %t61 = load i1, i1* %t11
  store i1 %t61, i1* %t10
  br i1 %t61, label %hmir_normalized_17, label %hmir_normalized_16
hmir_normalized_16:
  %t62 = load i64, i64* %t12
  %t63 = icmp ult i64 %t62, 32
  store i1 %t63, i1* %t10
  br label %hmir_normalized_17
hmir_normalized_17:
  %t64 = load i1, i1* %t10
  br i1 %t64, label %hmir_normalized_18, label %hmir_normalized_19
hmir_normalized_18:
  ret i1 0
hmir_normalized_19:
  %t65 = load i64, i64* %t16
  %t66 = icmp ne i64 %t65, 0
  store i1 %t66, i1* %t9
  br i1 %t66, label %hmir_normalized_20, label %hmir_normalized_33
hmir_normalized_20:
  %t67 = load i64, i64* %t12
  %t68 = icmp eq i64 %t67, 60
  store i1 %t68, i1* %t8
  br i1 %t68, label %hmir_normalized_22, label %hmir_normalized_21
hmir_normalized_21:
  %t69 = load i64, i64* %t12
  %t70 = icmp eq i64 %t69, 62
  store i1 %t70, i1* %t8
  br label %hmir_normalized_22
hmir_normalized_22:
  %t71 = load i1, i1* %t8
  store i1 %t71, i1* %t7
  br i1 %t71, label %hmir_normalized_24, label %hmir_normalized_23
hmir_normalized_23:
  %t72 = load i64, i64* %t12
  %t73 = icmp eq i64 %t72, 58
  store i1 %t73, i1* %t7
  br label %hmir_normalized_24
hmir_normalized_24:
  %t74 = load i1, i1* %t7
  store i1 %t74, i1* %t6
  br i1 %t74, label %hmir_normalized_26, label %hmir_normalized_25
hmir_normalized_25:
  %t75 = load i64, i64* %t12
  %t76 = icmp eq i64 %t75, 34
  store i1 %t76, i1* %t6
  br label %hmir_normalized_26
hmir_normalized_26:
  %t77 = load i1, i1* %t6
  store i1 %t77, i1* %t5
  br i1 %t77, label %hmir_normalized_28, label %hmir_normalized_27
hmir_normalized_27:
  %t78 = load i64, i64* %t12
  %t79 = icmp eq i64 %t78, 124
  store i1 %t79, i1* %t5
  br label %hmir_normalized_28
hmir_normalized_28:
  %t80 = load i1, i1* %t5
  store i1 %t80, i1* %t4
  br i1 %t80, label %hmir_normalized_30, label %hmir_normalized_29
hmir_normalized_29:
  %t81 = load i64, i64* %t12
  %t82 = icmp eq i64 %t81, 63
  store i1 %t82, i1* %t4
  br label %hmir_normalized_30
hmir_normalized_30:
  %t83 = load i1, i1* %t4
  store i1 %t83, i1* %t3
  br i1 %t83, label %hmir_normalized_32, label %hmir_normalized_31
hmir_normalized_31:
  %t84 = load i64, i64* %t12
  %t85 = icmp eq i64 %t84, 42
  store i1 %t85, i1* %t3
  br label %hmir_normalized_32
hmir_normalized_32:
  %t86 = load i1, i1* %t3
  store i1 %t86, i1* %t9
  br label %hmir_normalized_33
hmir_normalized_33:
  %t87 = load i1, i1* %t9
  br i1 %t87, label %hmir_normalized_34, label %hmir_normalized_35
hmir_normalized_34:
  ret i1 0
hmir_normalized_35:
  %t88 = load i64, i64* %t13
  %t89 = call i64 @__hmje_checked_add_u64(i64 %t88, i64 1)
  store i64 %t89, i64* %t13
  br label %hmir_normalized_12
hmir_normalized_36:
  %t90 = load i64, i64* %t17
  %t91 = load i64, i64* %t13
  %t92 = add i64 %t90, %t91
  %t93 = sub i64 %t92, 1
  %t94 = inttoptr i64 %t93 to i8*
  %t95 = load i8, i8* %t94, align 1
  %t96 = zext i8 %t95 to i64
  store i64 %t96, i64* %t2
  %t97 = load i64, i64* %t16
  %t98 = icmp ne i64 %t97, 0
  store i1 %t98, i1* %t1
  br i1 %t98, label %hmir_normalized_37, label %hmir_normalized_40
hmir_normalized_37:
  %t99 = load i64, i64* %t2
  %t100 = icmp eq i64 %t99, 46
  store i1 %t100, i1* %t0
  br i1 %t100, label %hmir_normalized_39, label %hmir_normalized_38
hmir_normalized_38:
  %t101 = load i64, i64* %t2
  %t102 = icmp eq i64 %t101, 32
  store i1 %t102, i1* %t0
  br label %hmir_normalized_39
hmir_normalized_39:
  %t103 = load i1, i1* %t0
  store i1 %t103, i1* %t1
  br label %hmir_normalized_40
hmir_normalized_40:
  %t104 = load i1, i1* %t1
  br i1 %t104, label %hmir_normalized_41, label %hmir_normalized_42
hmir_normalized_41:
  ret i1 0
hmir_normalized_42:
  ret i1 1
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_I_n_f_o__a_d_d_r_e_s_s_u_6_4_u_6_4_i_3_2_i_3_2_i_3_2_i_3_2_u_6_4_u_6_4(i64 %ucd9c_ub825, i64 %ud0a4_uae38_uc774, i64 %uac12_uae38_uc774, i32 %uac00_ub85c_uc704_uce58, i32 %uc138_ub85c_uc704_uce58, i32 %ub108_ube44, i32 %ub192_uc774, i64 %ud504_ub808_uc784, i64 %ud65c_uc131) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i32
  %t3 = alloca i32
  %t4 = alloca i32
  %t5 = alloca i32
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  store i64 %ucd9c_ub825, i64* %t8
  store i64 %ud0a4_uae38_uc774, i64* %t7
  store i64 %uac12_uae38_uc774, i64* %t6
  store i32 %uac00_ub85c_uc704_uce58, i32* %t5
  store i32 %uc138_ub85c_uc704_uce58, i32* %t4
  store i32 %ub108_ube44, i32* %t3
  store i32 %ub192_uc774, i32* %t2
  store i64 %ud504_ub808_uc784, i64* %t1
  store i64 %ud65c_uc131, i64* %t0
  %t9 = load i64, i64* %t8
  %t10 = load i64, i64* %t7
  call void @__hmje_range_u64_u32(i64 %t10)
  %t11 = trunc i64 %t10 to i32
  %t12 = inttoptr i64 %t9 to i32*
  store i32 %t11, i32* %t12, align 1
  %t13 = load i64, i64* %t8
  %t14 = add i64 %t13, 4
  %t15 = load i64, i64* %t6
  call void @__hmje_range_u64_u32(i64 %t15)
  %t16 = trunc i64 %t15 to i32
  %t17 = inttoptr i64 %t14 to i32*
  store i32 %t16, i32* %t17, align 1
  %t18 = load i64, i64* %t8
  %t19 = add i64 %t18, 8
  %t20 = load i32, i32* %t5
  %t21 = inttoptr i64 %t19 to i32*
  store i32 %t20, i32* %t21, align 1
  %t22 = load i64, i64* %t8
  %t23 = add i64 %t22, 12
  %t24 = load i32, i32* %t4
  %t25 = inttoptr i64 %t23 to i32*
  store i32 %t24, i32* %t25, align 1
  %t26 = load i64, i64* %t8
  %t27 = add i64 %t26, 16
  %t28 = load i32, i32* %t3
  %t29 = inttoptr i64 %t27 to i32*
  store i32 %t28, i32* %t29, align 1
  %t30 = load i64, i64* %t8
  %t31 = add i64 %t30, 20
  %t32 = load i32, i32* %t2
  %t33 = inttoptr i64 %t31 to i32*
  store i32 %t32, i32* %t33, align 1
  %t34 = load i64, i64* %t8
  %t35 = add i64 %t34, 24
  %t36 = load i64, i64* %t1
  call void @__hmje_range_u64_u32(i64 %t36)
  %t37 = trunc i64 %t36 to i32
  %t38 = inttoptr i64 %t35 to i32*
  store i32 %t37, i32* %t38, align 1
  %t39 = load i64, i64* %t8
  %t40 = add i64 %t39, 28
  %t41 = load i64, i64* %t0
  call void @__hmje_range_u64_u32(i64 %t41)
  %t42 = trunc i64 %t41 to i32
  %t43 = inttoptr i64 %t40 to i32*
  store i32 %t42, i32* %t43, align 1
  ret void
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %ubb38_ub9e5, i64 %ubc88_ud638, i64 %uac00, i64 %ub098) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t4
  store i64 %ubc88_ud638, i64* %t3
  store i64 %uac00, i64* %t2
  store i64 %ub098, i64* %t1
  %t5 = load i64, i64* %t4
  %t6 = inttoptr i64 %t5 to i64*
  %t7 = load i64, i64* %t6, align 1
  store i64 %t7, i64* %t0
  %t8 = load i64, i64* %t0
  %t9 = load i64, i64* %t3
  %t10 = call i64 @__hmje_checked_mul_u64(i64 %t9, i64 8)
  %t11 = add i64 %t8, %t10
  %t12 = inttoptr i64 %t11 to i64*
  %t13 = load i64, i64* %t12, align 1
  %t14 = load i64, i64* %t2
  %t15 = load i64, i64* %t1
  %t16 = call i64 @hmje_window_callback2(i64 %t13, i64 %t14, i64 %t15)
  ret i64 %t16
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_I_n_i_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %ubb38_ub9e5, i64 %ud45c) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t2
  store i64 %ud45c, i64* %t1
  %t3 = load i64, i64* %t2
  %t4 = icmp eq i64 %t3, 0
  store i1 %t4, i1* %t0
  br i1 %t4, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t5 = load i64, i64* %t1
  %t6 = icmp eq i64 %t5, 0
  store i1 %t6, i1* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t7 = load i1, i1* %t0
  br i1 %t7, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 -22
hmir_normalized_3:
  %t8 = load i64, i64* %t2
  %t9 = inttoptr i64 %t8 to i64*
  %t10 = load i64, i64* %t9, align 1
  %t11 = icmp eq i64 %t10, 0
  br i1 %t11, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t12 = load i64, i64* %t2
  %t13 = load i64, i64* %t1
  %t14 = inttoptr i64 %t12 to i64*
  store i64 %t13, i64* %t14, align 1
  br label %hmir_normalized_5
hmir_normalized_5:
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_n_f_i_g_u_r_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %ubb38_ub9e5, i64 %uc124_uba85) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i1
  %t6 = alloca i64
  %t7 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t7
  store i64 %uc124_uba85, i64* %t6
  %t8 = load i64, i64* %t6
  %t9 = icmp eq i64 %t8, 0
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t10 = load i64, i64* %t6
  %t11 = inttoptr i64 %t10 to i64*
  %t12 = load i64, i64* %t11, align 1
  %t13 = icmp ne i64 %t12, 1213028163
  store i1 %t13, i1* %t5
  br i1 %t13, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t14 = load i64, i64* %t6
  %t15 = add i64 %t14, 8
  %t16 = inttoptr i64 %t15 to i64*
  %t17 = load i64, i64* %t16, align 1
  %t18 = icmp ne i64 %t17, 1
  store i1 %t18, i1* %t5
  br label %hmir_normalized_3
hmir_normalized_3:
  %t19 = load i1, i1* %t5
  br i1 %t19, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i64 -22
hmir_normalized_5:
  %t20 = load i64, i64* %t6
  %t21 = add i64 %t20, 40
  %t22 = inttoptr i64 %t21 to i64*
  %t23 = load i64, i64* %t22, align 1
  store i64 %t23, i64* %t4
  %t24 = load i64, i64* %t4
  %t25 = icmp eq i64 %t24, 0
  br i1 %t25, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i64 -22
hmir_normalized_7:
  %t26 = load i64, i64* %t7
  %t27 = add i64 %t26, 40
  %t28 = inttoptr i64 %t27 to i64*
  %t29 = load i64, i64* %t28, align 1
  %t30 = icmp ne i64 %t29, 0
  store i1 %t30, i1* %t3
  br i1 %t30, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t31 = load i64, i64* %t7
  %t32 = add i64 %t31, 88
  %t33 = inttoptr i64 %t32 to i64*
  %t34 = load i64, i64* %t33, align 1
  %t35 = load i64, i64* %t4
  %t36 = icmp ne i64 %t34, %t35
  store i1 %t36, i1* %t3
  br label %hmir_normalized_9
hmir_normalized_9:
  %t37 = load i1, i1* %t3
  br i1 %t37, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  ret i64 -16
hmir_normalized_11:
  store i64 0, i64* %t2
  br label %hmir_normalized_12
hmir_normalized_12:
  %t38 = load i64, i64* %t2
  %t39 = icmp ult i64 %t38, 3
  br i1 %t39, label %hmir_normalized_13, label %hmir_normalized_20
hmir_normalized_13:
  %t40 = load i64, i64* %t6
  %t41 = add i64 %t40, 16
  %t42 = load i64, i64* %t2
  %t43 = call i64 @__hmje_checked_mul_u64(i64 %t42, i64 8)
  %t44 = add i64 %t41, %t43
  %t45 = inttoptr i64 %t44 to i64*
  %t46 = load i64, i64* %t45, align 1
  store i64 %t46, i64* %t1
  %t47 = load i64, i64* %t1
  %t48 = icmp eq i64 %t47, 0
  br i1 %t48, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  ret i64 -22
hmir_normalized_15:
  %t49 = load i64, i64* %t7
  %t50 = add i64 %t49, 40
  %t51 = inttoptr i64 %t50 to i64*
  %t52 = load i64, i64* %t51, align 1
  %t53 = icmp ne i64 %t52, 0
  store i1 %t53, i1* %t0
  br i1 %t53, label %hmir_normalized_16, label %hmir_normalized_17
hmir_normalized_16:
  %t54 = load i64, i64* %t7
  %t55 = add i64 %t54, 48
  %t56 = load i64, i64* %t2
  %t57 = call i64 @__hmje_checked_mul_u64(i64 %t56, i64 8)
  %t58 = add i64 %t55, %t57
  %t59 = inttoptr i64 %t58 to i64*
  %t60 = load i64, i64* %t59, align 1
  %t61 = load i64, i64* %t1
  %t62 = icmp ne i64 %t60, %t61
  store i1 %t62, i1* %t0
  br label %hmir_normalized_17
hmir_normalized_17:
  %t63 = load i1, i1* %t0
  br i1 %t63, label %hmir_normalized_18, label %hmir_normalized_19
hmir_normalized_18:
  ret i64 -16
hmir_normalized_19:
  %t64 = load i64, i64* %t2
  %t65 = call i64 @__hmje_checked_add_u64(i64 %t64, i64 1)
  store i64 %t65, i64* %t2
  br label %hmir_normalized_12
hmir_normalized_20:
  store i64 0, i64* %t2
  br label %hmir_normalized_21
hmir_normalized_21:
  %t66 = load i64, i64* %t2
  %t67 = icmp ult i64 %t66, 3
  br i1 %t67, label %hmir_normalized_22, label %hmir_normalized_23
hmir_normalized_22:
  %t68 = load i64, i64* %t7
  %t69 = add i64 %t68, 48
  %t70 = load i64, i64* %t2
  %t71 = call i64 @__hmje_checked_mul_u64(i64 %t70, i64 8)
  %t72 = add i64 %t69, %t71
  %t73 = load i64, i64* %t6
  %t74 = add i64 %t73, 16
  %t75 = load i64, i64* %t2
  %t76 = call i64 @__hmje_checked_mul_u64(i64 %t75, i64 8)
  %t77 = add i64 %t74, %t76
  %t78 = inttoptr i64 %t77 to i64*
  %t79 = load i64, i64* %t78, align 1
  %t80 = inttoptr i64 %t72 to i64*
  store i64 %t79, i64* %t80, align 1
  %t81 = load i64, i64* %t2
  %t82 = call i64 @__hmje_checked_add_u64(i64 %t81, i64 1)
  store i64 %t82, i64* %t2
  br label %hmir_normalized_21
hmir_normalized_23:
  %t83 = load i64, i64* %t7
  %t84 = add i64 %t83, 88
  %t85 = load i64, i64* %t4
  %t86 = inttoptr i64 %t84 to i64*
  store i64 %t85, i64* %t86, align 1
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_n_f_i_g_u_r_e_d__a_d_d_r_e_s_s(i64 %ubb38_ub9e5) noredzone {
entry:
  %t0 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = add i64 %t1, 48
  %t3 = inttoptr i64 %t2 to i64*
  %t4 = load i64, i64* %t3, align 1
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  ret i64 1
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_I_s_C_h_i_l_d__a_d_d_r_e_s_s(i64 %ubb38_ub9e5) noredzone {
entry:
  %t0 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = add i64 %t1, 32
  %t3 = inttoptr i64 %t2 to i64*
  %t4 = load i64, i64* %t3, align 1
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  ret i64 1
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_P_a_r_k_e_d__a_d_d_r_e_s_s(i64 %ubb38_ub9e5) noredzone {
entry:
  %t0 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = add i64 %t1, 80
  %t3 = inttoptr i64 %t2 to i64*
  %t4 = load i64, i64* %t3, align 1
  call void @__hmje_range_u64_i64(i64 %t4)
  ret i64 %t4
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_B_i_n_d_R_o_o_t__a_d_d_r_e_s_s_u_6_4(i64 %ubb38_ub9e5, i64 %ucc3d) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t1
  store i64 %ucc3d, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_I_s_C_h_i_l_d__a_d_d_r_e_s_s(i64 %t2)
  %t4 = icmp eq i64 %t3, 0
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t5 = load i64, i64* %t1
  %t6 = add i64 %t5, 72
  %t7 = load i64, i64* %t0
  %t8 = inttoptr i64 %t6 to i64*
  store i64 %t7, i64* %t8, align 1
  br label %hmir_normalized_1
hmir_normalized_1:
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_S_e_l_e_c_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %ubb38_ub9e5, i64 %ub808_ucf54_ub4dc) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t2
  store i64 %ub808_ucf54_ub4dc, i64* %t1
  %t3 = load i64, i64* %t2
  %t4 = add i64 %t3, 32
  %t5 = load i64, i64* %t1
  %t6 = inttoptr i64 %t4 to i64*
  store i64 %t5, i64* %t6, align 1
  %t7 = load i64, i64* %t2
  %t8 = add i64 %t7, 72
  %t9 = inttoptr i64 %t8 to i64*
  %t10 = load i64, i64* %t9, align 1
  store i64 %t10, i64* %t0
  %t11 = load i64, i64* %t1
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t13 = load i64, i64* %t1
  %t14 = add i64 %t13, 8
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15, align 1
  store i64 %t16, i64* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t17 = load i64, i64* %t2
  %t18 = load i64, i64* %t0
  call void @__hmje_range_u64_i64(i64 %t18)
  %t19 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t17, i64 25, i64 %t18, i64 0)
  ret i64 %t19
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_m_p_l_e_t_e__a_d_d_r_e_s_s_u_6_4_i_6_4(i64 %ubb38_ub9e5, i64 %ud1a0_ud070, i64 %uac12) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t4
  store i64 %ud1a0_ud070, i64* %t3
  store i64 %uac12, i64* %t2
  %t5 = load i64, i64* %t3
  %t6 = icmp ne i64 %t5, 0
  br i1 %t6, label %hmir_normalized_0, label %hmir_normalized_4
hmir_normalized_0:
  %t7 = load i64, i64* %t4
  %t8 = add i64 %t7, 64
  %t9 = inttoptr i64 %t8 to i64*
  %t10 = load i64, i64* %t9, align 1
  %t11 = load i64, i64* %t3
  call void @__hmje_range_u64_i64(i64 %t11)
  %t12 = load i64, i64* %t2
  %t13 = call i64 @hmje_window_callback2(i64 %t10, i64 %t11, i64 %t12)
  store i64 %t13, i64* %t1
  %t14 = load i64, i64* %t4
  %t15 = add i64 %t14, 96
  %t16 = inttoptr i64 %t15 to i64*
  %t17 = load i64, i64* %t16, align 1
  store i64 %t17, i64* %t0
  %t18 = load i64, i64* %t0
  %t19 = icmp eq i64 %t18, -1
  br i1 %t19, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t20 = load i64, i64* %t4
  %t21 = add i64 %t20, 96
  %t22 = inttoptr i64 %t21 to i64*
  store i64 0, i64* %t22, align 1
  br label %hmir_normalized_3
hmir_normalized_2:
  %t23 = load i64, i64* %t4
  %t24 = add i64 %t23, 96
  %t25 = load i64, i64* %t0
  %t26 = call i64 @__hmje_checked_add_u64(i64 %t25, i64 1)
  %t27 = inttoptr i64 %t24 to i64*
  store i64 %t26, i64* %t27, align 1
  br label %hmir_normalized_3
hmir_normalized_3:
  br label %hmir_normalized_4
hmir_normalized_4:
  ret void
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_W_a_k_e__a_d_d_r_e_s_s(i64 %ubb38_ub9e5) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t3
  %t4 = load i64, i64* %t3
  %t5 = add i64 %t4, 88
  %t6 = inttoptr i64 %t5 to i64*
  %t7 = load i64, i64* %t6, align 1
  store i64 %t7, i64* %t2
  %t8 = load i64, i64* %t2
  %t9 = icmp ne i64 %t8, 0
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_3
hmir_normalized_0:
  %t10 = load i64, i64* %t2
  %t11 = call i64 @hmje_window_callback2(i64 %t10, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t11)
  store i64 %t11, i64* %t1
  %t12 = load i64, i64* %t3
  %t13 = add i64 %t12, 96
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  store i64 %t15, i64* %t0
  %t16 = load i64, i64* %t1
  %t17 = load i64, i64* %t0
  %t18 = icmp uge i64 %t16, %t17
  br i1 %t18, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t19 = load i64, i64* %t1
  %t20 = load i64, i64* %t0
  %t21 = call i64 @__hmje_checked_sub_u64(i64 %t19, i64 %t20)
  ret i64 %t21
hmir_normalized_2:
  %t22 = load i64, i64* %t0
  %t23 = call i64 @__hmje_checked_sub_u64(i64 -1, i64 %t22)
  %t24 = load i64, i64* %t1
  %t25 = call i64 @__hmje_checked_add_u64(i64 %t23, i64 %t24)
  %t26 = call i64 @__hmje_checked_add_u64(i64 %t25, i64 1)
  ret i64 %t26
hmir_normalized_3:
  %t27 = load i64, i64* %t3
  %t28 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t27, i64 30, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t28)
  ret i64 %t28
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_e_t_i_r_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %ubb38_ub9e5, i64 %ub808_ucf54_ub4dc, i64 %uc774_uc804) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t12
  store i64 %ub808_ucf54_ub4dc, i64* %t11
  store i64 %uc774_uc804, i64* %t10
  %t13 = load i64, i64* %t11
  %t14 = add i64 %t13, 8
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15, align 1
  store i64 %t16, i64* %t9
  %t17 = load i64, i64* %t12
  %t18 = load i64, i64* %t9
  call void @__hmje_range_u64_i64(i64 %t18)
  %t19 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t17, i64 2, i64 %t18, i64 0)
  store i64 %t19, i64* %t8
  %t20 = load i64, i64* %t12
  %t21 = load i64, i64* %t11
  %t22 = add i64 %t21, 24
  %t23 = inttoptr i64 %t22 to i64*
  %t24 = load i64, i64* %t23, align 1
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_m_p_l_e_t_e__a_d_d_r_e_s_s_u_6_4_i_6_4(i64 %t20, i64 %t24, i64 -125)
  %t25 = load i64, i64* %t11
  %t26 = add i64 %t25, 16
  %t27 = inttoptr i64 %t26 to i64*
  %t28 = load i64, i64* %t27, align 1
  store i64 %t28, i64* %t7
  %t29 = load i64, i64* %t7
  %t30 = icmp ne i64 %t29, 0
  br i1 %t30, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t31 = load i64, i64* %t12
  %t32 = add i64 %t31, 56
  %t33 = inttoptr i64 %t32 to i64*
  %t34 = load i64, i64* %t33, align 1
  %t35 = load i64, i64* %t7
  call void @__hmje_range_u64_i64(i64 %t35)
  %t36 = call i64 @hmje_window_callback2(i64 %t34, i64 %t35, i64 0)
  store i64 %t36, i64* %t6
  br label %hmir_normalized_1
hmir_normalized_1:
  %t37 = load i64, i64* %t12
  %t38 = load i64, i64* %t10
  %t39 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_S_e_l_e_c_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t37, i64 %t38)
  store i64 %t39, i64* %t5
  %t40 = load i64, i64* %t12
  %t41 = load i64, i64* %t9
  call void @__hmje_range_u64_i64(i64 %t41)
  %t42 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t40, i64 33, i64 %t41, i64 0)
  store i64 %t42, i64* %t4
  store i64 0, i64* %t3
  %t43 = load i64, i64* %t12
  %t44 = add i64 %t43, 8
  %t45 = inttoptr i64 %t44 to i64*
  %t46 = load i64, i64* %t45, align 1
  store i64 %t46, i64* %t2
  br label %hmir_normalized_2
hmir_normalized_2:
  %t47 = load i64, i64* %t2
  %t48 = icmp ne i64 %t47, 0
  store i1 %t48, i1* %t1
  br i1 %t48, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t49 = load i64, i64* %t2
  %t50 = load i64, i64* %t11
  %t51 = icmp ne i64 %t49, %t50
  store i1 %t51, i1* %t1
  br label %hmir_normalized_4
hmir_normalized_4:
  %t52 = load i1, i1* %t1
  br i1 %t52, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t53 = load i64, i64* %t2
  store i64 %t53, i64* %t3
  %t54 = load i64, i64* %t2
  %t55 = inttoptr i64 %t54 to i64*
  %t56 = load i64, i64* %t55, align 1
  store i64 %t56, i64* %t2
  br label %hmir_normalized_2
hmir_normalized_6:
  %t57 = load i64, i64* %t11
  %t58 = inttoptr i64 %t57 to i64*
  %t59 = load i64, i64* %t58, align 1
  store i64 %t59, i64* %t0
  %t60 = load i64, i64* %t3
  %t61 = icmp eq i64 %t60, 0
  br i1 %t61, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t62 = load i64, i64* %t12
  %t63 = add i64 %t62, 8
  %t64 = load i64, i64* %t0
  %t65 = inttoptr i64 %t63 to i64*
  store i64 %t64, i64* %t65, align 1
  br label %hmir_normalized_9
hmir_normalized_8:
  %t66 = load i64, i64* %t3
  %t67 = load i64, i64* %t0
  %t68 = inttoptr i64 %t66 to i64*
  store i64 %t67, i64* %t68, align 1
  br label %hmir_normalized_9
hmir_normalized_9:
  %t69 = load i64, i64* %t12
  %t70 = add i64 %t69, 16
  %t71 = inttoptr i64 %t70 to i64*
  %t72 = load i64, i64* %t71, align 1
  %t73 = load i64, i64* %t11
  %t74 = icmp eq i64 %t72, %t73
  br i1 %t74, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t75 = load i64, i64* %t12
  %t76 = add i64 %t75, 16
  %t77 = load i64, i64* %t3
  %t78 = inttoptr i64 %t76 to i64*
  store i64 %t77, i64* %t78, align 1
  br label %hmir_normalized_11
hmir_normalized_11:
  %t79 = load i64, i64* %t12
  %t80 = add i64 %t79, 24
  %t81 = inttoptr i64 %t80 to i64*
  %t82 = load i64, i64* %t81, align 1
  %t83 = load i64, i64* %t11
  %t84 = icmp eq i64 %t82, %t83
  br i1 %t84, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t85 = load i64, i64* %t12
  %t86 = add i64 %t85, 24
  %t87 = load i64, i64* %t0
  %t88 = inttoptr i64 %t86 to i64*
  store i64 %t87, i64* %t88, align 1
  br label %hmir_normalized_13
hmir_normalized_13:
  %t89 = load i64, i64* %t12
  %t90 = add i64 %t89, 40
  %t91 = load i64, i64* %t12
  %t92 = add i64 %t91, 40
  %t93 = inttoptr i64 %t92 to i64*
  %t94 = load i64, i64* %t93, align 1
  %t95 = call i64 @__hmje_checked_sub_u64(i64 %t94, i64 1)
  %t96 = inttoptr i64 %t90 to i64*
  store i64 %t95, i64* %t96, align 1
  %t97 = load i64, i64* %t11
  call void @free(i64 %t97)
  ret void
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_V_a_l_i_d_a_t_e_O_p_e_n__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %ubb38_ub9e5, i64 %uc124_uba85, i64 %uae38_uc774) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t4
  store i64 %uc124_uba85, i64* %t3
  store i64 %uae38_uc774, i64* %t2
  %t5 = load i64, i64* %t3
  %t6 = icmp eq i64 %t5, 0
  store i1 %t6, i1* %t1
  br i1 %t6, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t7 = load i64, i64* %t2
  %t8 = icmp ult i64 %t7, 80
  store i1 %t8, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t9 = load i1, i1* %t1
  br i1 %t9, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 -22
hmir_normalized_3:
  %t10 = load i64, i64* %t3
  %t11 = add i64 %t10, 56
  %t12 = inttoptr i64 %t11 to i64*
  %t13 = load i64, i64* %t12, align 1
  %t14 = icmp eq i64 %t13, 0
  br i1 %t14, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i64 -22
hmir_normalized_5:
  %t15 = load i64, i64* %t3
  %t16 = add i64 %t15, 72
  %t17 = inttoptr i64 %t16 to i64*
  %t18 = load i64, i64* %t17, align 1
  %t19 = and i64 %t18, 2
  %t20 = icmp eq i64 %t19, 0
  store i1 %t20, i1* %t0
  br i1 %t20, label %hmir_normalized_7, label %hmir_normalized_6
hmir_normalized_6:
  %t21 = load i64, i64* %t4
  %t22 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_n_f_i_g_u_r_e_d__a_d_d_r_e_s_s(i64 %t21)
  %t23 = icmp eq i64 %t22, 0
  store i1 %t23, i1* %t0
  br label %hmir_normalized_7
hmir_normalized_7:
  %t24 = load i1, i1* %t0
  br i1 %t24, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  ret i64 -38
hmir_normalized_9:
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_O_p_e_n__a_d_d_r_e_s_s_u_6_4_a_d_d_r_e_s_s(i64 %ubb38_ub9e5, i64 %ucc3d, i64 %uc124_uba85) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t12
  store i64 %ucc3d, i64* %t11
  store i64 %uc124_uba85, i64* %t10
  %t13 = load i64, i64* %t12
  %t14 = add i64 %t13, 32
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15, align 1
  store i64 %t16, i64* %t9
  %t17 = call i64 @malloc(i64 80)
  store i64 %t17, i64* %t8
  %t18 = load i64, i64* %t8
  %t19 = icmp eq i64 %t18, 0
  br i1 %t19, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t20 = load i64, i64* %t12
  %t21 = load i64, i64* %t11
  call void @__hmje_range_u64_i64(i64 %t21)
  %t22 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t20, i64 2, i64 %t21, i64 0)
  store i64 %t22, i64* %t7
  %t23 = load i64, i64* %t12
  %t24 = load i64, i64* %t11
  call void @__hmje_range_u64_i64(i64 %t24)
  %t25 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t23, i64 33, i64 %t24, i64 0)
  store i64 %t25, i64* %t6
  ret i64 -12
hmir_normalized_1:
  %t26 = load i64, i64* %t8
  %t27 = call i64 @memset(i64 %t26, i32 0, i64 80)
  %t28 = load i64, i64* %t8
  %t29 = add i64 %t28, 8
  %t30 = load i64, i64* %t11
  %t31 = inttoptr i64 %t29 to i64*
  store i64 %t30, i64* %t31, align 1
  %t32 = load i64, i64* %t12
  %t33 = add i64 %t32, 16
  %t34 = inttoptr i64 %t33 to i64*
  %t35 = load i64, i64* %t34, align 1
  store i64 %t35, i64* %t5
  %t36 = load i64, i64* %t5
  %t37 = icmp eq i64 %t36, 0
  br i1 %t37, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t38 = load i64, i64* %t12
  %t39 = add i64 %t38, 8
  %t40 = load i64, i64* %t8
  %t41 = inttoptr i64 %t39 to i64*
  store i64 %t40, i64* %t41, align 1
  br label %hmir_normalized_4
hmir_normalized_3:
  %t42 = load i64, i64* %t5
  %t43 = load i64, i64* %t8
  %t44 = inttoptr i64 %t42 to i64*
  store i64 %t43, i64* %t44, align 1
  br label %hmir_normalized_4
hmir_normalized_4:
  %t45 = load i64, i64* %t12
  %t46 = add i64 %t45, 16
  %t47 = load i64, i64* %t8
  %t48 = inttoptr i64 %t46 to i64*
  store i64 %t47, i64* %t48, align 1
  %t49 = load i64, i64* %t12
  %t50 = add i64 %t49, 40
  %t51 = load i64, i64* %t12
  %t52 = add i64 %t51, 40
  %t53 = inttoptr i64 %t52 to i64*
  %t54 = load i64, i64* %t53, align 1
  %t55 = call i64 @__hmje_checked_add_u64(i64 %t54, i64 1)
  %t56 = inttoptr i64 %t50 to i64*
  store i64 %t55, i64* %t56, align 1
  %t57 = load i64, i64* %t12
  %t58 = load i64, i64* %t8
  %t59 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_S_e_l_e_c_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t57, i64 %t58)
  store i64 %t59, i64* %t4
  %t60 = load i64, i64* %t12
  %t61 = load i64, i64* %t10
  %t62 = add i64 %t61, 56
  %t63 = inttoptr i64 %t62 to i64*
  %t64 = load i64, i64* %t63, align 1
  call void @__hmje_range_u64_i64(i64 %t64)
  %t65 = load i64, i64* %t10
  %t66 = add i64 %t65, 64
  %t67 = inttoptr i64 %t66 to i64*
  %t68 = load i64, i64* %t67, align 1
  call void @__hmje_range_u64_i64(i64 %t68)
  %t69 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t60, i64 24, i64 %t64, i64 %t68)
  call void @__hmje_range_i64_u64(i64 %t69)
  store i64 %t69, i64* %t3
  %t70 = load i64, i64* %t8
  %t71 = add i64 %t70, 16
  %t72 = load i64, i64* %t3
  %t73 = inttoptr i64 %t71 to i64*
  store i64 %t72, i64* %t73, align 1
  %t74 = load i64, i64* %t3
  %t75 = icmp eq i64 %t74, 0
  br i1 %t75, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t76 = load i64, i64* %t12
  %t77 = load i64, i64* %t8
  %t78 = load i64, i64* %t9
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_e_t_i_r_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t76, i64 %t77, i64 %t78)
  ret i64 -12
hmir_normalized_6:
  %t79 = load i64, i64* %t12
  %t80 = add i64 %t79, 48
  %t81 = inttoptr i64 %t80 to i64*
  %t82 = load i64, i64* %t81, align 1
  %t83 = load i64, i64* %t3
  call void @__hmje_range_u64_i64(i64 %t83)
  %t84 = call i64 @hmje_window_callback2(i64 %t82, i64 %t83, i64 0)
  store i64 %t84, i64* %t2
  %t85 = load i64, i64* %t2
  %t86 = icmp ne i64 %t85, 0
  store i1 %t86, i1* %t1
  br i1 %t86, label %hmir_normalized_8, label %hmir_normalized_7
hmir_normalized_7:
  %t87 = load i64, i64* %t8
  %t88 = add i64 %t87, 72
  %t89 = inttoptr i64 %t88 to i64*
  %t90 = load i64, i64* %t89, align 1
  %t91 = icmp eq i64 %t90, 0
  store i1 %t91, i1* %t1
  br label %hmir_normalized_8
hmir_normalized_8:
  %t92 = load i1, i1* %t1
  br i1 %t92, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t93 = load i64, i64* %t12
  %t94 = load i64, i64* %t8
  %t95 = load i64, i64* %t9
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_e_t_i_r_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t93, i64 %t94, i64 %t95)
  ret i64 -22
hmir_normalized_10:
  %t96 = load i64, i64* %t12
  %t97 = load i64, i64* %t9
  %t98 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_S_e_l_e_c_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t96, i64 %t97)
  store i64 %t98, i64* %t0
  %t99 = load i64, i64* %t11
  call void @__hmje_range_u64_i64(i64 %t99)
  ret i64 %t99
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_O_u_t_c_o_m_e__a_d_d_r_e_s_s_u_6_4_u_6_4(i64 %ubb38_ub9e5, i64 %ucc3d, i64 %uc8fc_uc0ac) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t3
  store i64 %ucc3d, i64* %t2
  store i64 %uc8fc_uc0ac, i64* %t1
  store i64 8, i64* %t0
  %t4 = load i64, i64* %t3
  %t5 = load i64, i64* %t2
  call void @__hmje_range_u64_i64(i64 %t5)
  %t6 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t4, i64 28, i64 %t5, i64 0)
  %t7 = icmp ne i64 %t6, 0
  br i1 %t7, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t8 = load i64, i64* %t0
  %t9 = or i64 %t8, 4
  store i64 %t9, i64* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t10 = load i64, i64* %t3
  %t11 = load i64, i64* %t2
  call void @__hmje_range_u64_i64(i64 %t11)
  %t12 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t10, i64 29, i64 %t11, i64 0)
  call void @__hmje_range_i64_u64(i64 %t12)
  %t13 = load i64, i64* %t1
  %t14 = icmp ne i64 %t12, %t13
  br i1 %t14, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t15 = load i64, i64* %t0
  %t16 = or i64 %t15, 2
  store i64 %t16, i64* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t17 = load i64, i64* %t0
  ret i64 %t17
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_e_a_d_y__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %ubb38_ub9e5, i64 %ub808_ucf54_ub4dc, i64 %uc9c0_uae08) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t5
  store i64 %ub808_ucf54_ub4dc, i64* %t4
  store i64 %uc9c0_uae08, i64* %t3
  %t6 = load i64, i64* %t4
  %t7 = add i64 %t6, 32
  %t8 = inttoptr i64 %t7 to i64*
  %t9 = load i64, i64* %t8, align 1
  store i64 %t9, i64* %t2
  %t10 = load i64, i64* %t2
  %t11 = icmp ne i64 %t10, 2
  br i1 %t11, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i1 1
hmir_normalized_1:
  %t12 = load i64, i64* %t3
  %t13 = load i64, i64* %t4
  %t14 = add i64 %t13, 40
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15, align 1
  %t17 = icmp uge i64 %t12, %t16
  br i1 %t17, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i1 1
hmir_normalized_3:
  %t18 = load i64, i64* %t4
  %t19 = add i64 %t18, 8
  %t20 = inttoptr i64 %t19 to i64*
  %t21 = load i64, i64* %t20, align 1
  store i64 %t21, i64* %t1
  %t22 = load i64, i64* %t5
  %t23 = load i64, i64* %t1
  call void @__hmje_range_u64_i64(i64 %t23)
  %t24 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t22, i64 15, i64 %t23, i64 0)
  %t25 = icmp eq i64 %t24, 0
  br i1 %t25, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i1 1
hmir_normalized_5:
  %t26 = load i64, i64* %t5
  %t27 = load i64, i64* %t1
  call void @__hmje_range_u64_i64(i64 %t27)
  %t28 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t26, i64 28, i64 %t27, i64 0)
  %t29 = icmp ne i64 %t28, 0
  br i1 %t29, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i1 1
hmir_normalized_7:
  %t30 = load i64, i64* %t5
  %t31 = load i64, i64* %t1
  call void @__hmje_range_u64_i64(i64 %t31)
  %t32 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t30, i64 29, i64 %t31, i64 0)
  call void @__hmje_range_i64_u64(i64 %t32)
  %t33 = load i64, i64* %t4
  %t34 = add i64 %t33, 56
  %t35 = inttoptr i64 %t34 to i64*
  %t36 = load i64, i64* %t35, align 1
  %t37 = icmp ne i64 %t32, %t36
  br i1 %t37, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  ret i1 1
hmir_normalized_9:
  %t38 = load i64, i64* %t4
  %t39 = add i64 %t38, 48
  %t40 = inttoptr i64 %t39 to i64*
  %t41 = load i64, i64* %t40, align 1
  store i64 %t41, i64* %t0
  %t42 = load i64, i64* %t5
  %t43 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_W_a_k_e__a_d_d_r_e_s_s(i64 %t42)
  %t44 = load i64, i64* %t0
  %t45 = icmp ne i64 %t43, %t44
  ret i1 %t45
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_T_i_c_k__a_d_d_r_e_s_s(i64 %ubb38_ub9e5) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i1
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i1
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t11
  %t12 = load i64, i64* %t11
  %t13 = add i64 %t12, 40
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  store i64 %t15, i64* %t10
  store i64 0, i64* %t9
  br label %hmir_normalized_0
hmir_normalized_0:
  %t16 = load i64, i64* %t9
  %t17 = load i64, i64* %t10
  %t18 = icmp ult i64 %t16, %t17
  store i1 %t18, i1* %t8
  br i1 %t18, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t19 = load i64, i64* %t11
  %t20 = add i64 %t19, 8
  %t21 = inttoptr i64 %t20 to i64*
  %t22 = load i64, i64* %t21, align 1
  %t23 = icmp ne i64 %t22, 0
  store i1 %t23, i1* %t8
  br label %hmir_normalized_2
hmir_normalized_2:
  %t24 = load i1, i1* %t8
  br i1 %t24, label %hmir_normalized_3, label %hmir_normalized_17
hmir_normalized_3:
  %t25 = load i64, i64* %t11
  %t26 = add i64 %t25, 24
  %t27 = inttoptr i64 %t26 to i64*
  %t28 = load i64, i64* %t27, align 1
  store i64 %t28, i64* %t7
  %t29 = load i64, i64* %t7
  %t30 = icmp eq i64 %t29, 0
  br i1 %t30, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t31 = load i64, i64* %t11
  %t32 = add i64 %t31, 8
  %t33 = inttoptr i64 %t32 to i64*
  %t34 = load i64, i64* %t33, align 1
  store i64 %t34, i64* %t7
  br label %hmir_normalized_5
hmir_normalized_5:
  %t35 = load i64, i64* %t11
  %t36 = add i64 %t35, 24
  %t37 = load i64, i64* %t7
  %t38 = inttoptr i64 %t37 to i64*
  %t39 = load i64, i64* %t38, align 1
  %t40 = inttoptr i64 %t36 to i64*
  store i64 %t39, i64* %t40, align 1
  %t41 = load i64, i64* %t11
  %t42 = add i64 %t41, 32
  %t43 = inttoptr i64 %t42 to i64*
  %t44 = load i64, i64* %t43, align 1
  store i64 %t44, i64* %t6
  %t45 = load i64, i64* %t11
  %t46 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t45, i64 27, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t46)
  store i64 %t46, i64* %t5
  %t47 = load i64, i64* %t7
  %t48 = load i64, i64* %t6
  %t49 = icmp ne i64 %t47, %t48
  store i1 %t49, i1* %t4
  br i1 %t49, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t50 = load i64, i64* %t11
  %t51 = load i64, i64* %t7
  %t52 = load i64, i64* %t5
  %t53 = call i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_e_a_d_y__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %t50, i64 %t51, i64 %t52)
  store i1 %t53, i1* %t4
  br label %hmir_normalized_7
hmir_normalized_7:
  %t54 = load i1, i1* %t4
  br i1 %t54, label %hmir_normalized_8, label %hmir_normalized_16
hmir_normalized_8:
  %t55 = load i64, i64* %t11
  %t56 = load i64, i64* %t7
  %t57 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_S_e_l_e_c_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t55, i64 %t56)
  store i64 %t57, i64* %t3
  store i64 0, i64* %t2
  %t58 = load i64, i64* %t7
  %t59 = add i64 %t58, 32
  %t60 = inttoptr i64 %t59 to i64*
  %t61 = load i64, i64* %t60, align 1
  %t62 = icmp eq i64 %t61, 2
  br i1 %t62, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  %t63 = load i64, i64* %t11
  %t64 = load i64, i64* %t7
  %t65 = add i64 %t64, 8
  %t66 = inttoptr i64 %t65 to i64*
  %t67 = load i64, i64* %t66, align 1
  %t68 = load i64, i64* %t7
  %t69 = add i64 %t68, 56
  %t70 = inttoptr i64 %t69 to i64*
  %t71 = load i64, i64* %t70, align 1
  %t72 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_O_u_t_c_o_m_e__a_d_d_r_e_s_s_u_6_4_u_6_4(i64 %t63, i64 %t67, i64 %t71)
  store i64 %t72, i64* %t2
  br label %hmir_normalized_10
hmir_normalized_10:
  %t73 = load i64, i64* %t11
  %t74 = load i64, i64* %t7
  %t75 = add i64 %t74, 24
  %t76 = inttoptr i64 %t75 to i64*
  %t77 = load i64, i64* %t76, align 1
  %t78 = load i64, i64* %t2
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_m_p_l_e_t_e__a_d_d_r_e_s_s_u_6_4_i_6_4(i64 %t73, i64 %t77, i64 %t78)
  %t79 = load i64, i64* %t7
  %t80 = add i64 %t79, 24
  %t81 = inttoptr i64 %t80 to i64*
  store i64 0, i64* %t81, align 1
  %t82 = load i64, i64* %t7
  %t83 = add i64 %t82, 32
  %t84 = inttoptr i64 %t83 to i64*
  store i64 0, i64* %t84, align 1
  %t85 = load i64, i64* %t11
  %t86 = add i64 %t85, 48
  %t87 = inttoptr i64 %t86 to i64*
  %t88 = load i64, i64* %t87, align 1
  %t89 = load i64, i64* %t7
  %t90 = add i64 %t89, 16
  %t91 = inttoptr i64 %t90 to i64*
  %t92 = load i64, i64* %t91, align 1
  call void @__hmje_range_u64_i64(i64 %t92)
  %t93 = call i64 @hmje_window_callback2(i64 %t88, i64 %t92, i64 0)
  store i64 %t93, i64* %t1
  %t94 = load i64, i64* %t1
  %t95 = icmp ne i64 %t94, 0
  br i1 %t95, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t96 = load i64, i64* %t11
  %t97 = load i64, i64* %t7
  %t98 = load i64, i64* %t6
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_e_t_i_r_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t96, i64 %t97, i64 %t98)
  br label %hmir_normalized_15
hmir_normalized_12:
  %t99 = load i64, i64* %t7
  %t100 = add i64 %t99, 32
  %t101 = inttoptr i64 %t100 to i64*
  %t102 = load i64, i64* %t101, align 1
  %t103 = icmp eq i64 %t102, 0
  br i1 %t103, label %hmir_normalized_13, label %hmir_normalized_14
hmir_normalized_13:
  %t104 = load i64, i64* %t7
  %t105 = add i64 %t104, 32
  %t106 = inttoptr i64 %t105 to i64*
  store i64 1, i64* %t106, align 1
  br label %hmir_normalized_14
hmir_normalized_14:
  %t107 = load i64, i64* %t11
  %t108 = load i64, i64* %t6
  %t109 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_S_e_l_e_c_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t107, i64 %t108)
  store i64 %t109, i64* %t0
  br label %hmir_normalized_15
hmir_normalized_15:
  br label %hmir_normalized_16
hmir_normalized_16:
  %t110 = load i64, i64* %t9
  %t111 = call i64 @__hmje_checked_add_u64(i64 %t110, i64 1)
  store i64 %t111, i64* %t9
  br label %hmir_normalized_0
hmir_normalized_17:
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_D_e_a_d_l_i_n_e__u_6_4_u_6_4(i64 %uc9c0_uae08, i64 %ubc00_ub9ac_ucd08) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %uc9c0_uae08, i64* %t1
  store i64 %ubc00_ub9ac_ucd08, i64* %t0
  %t2 = load i64, i64* %t0
  %t3 = load i64, i64* %t1
  %t4 = call i64 @__hmje_checked_sub_u64(i64 -1, i64 %t3)
  %t5 = icmp ugt i64 %t2, %t4
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 -1
hmir_normalized_1:
  %t6 = load i64, i64* %t1
  %t7 = load i64, i64* %t0
  %t8 = call i64 @__hmje_checked_add_u64(i64 %t6, i64 %t7)
  ret i64 %t8
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_B_l_o_c_k__a_d_d_r_e_s_s_u_6_4(i64 %ubb38_ub9e5, i64 %ud55c_uacc4) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t8
  store i64 %ud55c_uacc4, i64* %t7
  %t9 = load i64, i64* %t8
  %t10 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t9, i64 27, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t10)
  store i64 %t10, i64* %t6
  %t11 = load i64, i64* %t7
  store i64 %t11, i64* %t5
  %t12 = load i64, i64* %t8
  %t13 = add i64 %t12, 8
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  store i64 %t15, i64* %t4
  br label %hmir_normalized_0
hmir_normalized_0:
  %t16 = load i64, i64* %t4
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %hmir_normalized_1, label %hmir_normalized_7
hmir_normalized_1:
  %t18 = load i64, i64* %t4
  %t19 = add i64 %t18, 32
  %t20 = inttoptr i64 %t19 to i64*
  %t21 = load i64, i64* %t20, align 1
  %t22 = icmp eq i64 %t21, 2
  br i1 %t22, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t23 = load i64, i64* %t4
  %t24 = add i64 %t23, 40
  %t25 = inttoptr i64 %t24 to i64*
  %t26 = load i64, i64* %t25, align 1
  %t27 = load i64, i64* %t5
  %t28 = icmp ult i64 %t26, %t27
  br i1 %t28, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t29 = load i64, i64* %t4
  %t30 = add i64 %t29, 40
  %t31 = inttoptr i64 %t30 to i64*
  %t32 = load i64, i64* %t31, align 1
  store i64 %t32, i64* %t5
  br label %hmir_normalized_4
hmir_normalized_4:
  br label %hmir_normalized_6
hmir_normalized_5:
  %t33 = load i64, i64* %t6
  store i64 %t33, i64* %t5
  br label %hmir_normalized_6
hmir_normalized_6:
  %t34 = load i64, i64* %t4
  %t35 = inttoptr i64 %t34 to i64*
  %t36 = load i64, i64* %t35, align 1
  store i64 %t36, i64* %t4
  br label %hmir_normalized_0
hmir_normalized_7:
  store i64 1, i64* %t3
  %t37 = load i64, i64* %t5
  %t38 = load i64, i64* %t6
  %t39 = icmp ugt i64 %t37, %t38
  br i1 %t39, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t40 = load i64, i64* %t5
  %t41 = load i64, i64* %t6
  %t42 = call i64 @__hmje_checked_sub_u64(i64 %t40, i64 %t41)
  store i64 %t42, i64* %t3
  br label %hmir_normalized_9
hmir_normalized_9:
  %t43 = load i64, i64* %t3
  %t44 = icmp ugt i64 %t43, 250
  br i1 %t44, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  store i64 250, i64* %t3
  br label %hmir_normalized_11
hmir_normalized_11:
  %t45 = load i64, i64* %t8
  %t46 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t45, i64 31, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t46)
  store i64 %t46, i64* %t2
  %t47 = load i64, i64* %t2
  %t48 = and i64 %t47, 8
  %t49 = icmp eq i64 %t48, 0
  store i1 %t49, i1* %t1
  br i1 %t49, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t50 = load i64, i64* %t3
  %t51 = icmp ugt i64 %t50, 10
  store i1 %t51, i1* %t1
  br label %hmir_normalized_13
hmir_normalized_13:
  %t52 = load i1, i1* %t1
  br i1 %t52, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  store i64 10, i64* %t3
  br label %hmir_normalized_15
hmir_normalized_15:
  %t53 = load i64, i64* %t8
  %t54 = load i64, i64* %t3
  call void @__hmje_range_u64_i64(i64 %t54)
  %t55 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t53, i64 32, i64 %t54, i64 0)
  store i64 %t55, i64* %t0
  ret void
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_o_o_t_W_a_i_t__a_d_d_r_e_s_s_u_6_4(i64 %ubb38_ub9e5, i64 %ubc00_ub9ac_ucd08) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t11
  store i64 %ubc00_ub9ac_ucd08, i64* %t10
  %t12 = load i64, i64* %t11
  %t13 = add i64 %t12, 72
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  store i64 %t15, i64* %t9
  %t16 = load i64, i64* %t11
  %t17 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t16, i64 27, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t17)
  store i64 %t17, i64* %t8
  %t18 = load i64, i64* %t8
  %t19 = load i64, i64* %t10
  %t20 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_D_e_a_d_l_i_n_e__u_6_4_u_6_4(i64 %t18, i64 %t19)
  store i64 %t20, i64* %t7
  %t21 = load i64, i64* %t11
  %t22 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_W_a_k_e__a_d_d_r_e_s_s(i64 %t21)
  store i64 %t22, i64* %t6
  %t23 = load i64, i64* %t11
  %t24 = load i64, i64* %t9
  call void @__hmje_range_u64_i64(i64 %t24)
  %t25 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t23, i64 29, i64 %t24, i64 0)
  call void @__hmje_range_i64_u64(i64 %t25)
  store i64 %t25, i64* %t5
  br label %hmir_normalized_0
hmir_normalized_0:
  br i1 1, label %hmir_normalized_1, label %hmir_normalized_12
hmir_normalized_1:
  %t26 = load i64, i64* %t11
  %t27 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t26, i64 26, i64 0, i64 0)
  store i64 %t27, i64* %t4
  %t28 = load i64, i64* %t11
  %t29 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_T_i_c_k__a_d_d_r_e_s_s(i64 %t28)
  store i64 %t29, i64* %t3
  %t30 = load i64, i64* %t11
  %t31 = load i64, i64* %t9
  %t32 = load i64, i64* %t5
  %t33 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_O_u_t_c_o_m_e__a_d_d_r_e_s_s_u_6_4_u_6_4(i64 %t30, i64 %t31, i64 %t32)
  store i64 %t33, i64* %t2
  %t34 = load i64, i64* %t2
  %t35 = and i64 %t34, 6
  %t36 = icmp ne i64 %t35, 0
  store i1 %t36, i1* %t1
  br i1 %t36, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t37 = load i64, i64* %t11
  %t38 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t37, i64 27, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t38)
  %t39 = load i64, i64* %t7
  %t40 = icmp uge i64 %t38, %t39
  store i1 %t40, i1* %t1
  br label %hmir_normalized_3
hmir_normalized_3:
  %t41 = load i1, i1* %t1
  br i1 %t41, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t42 = load i64, i64* %t2
  ret i64 %t42
hmir_normalized_5:
  %t43 = load i64, i64* %t9
  %t44 = icmp ne i64 %t43, 0
  store i1 %t44, i1* %t0
  br i1 %t44, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t45 = load i64, i64* %t11
  %t46 = load i64, i64* %t9
  call void @__hmje_range_u64_i64(i64 %t46)
  %t47 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t45, i64 15, i64 %t46, i64 0)
  %t48 = icmp eq i64 %t47, 0
  store i1 %t48, i1* %t0
  br label %hmir_normalized_7
hmir_normalized_7:
  %t49 = load i1, i1* %t0
  br i1 %t49, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t50 = load i64, i64* %t2
  ret i64 %t50
hmir_normalized_9:
  %t51 = load i64, i64* %t11
  %t52 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_W_a_k_e__a_d_d_r_e_s_s(i64 %t51)
  %t53 = load i64, i64* %t6
  %t54 = icmp ne i64 %t52, %t53
  br i1 %t54, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t55 = load i64, i64* %t2
  ret i64 %t55
hmir_normalized_11:
  %t56 = load i64, i64* %t11
  %t57 = load i64, i64* %t7
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_B_l_o_c_k__a_d_d_r_e_s_s_u_6_4(i64 %t56, i64 %t57)
  br label %hmir_normalized_0
hmir_normalized_12:
  ret i64 8
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_A_w_a_i_t__a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %ubb38_ub9e5, i64 %uc885_ub958, i64 %ubc00_ub9ac_ucd08, i64 %ud1a0_ud070) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t8
  store i64 %uc885_ub958, i64* %t7
  store i64 %ubc00_ub9ac_ucd08, i64* %t6
  store i64 %ud1a0_ud070, i64* %t5
  %t9 = load i64, i64* %t5
  %t10 = icmp ne i64 %t9, 0
  store i1 %t10, i1* %t4
  br i1 %t10, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t11 = load i64, i64* %t8
  %t12 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_n_f_i_g_u_r_e_d__a_d_d_r_e_s_s(i64 %t11)
  %t13 = icmp eq i64 %t12, 0
  store i1 %t13, i1* %t4
  br label %hmir_normalized_1
hmir_normalized_1:
  %t14 = load i1, i1* %t4
  br i1 %t14, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 -38
hmir_normalized_3:
  %t15 = load i64, i64* %t7
  %t16 = icmp ne i64 %t15, 11
  store i1 %t16, i1* %t3
  br i1 %t16, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t17 = load i64, i64* %t7
  %t18 = icmp ne i64 %t17, 12
  store i1 %t18, i1* %t3
  br label %hmir_normalized_5
hmir_normalized_5:
  %t19 = load i1, i1* %t3
  br i1 %t19, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i64 -22
hmir_normalized_7:
  %t20 = load i64, i64* %t8
  %t21 = add i64 %t20, 32
  %t22 = inttoptr i64 %t21 to i64*
  %t23 = load i64, i64* %t22, align 1
  store i64 %t23, i64* %t2
  %t24 = load i64, i64* %t2
  %t25 = icmp eq i64 %t24, 0
  br i1 %t25, label %hmir_normalized_8, label %hmir_normalized_13
hmir_normalized_8:
  %t26 = load i64, i64* %t7
  %t27 = icmp eq i64 %t26, 12
  br i1 %t27, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  ret i64 -22
hmir_normalized_10:
  %t28 = load i64, i64* %t8
  %t29 = load i64, i64* %t6
  %t30 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_o_o_t_W_a_i_t__a_d_d_r_e_s_s_u_6_4(i64 %t28, i64 %t29)
  store i64 %t30, i64* %t1
  %t31 = load i64, i64* %t5
  %t32 = icmp eq i64 %t31, 0
  br i1 %t32, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t33 = load i64, i64* %t1
  ret i64 %t33
hmir_normalized_12:
  %t34 = load i64, i64* %t8
  %t35 = load i64, i64* %t5
  %t36 = load i64, i64* %t1
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_C_o_m_p_l_e_t_e__a_d_d_r_e_s_s_u_6_4_i_6_4(i64 %t34, i64 %t35, i64 %t36)
  ret i64 0
hmir_normalized_13:
  %t37 = load i64, i64* %t2
  %t38 = add i64 %t37, 24
  %t39 = load i64, i64* %t5
  %t40 = inttoptr i64 %t38 to i64*
  store i64 %t39, i64* %t40, align 1
  %t41 = load i64, i64* %t7
  %t42 = icmp eq i64 %t41, 12
  br i1 %t42, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t43 = load i64, i64* %t2
  %t44 = add i64 %t43, 72
  %t45 = inttoptr i64 %t44 to i64*
  store i64 1, i64* %t45, align 1
  %t46 = load i64, i64* %t2
  %t47 = add i64 %t46, 32
  %t48 = inttoptr i64 %t47 to i64*
  store i64 1, i64* %t48, align 1
  br label %hmir_normalized_16
hmir_normalized_15:
  %t49 = load i64, i64* %t8
  %t50 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t49, i64 27, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t50)
  store i64 %t50, i64* %t0
  %t51 = load i64, i64* %t2
  %t52 = add i64 %t51, 32
  %t53 = inttoptr i64 %t52 to i64*
  store i64 2, i64* %t53, align 1
  %t54 = load i64, i64* %t2
  %t55 = add i64 %t54, 40
  %t56 = load i64, i64* %t0
  %t57 = load i64, i64* %t6
  %t58 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_D_e_a_d_l_i_n_e__u_6_4_u_6_4(i64 %t56, i64 %t57)
  %t59 = inttoptr i64 %t55 to i64*
  store i64 %t58, i64* %t59, align 1
  %t60 = load i64, i64* %t2
  %t61 = add i64 %t60, 48
  %t62 = load i64, i64* %t8
  %t63 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_W_a_k_e__a_d_d_r_e_s_s(i64 %t62)
  %t64 = inttoptr i64 %t61 to i64*
  store i64 %t63, i64* %t64, align 1
  %t65 = load i64, i64* %t2
  %t66 = add i64 %t65, 56
  %t67 = load i64, i64* %t8
  %t68 = load i64, i64* %t2
  %t69 = add i64 %t68, 8
  %t70 = inttoptr i64 %t69 to i64*
  %t71 = load i64, i64* %t70, align 1
  call void @__hmje_range_u64_i64(i64 %t71)
  %t72 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t67, i64 29, i64 %t71, i64 0)
  call void @__hmje_range_i64_u64(i64 %t72)
  %t73 = inttoptr i64 %t66 to i64*
  store i64 %t72, i64* %t73, align 1
  br label %hmir_normalized_16
hmir_normalized_16:
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_u_n__a_d_d_r_e_s_s(i64 %ubb38_ub9e5) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i1
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t8
  %t9 = load i64, i64* %t8
  %t10 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_I_s_C_h_i_l_d__a_d_d_r_e_s_s(i64 %t9)
  %t11 = icmp ne i64 %t10, 0
  br i1 %t11, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 -22
hmir_normalized_1:
  %t12 = load i64, i64* %t8
  %t13 = add i64 %t12, 80
  %t14 = inttoptr i64 %t13 to i64*
  store i64 1, i64* %t14, align 1
  br label %hmir_normalized_2
hmir_normalized_2:
  br i1 1, label %hmir_normalized_3, label %hmir_normalized_16
hmir_normalized_3:
  %t15 = load i64, i64* %t8
  %t16 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t15, i64 26, i64 0, i64 0)
  store i64 %t16, i64* %t7
  %t17 = load i64, i64* %t8
  %t18 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_T_i_c_k__a_d_d_r_e_s_s(i64 %t17)
  store i64 %t18, i64* %t6
  %t19 = load i64, i64* %t8
  %t20 = add i64 %t19, 40
  %t21 = inttoptr i64 %t20 to i64*
  %t22 = load i64, i64* %t21, align 1
  %t23 = icmp eq i64 %t22, 0
  store i1 %t23, i1* %t5
  br i1 %t23, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t24 = load i64, i64* %t8
  %t25 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t24, i64 5, i64 0, i64 0)
  %t26 = icmp eq i64 %t25, 0
  store i1 %t26, i1* %t5
  br label %hmir_normalized_5
hmir_normalized_5:
  %t27 = load i1, i1* %t5
  br i1 %t27, label %hmir_normalized_6, label %hmir_normalized_15
hmir_normalized_6:
  %t28 = load i64, i64* %t8
  %t29 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t28, i64 31, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t29)
  store i64 %t29, i64* %t4
  %t30 = load i64, i64* %t4
  %t31 = and i64 %t30, 1
  %t32 = icmp ne i64 %t31, 0
  store i1 %t32, i1* %t3
  br i1 %t32, label %hmir_normalized_8, label %hmir_normalized_7
hmir_normalized_7:
  %t33 = load i64, i64* %t4
  %t34 = lshr i64 %t33, 8
  %t35 = icmp eq i64 %t34, 1
  store i1 %t35, i1* %t3
  br label %hmir_normalized_8
hmir_normalized_8:
  %t36 = load i1, i1* %t3
  store i1 %t36, i1* %t2
  br i1 %t36, label %hmir_normalized_10, label %hmir_normalized_9
hmir_normalized_9:
  %t37 = load i64, i64* %t4
  %t38 = and i64 %t37, 4
  %t39 = icmp eq i64 %t38, 0
  store i1 %t39, i1* %t2
  br label %hmir_normalized_10
hmir_normalized_10:
  %t40 = load i1, i1* %t2
  br i1 %t40, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t41 = load i64, i64* %t8
  %t42 = add i64 %t41, 80
  %t43 = inttoptr i64 %t42 to i64*
  store i64 0, i64* %t43, align 1
  ret i64 0
hmir_normalized_12:
  %t44 = load i64, i64* %t4
  %t45 = and i64 %t44, 2
  %t46 = icmp ne i64 %t45, 0
  br i1 %t46, label %hmir_normalized_13, label %hmir_normalized_14
hmir_normalized_13:
  %t47 = load i64, i64* %t8
  %t48 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t47, i64 34, i64 0, i64 0)
  store i64 %t48, i64* %t1
  %t49 = load i64, i64* %t8
  %t50 = add i64 %t49, 80
  %t51 = inttoptr i64 %t50 to i64*
  store i64 0, i64* %t51, align 1
  ret i64 1
hmir_normalized_14:
  br label %hmir_normalized_15
hmir_normalized_15:
  %t52 = load i64, i64* %t8
  %t53 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t52, i64 27, i64 0, i64 0)
  call void @__hmje_range_i64_u64(i64 %t53)
  store i64 %t53, i64* %t0
  %t54 = load i64, i64* %t8
  %t55 = load i64, i64* %t0
  %t56 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_D_e_a_d_l_i_n_e__u_6_4_u_6_4(i64 %t55, i64 250)
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_B_l_o_c_k__a_d_d_r_e_s_s_u_6_4(i64 %t54, i64 %t56)
  br label %hmir_normalized_2
hmir_normalized_16:
  %t57 = load i64, i64* %t8
  %t58 = add i64 %t57, 80
  %t59 = inttoptr i64 %t58 to i64*
  store i64 0, i64* %t59, align 1
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_F_i_n_i_s_h__a_d_d_r_e_s_s(i64 %ubb38_ub9e5) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  store i64 %ubb38_ub9e5, i64* %t6
  %t7 = load i64, i64* %t6
  %t8 = add i64 %t7, 32
  %t9 = inttoptr i64 %t8 to i64*
  %t10 = load i64, i64* %t9, align 1
  store i64 %t10, i64* %t5
  %t11 = load i64, i64* %t5
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t13 = load i64, i64* %t6
  %t14 = load i64, i64* %t5
  %t15 = add i64 %t14, 8
  %t16 = inttoptr i64 %t15 to i64*
  %t17 = load i64, i64* %t16, align 1
  call void @__hmje_range_u64_i64(i64 %t17)
  %t18 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t13, i64 2, i64 %t17, i64 0)
  store i64 %t18, i64* %t4
  %t19 = load i64, i64* %t5
  %t20 = add i64 %t19, 32
  %t21 = inttoptr i64 %t20 to i64*
  store i64 3, i64* %t21, align 1
  ret i64 0
hmir_normalized_1:
  %t22 = load i64, i64* %t6
  %t23 = add i64 %t22, 72
  %t24 = inttoptr i64 %t23 to i64*
  %t25 = load i64, i64* %t24, align 1
  store i64 %t25, i64* %t3
  %t26 = load i64, i64* %t3
  %t27 = icmp ne i64 %t26, 0
  br i1 %t27, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t28 = load i64, i64* %t6
  %t29 = load i64, i64* %t3
  call void @__hmje_range_u64_i64(i64 %t29)
  %t30 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t28, i64 2, i64 %t29, i64 0)
  store i64 %t30, i64* %t2
  %t31 = load i64, i64* %t6
  %t32 = load i64, i64* %t3
  call void @__hmje_range_u64_i64(i64 %t32)
  %t33 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_N_a_t_i_v_e__a_d_d_r_e_s_s_u_6_4_i_6_4_i_6_4(i64 %t31, i64 33, i64 %t32, i64 0)
  store i64 %t33, i64* %t1
  %t34 = load i64, i64* %t6
  %t35 = add i64 %t34, 72
  %t36 = inttoptr i64 %t35 to i64*
  store i64 0, i64* %t36, align 1
  %t37 = load i64, i64* %t6
  %t38 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_S_e_l_e_c_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t37, i64 0)
  store i64 %t38, i64* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t39 = load i64, i64* %t6
  %t40 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_W_i_n_d_o_w_C_o_r_e_R_u_n__a_d_d_r_e_s_s(i64 %t39)
  ret i64 %t40
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %uc0c1_ud0dc) noredzone {
entry:
  %t0 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = inttoptr i64 %t1 to i32*
  %t3 = load i32, i32* %t2, align 1
  %t4 = zext i32 %t3 to i64
  ret i64 %t4
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %uc0c1_ud0dc, i64 %ubc88_ud638) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t1
  store i64 %ubc88_ud638, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = add i64 %t2, 8
  %t4 = load i64, i64* %t0
  %t5 = call i64 @__hmje_checked_mul_u64(i64 %t4, i64 56)
  %t6 = add i64 %t3, %t5
  ret i64 %t6
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_B_e_g_i_n__a_d_d_r_e_s_s(i64 %uc0c1_ud0dc) noredzone {
entry:
  %t0 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = add i64 %t1, 4
  %t3 = inttoptr i64 %t2 to i32*
  %t4 = load i32, i32* %t3, align 1
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i1 0
hmir_normalized_1:
  %t6 = load i64, i64* %t0
  %t7 = add i64 %t6, 4
  %t8 = inttoptr i64 %t7 to i32*
  store i32 1, i32* %t8, align 1
  ret i1 1
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_B_i_n_d_V_a_l_i_d__a_d_d_r_e_s_s(i64 %uc785_ub825) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %uc785_ub825, i64* %t4
  %t5 = load i64, i64* %t4
  %t6 = inttoptr i64 %t5 to i64*
  %t7 = load i64, i64* %t6, align 1
  %t8 = icmp eq i64 %t7, 0
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i1 0
hmir_normalized_1:
  %t9 = load i64, i64* %t4
  %t10 = add i64 %t9, 8
  %t11 = inttoptr i64 %t10 to i64*
  %t12 = load i64, i64* %t11, align 1
  store i64 %t12, i64* %t3
  %t13 = load i64, i64* %t3
  %t14 = icmp eq i64 %t13, 0
  store i1 %t14, i1* %t2
  br i1 %t14, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t15 = load i64, i64* %t3
  %t16 = icmp ugt i64 %t15, 65536
  store i1 %t16, i1* %t2
  br label %hmir_normalized_3
hmir_normalized_3:
  %t17 = load i1, i1* %t2
  br i1 %t17, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i1 0
hmir_normalized_5:
  %t18 = load i64, i64* %t4
  %t19 = add i64 %t18, 24
  %t20 = inttoptr i64 %t19 to i64*
  %t21 = load i64, i64* %t20, align 1
  store i64 %t21, i64* %t1
  %t22 = load i64, i64* %t1
  %t23 = icmp ugt i64 %t22, 65536
  br i1 %t23, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i1 0
hmir_normalized_7:
  %t24 = load i64, i64* %t1
  %t25 = icmp ne i64 %t24, 0
  store i1 %t25, i1* %t0
  br i1 %t25, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t26 = load i64, i64* %t4
  %t27 = add i64 %t26, 16
  %t28 = inttoptr i64 %t27 to i64*
  %t29 = load i64, i64* %t28, align 1
  %t30 = icmp eq i64 %t29, 0
  store i1 %t30, i1* %t0
  br label %hmir_normalized_9
hmir_normalized_9:
  %t31 = load i1, i1* %t0
  br i1 %t31, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  ret i1 0
hmir_normalized_11:
  ret i1 1
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_s_t_o_r_e_V_a_l_i_d__a_d_d_r_e_s_s(i64 %uc785_ub825) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %uc785_ub825, i64* %t2
  %t3 = load i64, i64* %t2
  %t4 = inttoptr i64 %t3 to i64*
  %t5 = load i64, i64* %t4, align 1
  %t6 = icmp eq i64 %t5, 0
  br i1 %t6, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i1 0
hmir_normalized_1:
  %t7 = load i64, i64* %t2
  %t8 = add i64 %t7, 8
  %t9 = inttoptr i64 %t8 to i64*
  %t10 = load i64, i64* %t9, align 1
  store i64 %t10, i64* %t1
  %t11 = load i64, i64* %t1
  %t12 = icmp eq i64 %t11, 0
  store i1 %t12, i1* %t0
  br i1 %t12, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t13 = load i64, i64* %t1
  %t14 = icmp ugt i64 %t13, 65536
  store i1 %t14, i1* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t15 = load i1, i1* %t0
  br i1 %t15, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i1 0
hmir_normalized_5:
  %t16 = load i64, i64* %t2
  %t17 = add i64 %t16, 24
  %t18 = inttoptr i64 %t17 to i64*
  %t19 = load i64, i64* %t18, align 1
  %t20 = icmp ne i64 %t19, 0
  ret i1 %t20
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_F_i_n_d__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %uc0c1_ud0dc, i64 %ud0a4, i64 %uae38_uc774) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t4
  store i64 %ud0a4, i64* %t3
  store i64 %uae38_uc774, i64* %t2
  store i64 0, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_0:
  %t5 = load i64, i64* %t1
  %t6 = load i64, i64* %t4
  %t7 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t6)
  %t8 = icmp ult i64 %t5, %t7
  br i1 %t8, label %hmir_normalized_1, label %hmir_normalized_6
hmir_normalized_1:
  %t9 = load i64, i64* %t4
  %t10 = load i64, i64* %t1
  %t11 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %t9, i64 %t10)
  store i64 %t11, i64* %t0
  %t12 = load i64, i64* %t0
  %t13 = add i64 %t12, 24
  %t14 = inttoptr i64 %t13 to i32*
  %t15 = load i32, i32* %t14, align 1
  %t16 = zext i32 %t15 to i64
  %t17 = load i64, i64* %t2
  %t18 = icmp eq i64 %t16, %t17
  br i1 %t18, label %hmir_normalized_2, label %hmir_normalized_5
hmir_normalized_2:
  %t19 = load i64, i64* %t0
  %t20 = add i64 %t19, 8
  %t21 = inttoptr i64 %t20 to i64*
  %t22 = load i64, i64* %t21, align 1
  %t23 = load i64, i64* %t3
  %t24 = load i64, i64* %t2
  %t25 = call i32 @memcmp(i64 %t22, i64 %t23, i64 %t24)
  %t26 = icmp eq i32 %t25, 0
  br i1 %t26, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t27 = load i64, i64* %t0
  ret i64 %t27
hmir_normalized_4:
  br label %hmir_normalized_5
hmir_normalized_5:
  %t28 = load i64, i64* %t1
  %t29 = call i64 @__hmje_checked_add_u64(i64 %t28, i64 1)
  store i64 %t29, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_6:
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_B_i_n_d__a_d_d_r_e_s_s_u_6_4_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %uc2dd_ubcc4_uc790, i64 %uc785_ub825) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t10
  store i64 %uc2dd_ubcc4_uc790, i64* %t9
  store i64 %uc785_ub825, i64* %t8
  %t11 = load i64, i64* %t8
  %t12 = call i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_B_i_n_d_V_a_l_i_d__a_d_d_r_e_s_s(i64 %t11)
  %t13 = icmp eq i1 %t12, 0
  br i1 %t13, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t14 = load i64, i64* %t8
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15, align 1
  store i64 %t16, i64* %t7
  %t17 = load i64, i64* %t8
  %t18 = add i64 %t17, 8
  %t19 = inttoptr i64 %t18 to i64*
  %t20 = load i64, i64* %t19, align 1
  store i64 %t20, i64* %t6
  %t21 = load i64, i64* %t8
  %t22 = add i64 %t21, 16
  %t23 = inttoptr i64 %t22 to i64*
  %t24 = load i64, i64* %t23, align 1
  store i64 %t24, i64* %t5
  %t25 = load i64, i64* %t8
  %t26 = add i64 %t25, 24
  %t27 = inttoptr i64 %t26 to i64*
  %t28 = load i64, i64* %t27, align 1
  store i64 %t28, i64* %t4
  %t29 = load i64, i64* %t10
  %t30 = load i64, i64* %t7
  %t31 = load i64, i64* %t6
  %t32 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_F_i_n_d__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %t29, i64 %t30, i64 %t31)
  store i64 %t32, i64* %t3
  %t33 = load i64, i64* %t3
  %t34 = icmp eq i64 %t33, 0
  br i1 %t34, label %hmir_normalized_2, label %hmir_normalized_7
hmir_normalized_2:
  %t35 = load i64, i64* %t10
  %t36 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t35)
  store i64 %t36, i64* %t2
  %t37 = load i64, i64* %t2
  %t38 = icmp uge i64 %t37, 256
  br i1 %t38, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  ret i64 0
hmir_normalized_4:
  %t39 = load i64, i64* %t10
  %t40 = load i64, i64* %t2
  %t41 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %t39, i64 %t40)
  store i64 %t41, i64* %t3
  %t42 = load i64, i64* %t10
  %t43 = load i64, i64* %t2
  %t44 = call i64 @__hmje_checked_add_u64(i64 %t43, i64 1)
  call void @__hmje_range_u64_u32(i64 %t44)
  %t45 = trunc i64 %t44 to i32
  %t46 = inttoptr i64 %t42 to i32*
  store i32 %t45, i32* %t46, align 1
  %t47 = load i64, i64* %t6
  %t48 = call i64 @__hmje_checked_add_u64(i64 %t47, i64 1)
  %t49 = call i64 @malloc(i64 %t48)
  store i64 %t49, i64* %t1
  %t50 = load i64, i64* %t3
  %t51 = add i64 %t50, 8
  %t52 = load i64, i64* %t1
  %t53 = inttoptr i64 %t51 to i64*
  store i64 %t52, i64* %t53, align 1
  %t54 = load i64, i64* %t1
  %t55 = icmp eq i64 %t54, 0
  br i1 %t55, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t56 = load i64, i64* %t10
  %t57 = load i64, i64* %t2
  call void @__hmje_range_u64_u32(i64 %t57)
  %t58 = trunc i64 %t57 to i32
  %t59 = inttoptr i64 %t56 to i32*
  store i32 %t58, i32* %t59, align 1
  ret i64 0
hmir_normalized_6:
  %t60 = load i64, i64* %t1
  %t61 = load i64, i64* %t7
  %t62 = load i64, i64* %t6
  %t63 = call i64 @memcpy(i64 %t60, i64 %t61, i64 %t62)
  %t64 = load i64, i64* %t1
  %t65 = load i64, i64* %t6
  %t66 = add i64 %t64, %t65
  %t67 = inttoptr i64 %t66 to i8*
  store i8 0, i8* %t67, align 1
  %t68 = load i64, i64* %t3
  %t69 = add i64 %t68, 24
  %t70 = load i64, i64* %t6
  call void @__hmje_range_u64_u32(i64 %t70)
  %t71 = trunc i64 %t70 to i32
  %t72 = inttoptr i64 %t69 to i32*
  store i32 %t71, i32* %t72, align 1
  br label %hmir_normalized_7
hmir_normalized_7:
  %t73 = load i64, i64* %t4
  %t74 = call i64 @__hmje_checked_add_u64(i64 %t73, i64 1)
  %t75 = call i64 @malloc(i64 %t74)
  store i64 %t75, i64* %t0
  %t76 = load i64, i64* %t0
  %t77 = icmp eq i64 %t76, 0
  br i1 %t77, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  ret i64 0
hmir_normalized_9:
  %t78 = load i64, i64* %t4
  %t79 = icmp ne i64 %t78, 0
  br i1 %t79, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t80 = load i64, i64* %t0
  %t81 = load i64, i64* %t5
  %t82 = load i64, i64* %t4
  %t83 = call i64 @memcpy(i64 %t80, i64 %t81, i64 %t82)
  br label %hmir_normalized_11
hmir_normalized_11:
  %t84 = load i64, i64* %t0
  %t85 = load i64, i64* %t4
  %t86 = add i64 %t84, %t85
  %t87 = inttoptr i64 %t86 to i8*
  store i8 0, i8* %t87, align 1
  %t88 = load i64, i64* %t3
  %t89 = add i64 %t88, 16
  %t90 = inttoptr i64 %t89 to i64*
  %t91 = load i64, i64* %t90, align 1
  call void @free(i64 %t91)
  %t92 = load i64, i64* %t3
  %t93 = add i64 %t92, 16
  %t94 = load i64, i64* %t0
  %t95 = inttoptr i64 %t93 to i64*
  store i64 %t94, i64* %t95, align 1
  %t96 = load i64, i64* %t3
  %t97 = add i64 %t96, 28
  %t98 = load i64, i64* %t4
  call void @__hmje_range_u64_u32(i64 %t98)
  %t99 = trunc i64 %t98 to i32
  %t100 = inttoptr i64 %t97 to i32*
  store i32 %t99, i32* %t100, align 1
  %t101 = load i64, i64* %t3
  %t102 = load i64, i64* %t9
  %t103 = inttoptr i64 %t101 to i64*
  store i64 %t102, i64* %t103, align 1
  %t104 = load i64, i64* %t3
  %t105 = add i64 %t104, 52
  %t106 = inttoptr i64 %t105 to i32*
  store i32 0, i32* %t106, align 1
  %t107 = load i64, i64* %t8
  %t108 = add i64 %t107, 32
  %t109 = inttoptr i64 %t108 to i64*
  %t110 = load i64, i64* %t109, align 1
  %t111 = icmp ne i64 %t110, 0
  br i1 %t111, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t112 = load i64, i64* %t3
  %t113 = add i64 %t112, 52
  %t114 = inttoptr i64 %t113 to i32*
  store i32 1, i32* %t114, align 1
  br label %hmir_normalized_13
hmir_normalized_13:
  %t115 = load i64, i64* %t3
  ret i64 %t115
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_u_n_t_i_m_e__a_d_d_r_e_s_s_u_6_4(i64 %uc0c1_ud0dc, i64 %uc2dd_ubcc4_uc790) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t3
  store i64 %uc2dd_ubcc4_uc790, i64* %t2
  %t4 = load i64, i64* %t2
  %t5 = icmp eq i64 %t4, 0
  br i1 %t5, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  store i64 0, i64* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t6 = load i64, i64* %t1
  %t7 = load i64, i64* %t3
  %t8 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t7)
  %t9 = icmp ult i64 %t6, %t8
  br i1 %t9, label %hmir_normalized_3, label %hmir_normalized_6
hmir_normalized_3:
  %t10 = load i64, i64* %t3
  %t11 = load i64, i64* %t1
  %t12 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %t10, i64 %t11)
  store i64 %t12, i64* %t0
  %t13 = load i64, i64* %t0
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  %t16 = load i64, i64* %t2
  %t17 = icmp eq i64 %t15, %t16
  br i1 %t17, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t18 = load i64, i64* %t0
  ret i64 %t18
hmir_normalized_5:
  %t19 = load i64, i64* %t1
  %t20 = call i64 @__hmje_checked_add_u64(i64 %t19, i64 1)
  store i64 %t20, i64* %t1
  br label %hmir_normalized_2
hmir_normalized_6:
  ret i64 0
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_C_l_o_s_e__a_d_d_r_e_s_s_u_6_4(i64 %ub808_ucf54_ub4dc, i64 %uc885_ub8cc) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %ub808_ucf54_ub4dc, i64* %t1
  store i64 %uc885_ub8cc, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = icmp eq i64 %t2, 0
  br i1 %t3, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i1 0
hmir_normalized_1:
  %t4 = load i64, i64* %t1
  %t5 = inttoptr i64 %t4 to i64*
  store i64 0, i64* %t5, align 1
  %t6 = load i64, i64* %t0
  %t7 = icmp eq i64 %t6, 0
  br i1 %t7, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t8 = load i64, i64* %t1
  %t9 = add i64 %t8, 52
  %t10 = inttoptr i64 %t9 to i32*
  store i32 0, i32* %t10, align 1
  br label %hmir_normalized_3
hmir_normalized_3:
  ret i1 1
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_F_r_a_m_e__a_d_d_r_e_s_s_i_3_2_i_3_2_i_3_2_i_3_2(i64 %ub808_ucf54_ub4dc, i32 %uac00_ub85c, i32 %uc138_ub85c, i32 %ub108_ube44, i32 %ub192_uc774) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i1
  %t6 = alloca i32
  %t7 = alloca i32
  %t8 = alloca i32
  %t9 = alloca i32
  %t10 = alloca i64
  store i64 %ub808_ucf54_ub4dc, i64* %t10
  store i32 %uac00_ub85c, i32* %t9
  store i32 %uc138_ub85c, i32* %t8
  store i32 %ub108_ube44, i32* %t7
  store i32 %ub192_uc774, i32* %t6
  %t11 = load i64, i64* %t10
  %t12 = icmp eq i64 %t11, 0
  store i1 %t12, i1* %t5
  br i1 %t12, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t13 = load i32, i32* %t7
  %t14 = icmp slt i32 %t13, 1
  store i1 %t14, i1* %t5
  br label %hmir_normalized_1
hmir_normalized_1:
  %t15 = load i1, i1* %t5
  store i1 %t15, i1* %t4
  br i1 %t15, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t16 = load i32, i32* %t6
  %t17 = icmp slt i32 %t16, 1
  store i1 %t17, i1* %t4
  br label %hmir_normalized_3
hmir_normalized_3:
  %t18 = load i1, i1* %t4
  br i1 %t18, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i1 0
hmir_normalized_5:
  %t19 = load i64, i64* %t10
  %t20 = add i64 %t19, 48
  %t21 = inttoptr i64 %t20 to i32*
  %t22 = load i32, i32* %t21, align 1
  %t23 = icmp ne i32 %t22, 0
  store i1 %t23, i1* %t3
  br i1 %t23, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t24 = load i64, i64* %t10
  %t25 = add i64 %t24, 32
  %t26 = inttoptr i64 %t25 to i32*
  %t27 = load i32, i32* %t26, align 1
  %t28 = load i32, i32* %t9
  %t29 = icmp eq i32 %t27, %t28
  store i1 %t29, i1* %t3
  br label %hmir_normalized_7
hmir_normalized_7:
  %t30 = load i1, i1* %t3
  store i1 %t30, i1* %t2
  br i1 %t30, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t31 = load i64, i64* %t10
  %t32 = add i64 %t31, 36
  %t33 = inttoptr i64 %t32 to i32*
  %t34 = load i32, i32* %t33, align 1
  %t35 = load i32, i32* %t8
  %t36 = icmp eq i32 %t34, %t35
  store i1 %t36, i1* %t2
  br label %hmir_normalized_9
hmir_normalized_9:
  %t37 = load i1, i1* %t2
  store i1 %t37, i1* %t1
  br i1 %t37, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t38 = load i64, i64* %t10
  %t39 = add i64 %t38, 40
  %t40 = inttoptr i64 %t39 to i32*
  %t41 = load i32, i32* %t40, align 1
  %t42 = load i32, i32* %t7
  %t43 = icmp eq i32 %t41, %t42
  store i1 %t43, i1* %t1
  br label %hmir_normalized_11
hmir_normalized_11:
  %t44 = load i1, i1* %t1
  store i1 %t44, i1* %t0
  br i1 %t44, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t45 = load i64, i64* %t10
  %t46 = add i64 %t45, 44
  %t47 = inttoptr i64 %t46 to i32*
  %t48 = load i32, i32* %t47, align 1
  %t49 = load i32, i32* %t6
  %t50 = icmp eq i32 %t48, %t49
  store i1 %t50, i1* %t0
  br label %hmir_normalized_13
hmir_normalized_13:
  %t51 = load i1, i1* %t0
  br i1 %t51, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  ret i1 0
hmir_normalized_15:
  %t52 = load i64, i64* %t10
  %t53 = add i64 %t52, 32
  %t54 = load i32, i32* %t9
  %t55 = inttoptr i64 %t53 to i32*
  store i32 %t54, i32* %t55, align 1
  %t56 = load i64, i64* %t10
  %t57 = add i64 %t56, 36
  %t58 = load i32, i32* %t8
  %t59 = inttoptr i64 %t57 to i32*
  store i32 %t58, i32* %t59, align 1
  %t60 = load i64, i64* %t10
  %t61 = add i64 %t60, 40
  %t62 = load i32, i32* %t7
  %t63 = inttoptr i64 %t61 to i32*
  store i32 %t62, i32* %t63, align 1
  %t64 = load i64, i64* %t10
  %t65 = add i64 %t64, 44
  %t66 = load i32, i32* %t6
  %t67 = inttoptr i64 %t65 to i32*
  store i32 %t66, i32* %t67, align 1
  %t68 = load i64, i64* %t10
  %t69 = add i64 %t68, 48
  %t70 = inttoptr i64 %t69 to i32*
  store i32 1, i32* %t70, align 1
  ret i1 1
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_s_t_o_r_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %uc785_ub825) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t12
  store i64 %uc785_ub825, i64* %t11
  %t13 = load i64, i64* %t11
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  store i64 %t15, i64* %t10
  %t16 = load i64, i64* %t11
  %t17 = add i64 %t16, 8
  %t18 = inttoptr i64 %t17 to i64*
  %t19 = load i64, i64* %t18, align 1
  store i64 %t19, i64* %t9
  %t20 = load i64, i64* %t11
  %t21 = add i64 %t20, 16
  %t22 = inttoptr i64 %t21 to i64*
  %t23 = load i64, i64* %t22, align 1
  store i64 %t23, i64* %t8
  %t24 = load i64, i64* %t11
  %t25 = add i64 %t24, 24
  %t26 = inttoptr i64 %t25 to i64*
  %t27 = load i64, i64* %t26, align 1
  store i64 %t27, i64* %t7
  %t28 = load i64, i64* %t11
  %t29 = add i64 %t28, 32
  %t30 = inttoptr i64 %t29 to i64*
  %t31 = load i64, i64* %t30, align 1
  store i64 %t31, i64* %t6
  store i64 0, i64* %t5
  br label %hmir_normalized_0
hmir_normalized_0:
  %t32 = load i64, i64* %t5
  %t33 = load i64, i64* %t12
  %t34 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t33)
  %t35 = icmp ult i64 %t32, %t34
  br i1 %t35, label %hmir_normalized_1, label %hmir_normalized_16
hmir_normalized_1:
  %t36 = load i64, i64* %t12
  %t37 = load i64, i64* %t5
  %t38 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %t36, i64 %t37)
  store i64 %t38, i64* %t4
  %t39 = load i64, i64* %t4
  %t40 = add i64 %t39, 28
  %t41 = inttoptr i64 %t40 to i32*
  %t42 = load i32, i32* %t41, align 1
  %t43 = zext i32 %t42 to i64
  store i64 %t43, i64* %t3
  %t44 = load i64, i64* %t4
  %t45 = add i64 %t44, 52
  %t46 = inttoptr i64 %t45 to i32*
  %t47 = load i32, i32* %t46, align 1
  %t48 = icmp ne i32 %t47, 0
  store i1 %t48, i1* %t2
  br i1 %t48, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t49 = load i64, i64* %t3
  %t50 = icmp ugt i64 %t49, 0
  store i1 %t50, i1* %t2
  br label %hmir_normalized_3
hmir_normalized_3:
  %t51 = load i1, i1* %t2
  store i1 %t51, i1* %t1
  br i1 %t51, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t52 = load i64, i64* %t4
  %t53 = add i64 %t52, 24
  %t54 = inttoptr i64 %t53 to i32*
  %t55 = load i32, i32* %t54, align 1
  %t56 = zext i32 %t55 to i64
  %t57 = load i64, i64* %t9
  %t58 = icmp uge i64 %t56, %t57
  store i1 %t58, i1* %t1
  br label %hmir_normalized_5
hmir_normalized_5:
  %t59 = load i1, i1* %t1
  br i1 %t59, label %hmir_normalized_6, label %hmir_normalized_15
hmir_normalized_6:
  store i1 1, i1* %t0
  %t60 = load i64, i64* %t9
  %t61 = icmp ne i64 %t60, 0
  br i1 %t61, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t62 = load i64, i64* %t4
  %t63 = add i64 %t62, 8
  %t64 = inttoptr i64 %t63 to i64*
  %t65 = load i64, i64* %t64, align 1
  %t66 = load i64, i64* %t10
  %t67 = load i64, i64* %t9
  %t68 = call i32 @memcmp(i64 %t65, i64 %t66, i64 %t67)
  %t69 = icmp eq i32 %t68, 0
  store i1 %t69, i1* %t0
  br label %hmir_normalized_8
hmir_normalized_8:
  %t70 = load i1, i1* %t0
  br i1 %t70, label %hmir_normalized_9, label %hmir_normalized_14
hmir_normalized_9:
  %t71 = load i64, i64* %t8
  %t72 = icmp eq i64 %t71, 0
  br i1 %t72, label %hmir_normalized_10, label %hmir_normalized_13
hmir_normalized_10:
  %t73 = load i64, i64* %t6
  %t74 = load i64, i64* %t3
  %t75 = icmp ult i64 %t73, %t74
  br i1 %t75, label %hmir_normalized_11, label %hmir_normalized_12
hmir_normalized_11:
  %t76 = load i64, i64* %t3
  call void @__hmje_range_u64_i64(i64 %t76)
  %t77 = call i64 @__hmje_checked_sub_i64(i64 0, i64 %t76)
  ret i64 %t77
hmir_normalized_12:
  %t78 = load i64, i64* %t7
  %t79 = load i64, i64* %t4
  %t80 = add i64 %t79, 16
  %t81 = inttoptr i64 %t80 to i64*
  %t82 = load i64, i64* %t81, align 1
  %t83 = load i64, i64* %t3
  %t84 = call i64 @memcpy(i64 %t78, i64 %t82, i64 %t83)
  %t85 = load i64, i64* %t3
  call void @__hmje_range_u64_i64(i64 %t85)
  ret i64 %t85
hmir_normalized_13:
  %t86 = load i64, i64* %t8
  %t87 = call i64 @__hmje_checked_sub_u64(i64 %t86, i64 1)
  store i64 %t87, i64* %t8
  br label %hmir_normalized_14
hmir_normalized_14:
  br label %hmir_normalized_15
hmir_normalized_15:
  %t88 = load i64, i64* %t5
  %t89 = call i64 @__hmje_checked_add_u64(i64 %t88, i64 1)
  store i64 %t89, i64* %t5
  br label %hmir_normalized_0
hmir_normalized_16:
  ret i64 -1
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_L_o_a_d_e_d__a_d_d_r_e_s_s(i64 %uc0c1_ud0dc) noredzone {
entry:
  %t0 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = add i64 %t1, 4
  %t3 = inttoptr i64 %t2 to i32*
  %t4 = load i32, i32* %t3, align 1
  %t5 = icmp ne i32 %t4, 0
  ret i1 %t5
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_W_r_i_t_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %ud30c_uc77c, i64 %uc784_uc2dc) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t7
  store i64 %ud30c_uc77c, i64* %t6
  store i64 %uc784_uc2dc, i64* %t5
  %t8 = load i64, i64* %t7
  %t9 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t8)
  store i64 %t9, i64* %t4
  %t10 = load i64, i64* %t5
  %t11 = load i64, i64* %t4
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_H_e_a_d_e_r__a_d_d_r_e_s_s_u_6_4(i64 %t10, i64 %t11)
  %t12 = load i64, i64* %t5
  %t13 = load i64, i64* %t6
  %t14 = call i64 @fwrite(i64 %t12, i64 12, i64 1, i64 %t13)
  %t15 = icmp ne i64 %t14, 1
  br i1 %t15, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i1 0
hmir_normalized_1:
  store i64 0, i64* %t3
  br label %hmir_normalized_2
hmir_normalized_2:
  %t16 = load i64, i64* %t3
  %t17 = load i64, i64* %t4
  %t18 = icmp ult i64 %t16, %t17
  br i1 %t18, label %hmir_normalized_3, label %hmir_normalized_10
hmir_normalized_3:
  %t19 = load i64, i64* %t7
  %t20 = load i64, i64* %t3
  %t21 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %t19, i64 %t20)
  store i64 %t21, i64* %t2
  %t22 = load i64, i64* %t2
  %t23 = add i64 %t22, 24
  %t24 = inttoptr i64 %t23 to i32*
  %t25 = load i32, i32* %t24, align 1
  %t26 = zext i32 %t25 to i64
  store i64 %t26, i64* %t1
  %t27 = load i64, i64* %t2
  %t28 = add i64 %t27, 28
  %t29 = inttoptr i64 %t28 to i32*
  %t30 = load i32, i32* %t29, align 1
  %t31 = zext i32 %t30 to i64
  store i64 %t31, i64* %t0
  %t32 = load i64, i64* %t2
  %t33 = add i64 %t32, 24
  %t34 = load i64, i64* %t6
  %t35 = call i64 @fwrite(i64 %t33, i64 32, i64 1, i64 %t34)
  %t36 = icmp ne i64 %t35, 1
  br i1 %t36, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i1 0
hmir_normalized_5:
  %t37 = load i64, i64* %t2
  %t38 = add i64 %t37, 8
  %t39 = inttoptr i64 %t38 to i64*
  %t40 = load i64, i64* %t39, align 1
  %t41 = load i64, i64* %t1
  %t42 = load i64, i64* %t6
  %t43 = call i64 @fwrite(i64 %t40, i64 1, i64 %t41, i64 %t42)
  %t44 = load i64, i64* %t1
  %t45 = icmp ne i64 %t43, %t44
  br i1 %t45, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i1 0
hmir_normalized_7:
  %t46 = load i64, i64* %t2
  %t47 = add i64 %t46, 16
  %t48 = inttoptr i64 %t47 to i64*
  %t49 = load i64, i64* %t48, align 1
  %t50 = load i64, i64* %t0
  %t51 = load i64, i64* %t6
  %t52 = call i64 @fwrite(i64 %t49, i64 1, i64 %t50, i64 %t51)
  %t53 = load i64, i64* %t0
  %t54 = icmp ne i64 %t52, %t53
  br i1 %t54, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  ret i1 0
hmir_normalized_9:
  %t55 = load i64, i64* %t3
  %t56 = call i64 @__hmje_checked_add_u64(i64 %t55, i64 1)
  store i64 %t56, i64* %t3
  br label %hmir_normalized_2
hmir_normalized_10:
  ret i1 1
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_a_d__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %ud30c_uc77c, i64 %uc784_uc2dc) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i1
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t12
  store i64 %ud30c_uc77c, i64* %t11
  store i64 %uc784_uc2dc, i64* %t10
  %t13 = load i64, i64* %t10
  %t14 = load i64, i64* %t11
  %t15 = call i64 @fread(i64 %t13, i64 12, i64 1, i64 %t14)
  %t16 = icmp ne i64 %t15, 1
  br i1 %t16, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t17 = load i64, i64* %t10
  %t18 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_H_e_a_d_e_r_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t17)
  store i64 %t18, i64* %t9
  %t19 = load i64, i64* %t9
  %t20 = icmp slt i64 %t19, 0
  br i1 %t20, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 0
hmir_normalized_3:
  store i64 0, i64* %t8
  br label %hmir_normalized_4
hmir_normalized_4:
  %t21 = load i64, i64* %t8
  %t22 = load i64, i64* %t9
  call void @__hmje_range_i64_u64(i64 %t22)
  %t23 = icmp ult i64 %t21, %t22
  br i1 %t23, label %hmir_normalized_5, label %hmir_normalized_24
hmir_normalized_5:
  %t24 = load i64, i64* %t12
  %t25 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t24)
  %t26 = icmp uge i64 %t25, 256
  br i1 %t26, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t27 = load i64, i64* %t8
  ret i64 %t27
hmir_normalized_7:
  %t28 = load i64, i64* %t10
  %t29 = load i64, i64* %t11
  %t30 = call i64 @fread(i64 %t28, i64 32, i64 1, i64 %t29)
  %t31 = icmp ne i64 %t30, 1
  br i1 %t31, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t32 = load i64, i64* %t8
  ret i64 %t32
hmir_normalized_9:
  %t33 = load i64, i64* %t10
  %t34 = call i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_I_n_f_o_V_a_l_i_d__a_d_d_r_e_s_s(i64 %t33)
  %t35 = icmp eq i1 %t34, 0
  br i1 %t35, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t36 = load i64, i64* %t8
  ret i64 %t36
hmir_normalized_11:
  %t37 = load i64, i64* %t10
  %t38 = inttoptr i64 %t37 to i32*
  %t39 = load i32, i32* %t38, align 1
  %t40 = zext i32 %t39 to i64
  store i64 %t40, i64* %t7
  %t41 = load i64, i64* %t10
  %t42 = add i64 %t41, 4
  %t43 = inttoptr i64 %t42 to i32*
  %t44 = load i32, i32* %t43, align 1
  %t45 = zext i32 %t44 to i64
  store i64 %t45, i64* %t6
  %t46 = load i64, i64* %t7
  %t47 = call i64 @__hmje_checked_add_u64(i64 %t46, i64 1)
  %t48 = call i64 @malloc(i64 %t47)
  store i64 %t48, i64* %t5
  %t49 = load i64, i64* %t6
  %t50 = call i64 @__hmje_checked_add_u64(i64 %t49, i64 1)
  %t51 = call i64 @malloc(i64 %t50)
  store i64 %t51, i64* %t4
  %t52 = load i64, i64* %t5
  %t53 = icmp ne i64 %t52, 0
  store i1 %t53, i1* %t3
  br i1 %t53, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t54 = load i64, i64* %t4
  %t55 = icmp ne i64 %t54, 0
  store i1 %t55, i1* %t3
  br label %hmir_normalized_13
hmir_normalized_13:
  %t56 = load i1, i1* %t3
  store i1 %t56, i1* %t2
  %t57 = load i1, i1* %t2
  br i1 %t57, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t58 = load i64, i64* %t5
  %t59 = load i64, i64* %t7
  %t60 = load i64, i64* %t11
  %t61 = call i64 @fread(i64 %t58, i64 1, i64 %t59, i64 %t60)
  %t62 = load i64, i64* %t7
  %t63 = icmp eq i64 %t61, %t62
  store i1 %t63, i1* %t2
  br label %hmir_normalized_15
hmir_normalized_15:
  %t64 = load i1, i1* %t2
  br i1 %t64, label %hmir_normalized_16, label %hmir_normalized_17
hmir_normalized_16:
  %t65 = load i64, i64* %t4
  %t66 = load i64, i64* %t6
  %t67 = load i64, i64* %t11
  %t68 = call i64 @fread(i64 %t65, i64 1, i64 %t66, i64 %t67)
  %t69 = load i64, i64* %t6
  %t70 = icmp eq i64 %t68, %t69
  store i1 %t70, i1* %t2
  br label %hmir_normalized_17
hmir_normalized_17:
  %t71 = load i1, i1* %t2
  %t72 = icmp eq i1 %t71, 0
  br i1 %t72, label %hmir_normalized_18, label %hmir_normalized_19
hmir_normalized_18:
  %t73 = load i64, i64* %t5
  call void @free(i64 %t73)
  %t74 = load i64, i64* %t4
  call void @free(i64 %t74)
  %t75 = load i64, i64* %t8
  ret i64 %t75
hmir_normalized_19:
  %t76 = load i64, i64* %t5
  %t77 = load i64, i64* %t7
  %t78 = add i64 %t76, %t77
  %t79 = inttoptr i64 %t78 to i8*
  store i8 0, i8* %t79, align 1
  %t80 = load i64, i64* %t4
  %t81 = load i64, i64* %t6
  %t82 = add i64 %t80, %t81
  %t83 = inttoptr i64 %t82 to i8*
  store i8 0, i8* %t83, align 1
  %t84 = load i64, i64* %t12
  %t85 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t84)
  store i64 %t85, i64* %t1
  %t86 = load i64, i64* %t12
  %t87 = load i64, i64* %t1
  %t88 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %t86, i64 %t87)
  store i64 %t88, i64* %t0
  %t89 = load i64, i64* %t0
  %t90 = inttoptr i64 %t89 to i64*
  store i64 0, i64* %t90, align 1
  %t91 = load i64, i64* %t0
  %t92 = add i64 %t91, 8
  %t93 = load i64, i64* %t5
  %t94 = inttoptr i64 %t92 to i64*
  store i64 %t93, i64* %t94, align 1
  %t95 = load i64, i64* %t0
  %t96 = add i64 %t95, 16
  %t97 = load i64, i64* %t4
  %t98 = inttoptr i64 %t96 to i64*
  store i64 %t97, i64* %t98, align 1
  %t99 = load i64, i64* %t0
  %t100 = add i64 %t99, 24
  %t101 = load i64, i64* %t10
  %t102 = call i64 @memcpy(i64 %t100, i64 %t101, i64 32)
  %t103 = load i64, i64* %t10
  %t104 = add i64 %t103, 24
  %t105 = inttoptr i64 %t104 to i32*
  %t106 = load i32, i32* %t105, align 1
  %t107 = icmp ne i32 %t106, 0
  br i1 %t107, label %hmir_normalized_20, label %hmir_normalized_21
hmir_normalized_20:
  %t108 = load i64, i64* %t0
  %t109 = add i64 %t108, 48
  %t110 = inttoptr i64 %t109 to i32*
  store i32 1, i32* %t110, align 1
  br label %hmir_normalized_21
hmir_normalized_21:
  %t111 = load i64, i64* %t10
  %t112 = add i64 %t111, 28
  %t113 = inttoptr i64 %t112 to i32*
  %t114 = load i32, i32* %t113, align 1
  %t115 = icmp ne i32 %t114, 0
  br i1 %t115, label %hmir_normalized_22, label %hmir_normalized_23
hmir_normalized_22:
  %t116 = load i64, i64* %t0
  %t117 = add i64 %t116, 52
  %t118 = inttoptr i64 %t117 to i32*
  store i32 1, i32* %t118, align 1
  br label %hmir_normalized_23
hmir_normalized_23:
  %t119 = load i64, i64* %t12
  %t120 = load i64, i64* %t1
  %t121 = call i64 @__hmje_checked_add_u64(i64 %t120, i64 1)
  call void @__hmje_range_u64_u32(i64 %t121)
  %t122 = trunc i64 %t121 to i32
  %t123 = inttoptr i64 %t119 to i32*
  store i32 %t122, i32* %t123, align 1
  %t124 = load i64, i64* %t8
  %t125 = call i64 @__hmje_checked_add_u64(i64 %t124, i64 1)
  store i64 %t125, i64* %t8
  br label %hmir_normalized_4
hmir_normalized_24:
  %t126 = load i64, i64* %t8
  ret i64 %t126
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_C_l_e_a_r__a_d_d_r_e_s_s(i64 %uc0c1_ud0dc) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t2
  store i64 0, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_0:
  %t3 = load i64, i64* %t1
  %t4 = load i64, i64* %t2
  %t5 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_t_a_t_e_C_o_u_n_t__a_d_d_r_e_s_s(i64 %t4)
  %t6 = icmp ult i64 %t3, %t5
  br i1 %t6, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t7 = load i64, i64* %t2
  %t8 = load i64, i64* %t1
  %t9 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_R_e_c_o_r_d_A_t__a_d_d_r_e_s_s_u_6_4(i64 %t7, i64 %t8)
  store i64 %t9, i64* %t0
  %t10 = load i64, i64* %t0
  %t11 = add i64 %t10, 8
  %t12 = inttoptr i64 %t11 to i64*
  %t13 = load i64, i64* %t12, align 1
  call void @free(i64 %t13)
  %t14 = load i64, i64* %t0
  %t15 = add i64 %t14, 16
  %t16 = inttoptr i64 %t15 to i64*
  %t17 = load i64, i64* %t16, align 1
  call void @free(i64 %t17)
  %t18 = load i64, i64* %t1
  %t19 = call i64 @__hmje_checked_add_u64(i64 %t18, i64 1)
  store i64 %t19, i64* %t1
  br label %hmir_normalized_0
hmir_normalized_2:
  %t20 = load i64, i64* %t2
  %t21 = call i64 @memset(i64 %t20, i32 0, i64 14344)
  ret void
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_S_h_o_u_l_d_M_i_g_r_a_t_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uae30_uc874, i64 %uc608_uc804) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %uae30_uc874, i64* %t2
  store i64 %uc608_uc804, i64* %t1
  %t3 = load i64, i64* %t2
  %t4 = icmp eq i64 %t3, 0
  store i1 %t4, i1* %t0
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t5 = load i64, i64* %t1
  %t6 = icmp ne i64 %t5, 0
  store i1 %t6, i1* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t7 = load i1, i1* %t0
  ret i1 %t7
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_P_e_r_s_i_s_t_M_i_g_r_a_t_e_C_o_p_y__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc608_uc804, i64 %uc0c8_ud30c_uc77c, i64 %uc784_uc2dc) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  store i64 %uc608_uc804, i64* %t3
  store i64 %uc0c8_ud30c_uc77c, i64* %t2
  store i64 %uc784_uc2dc, i64* %t1
  %t4 = load i64, i64* %t1
  %t5 = load i64, i64* %t3
  %t6 = call i64 @fread(i64 %t4, i64 1, i64 8192, i64 %t5)
  store i64 %t6, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_0:
  %t7 = load i64, i64* %t0
  %t8 = icmp ne i64 %t7, 0
  br i1 %t8, label %hmir_normalized_1, label %hmir_normalized_4
hmir_normalized_1:
  %t9 = load i64, i64* %t1
  %t10 = load i64, i64* %t0
  %t11 = load i64, i64* %t2
  %t12 = call i64 @fwrite(i64 %t9, i64 1, i64 %t10, i64 %t11)
  %t13 = load i64, i64* %t0
  %t14 = icmp ne i64 %t12, %t13
  br i1 %t14, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i1 0
hmir_normalized_3:
  %t15 = load i64, i64* %t1
  %t16 = load i64, i64* %t3
  %t17 = call i64 @fread(i64 %t15, i64 1, i64 8192, i64 %t16)
  store i64 %t17, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_4:
  %t18 = load i64, i64* %t3
  %t19 = call i32 @ferror(i64 %t18)
  %t20 = icmp eq i32 %t19, 0
  ret i1 %t20
}
define weak void @hmje_fn_T_L_S_ud070_3_2_uc4f0_uae30__a_d_d_r_e_s_s_u_6_4(i64 %ubc84_ud37c, i64 %uac12) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %ubc84_ud37c, i64* %t1
  store i64 %uac12, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = add i64 %t2, 0
  %t4 = load i64, i64* %t0
  %t5 = lshr i64 %t4, 24
  %t6 = and i64 %t5, 255
  call void @__hmje_range_u64_u8(i64 %t6)
  %t7 = trunc i64 %t6 to i8
  %t8 = inttoptr i64 %t3 to i8*
  store i8 %t7, i8* %t8, align 1
  %t9 = load i64, i64* %t1
  %t10 = add i64 %t9, 1
  %t11 = load i64, i64* %t0
  %t12 = lshr i64 %t11, 16
  %t13 = and i64 %t12, 255
  call void @__hmje_range_u64_u8(i64 %t13)
  %t14 = trunc i64 %t13 to i8
  %t15 = inttoptr i64 %t10 to i8*
  store i8 %t14, i8* %t15, align 1
  %t16 = load i64, i64* %t1
  %t17 = add i64 %t16, 2
  %t18 = load i64, i64* %t0
  %t19 = lshr i64 %t18, 8
  %t20 = and i64 %t19, 255
  call void @__hmje_range_u64_u8(i64 %t20)
  %t21 = trunc i64 %t20 to i8
  %t22 = inttoptr i64 %t17 to i8*
  store i8 %t21, i8* %t22, align 1
  %t23 = load i64, i64* %t1
  %t24 = add i64 %t23, 3
  %t25 = load i64, i64* %t0
  %t26 = and i64 %t25, 255
  call void @__hmje_range_u64_u8(i64 %t26)
  %t27 = trunc i64 %t26 to i8
  %t28 = inttoptr i64 %t24 to i8*
  store i8 %t27, i8* %t28, align 1
  ret void
}
define weak i64 @hmje_fn_T_L_S_ud070_3_2_uc77d_uae30__a_d_d_r_e_s_s(i64 %ubc84_ud37c) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %ubc84_ud37c, i64* %t4
  %t5 = load i64, i64* %t4
  %t6 = add i64 %t5, 0
  %t7 = inttoptr i64 %t6 to i8*
  %t8 = load i8, i8* %t7, align 1
  %t9 = zext i8 %t8 to i64
  store i64 %t9, i64* %t3
  %t10 = load i64, i64* %t4
  %t11 = add i64 %t10, 1
  %t12 = inttoptr i64 %t11 to i8*
  %t13 = load i8, i8* %t12, align 1
  %t14 = zext i8 %t13 to i64
  store i64 %t14, i64* %t2
  %t15 = load i64, i64* %t4
  %t16 = add i64 %t15, 2
  %t17 = inttoptr i64 %t16 to i8*
  %t18 = load i8, i8* %t17, align 1
  %t19 = zext i8 %t18 to i64
  store i64 %t19, i64* %t1
  %t20 = load i64, i64* %t4
  %t21 = add i64 %t20, 3
  %t22 = inttoptr i64 %t21 to i8*
  %t23 = load i8, i8* %t22, align 1
  %t24 = zext i8 %t23 to i64
  store i64 %t24, i64* %t0
  %t25 = load i64, i64* %t3
  %t26 = shl i64 %t25, 24
  %t27 = load i64, i64* %t2
  %t28 = shl i64 %t27, 16
  %t29 = or i64 %t26, %t28
  %t30 = load i64, i64* %t1
  %t31 = shl i64 %t30, 8
  %t32 = or i64 %t29, %t31
  %t33 = load i64, i64* %t0
  %t34 = or i64 %t32, %t33
  ret i64 %t34
}
define weak i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %uac12, i64 %ube44_ud2b8) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %uac12, i64* %t1
  store i64 %ube44_ud2b8, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = and i64 %t2, 4294967295
  %t4 = load i64, i64* %t0
  %t5 = lshr i64 %t3, %t4
  %t6 = load i64, i64* %t1
  %t7 = load i64, i64* %t0
  %t8 = call i64 @__hmje_checked_sub_u64(i64 32, i64 %t7)
  %t9 = shl i64 %t6, %t8
  %t10 = and i64 %t9, 4294967295
  %t11 = or i64 %t5, %t10
  ret i64 %t11
}
define weak void @hmje_fn_S_H_A_2_5_6_uc555_ucd95__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %ube14_ub85d) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i64
  %t15 = alloca i64
  %t16 = alloca i64
  %t17 = alloca i64
  %t18 = alloca i64
  %t19 = alloca i64
  %t20 = alloca i64
  %t21 = alloca i64
  %t22 = alloca i64
  %t23 = alloca i64
  %t24 = alloca i64
  %t25 = alloca i64
  %t26 = alloca i64
  %t27 = alloca i64
  %t28 = alloca i64
  %t29 = alloca i64
  %t30 = alloca i64
  %t31 = alloca i64
  %t32 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t32
  store i64 %ube14_ub85d, i64* %t31
  %t33 = load i64, i64* %t32
  %t34 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc77c_uc815
  %t35 = add i64 %t33, %t34
  store i64 %t35, i64* %t30
  store i64 0, i64* %t29
  br label %hmir_normalized_0
hmir_normalized_0:
  %t36 = load i64, i64* %t29
  %t37 = icmp ult i64 %t36, 16
  br i1 %t37, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t38 = load i64, i64* %t30
  %t39 = load i64, i64* %t29
  %t40 = call i64 @__hmje_checked_mul_u64(i64 %t39, i64 8)
  %t41 = add i64 %t38, %t40
  %t42 = load i64, i64* %t31
  %t43 = load i64, i64* %t29
  %t44 = call i64 @__hmje_checked_mul_u64(i64 %t43, i64 4)
  %t45 = add i64 %t42, %t44
  %t46 = call i64 @hmje_fn_T_L_S_ud070_3_2_uc77d_uae30__a_d_d_r_e_s_s(i64 %t45)
  %t47 = inttoptr i64 %t41 to i64*
  store i64 %t46, i64* %t47, align 1
  %t48 = load i64, i64* %t29
  %t49 = call i64 @__hmje_checked_add_u64(i64 %t48, i64 1)
  store i64 %t49, i64* %t29
  br label %hmir_normalized_0
hmir_normalized_2:
  br label %hmir_normalized_3
hmir_normalized_3:
  %t50 = load i64, i64* %t29
  %t51 = icmp ult i64 %t50, 64
  br i1 %t51, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t52 = load i64, i64* %t30
  %t53 = load i64, i64* %t29
  %t54 = call i64 @__hmje_checked_sub_u64(i64 %t53, i64 15)
  %t55 = call i64 @__hmje_checked_mul_u64(i64 %t54, i64 8)
  %t56 = add i64 %t52, %t55
  %t57 = inttoptr i64 %t56 to i64*
  %t58 = load i64, i64* %t57, align 1
  store i64 %t58, i64* %t28
  %t59 = load i64, i64* %t30
  %t60 = load i64, i64* %t29
  %t61 = call i64 @__hmje_checked_sub_u64(i64 %t60, i64 2)
  %t62 = call i64 @__hmje_checked_mul_u64(i64 %t61, i64 8)
  %t63 = add i64 %t59, %t62
  %t64 = inttoptr i64 %t63 to i64*
  %t65 = load i64, i64* %t64, align 1
  store i64 %t65, i64* %t27
  %t66 = load i64, i64* %t28
  %t67 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t66, i64 7)
  %t68 = load i64, i64* %t28
  %t69 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t68, i64 18)
  %t70 = xor i64 %t67, %t69
  %t71 = load i64, i64* %t28
  %t72 = lshr i64 %t71, 3
  %t73 = xor i64 %t70, %t72
  store i64 %t73, i64* %t26
  %t74 = load i64, i64* %t27
  %t75 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t74, i64 17)
  %t76 = load i64, i64* %t27
  %t77 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t76, i64 19)
  %t78 = xor i64 %t75, %t77
  %t79 = load i64, i64* %t27
  %t80 = lshr i64 %t79, 10
  %t81 = xor i64 %t78, %t80
  store i64 %t81, i64* %t25
  %t82 = load i64, i64* %t30
  %t83 = load i64, i64* %t29
  %t84 = call i64 @__hmje_checked_sub_u64(i64 %t83, i64 16)
  %t85 = call i64 @__hmje_checked_mul_u64(i64 %t84, i64 8)
  %t86 = add i64 %t82, %t85
  %t87 = inttoptr i64 %t86 to i64*
  %t88 = load i64, i64* %t87, align 1
  store i64 %t88, i64* %t24
  %t89 = load i64, i64* %t30
  %t90 = load i64, i64* %t29
  %t91 = call i64 @__hmje_checked_sub_u64(i64 %t90, i64 7)
  %t92 = call i64 @__hmje_checked_mul_u64(i64 %t91, i64 8)
  %t93 = add i64 %t89, %t92
  %t94 = inttoptr i64 %t93 to i64*
  %t95 = load i64, i64* %t94, align 1
  store i64 %t95, i64* %t23
  %t96 = load i64, i64* %t30
  %t97 = load i64, i64* %t29
  %t98 = call i64 @__hmje_checked_mul_u64(i64 %t97, i64 8)
  %t99 = add i64 %t96, %t98
  %t100 = load i64, i64* %t24
  %t101 = load i64, i64* %t26
  %t102 = call i64 @__hmje_checked_add_u64(i64 %t100, i64 %t101)
  %t103 = load i64, i64* %t23
  %t104 = call i64 @__hmje_checked_add_u64(i64 %t102, i64 %t103)
  %t105 = load i64, i64* %t25
  %t106 = call i64 @__hmje_checked_add_u64(i64 %t104, i64 %t105)
  %t107 = and i64 %t106, 4294967295
  %t108 = inttoptr i64 %t99 to i64*
  store i64 %t107, i64* %t108, align 1
  %t109 = load i64, i64* %t29
  %t110 = call i64 @__hmje_checked_add_u64(i64 %t109, i64 1)
  store i64 %t110, i64* %t29
  br label %hmir_normalized_3
hmir_normalized_5:
  %t111 = load i64, i64* %t32
  %t112 = add i64 %t111, 0
  %t113 = inttoptr i64 %t112 to i64*
  %t114 = load i64, i64* %t113, align 1
  store i64 %t114, i64* %t22
  %t115 = load i64, i64* %t32
  %t116 = add i64 %t115, 8
  %t117 = inttoptr i64 %t116 to i64*
  %t118 = load i64, i64* %t117, align 1
  store i64 %t118, i64* %t21
  %t119 = load i64, i64* %t32
  %t120 = add i64 %t119, 16
  %t121 = inttoptr i64 %t120 to i64*
  %t122 = load i64, i64* %t121, align 1
  store i64 %t122, i64* %t20
  %t123 = load i64, i64* %t32
  %t124 = add i64 %t123, 24
  %t125 = inttoptr i64 %t124 to i64*
  %t126 = load i64, i64* %t125, align 1
  store i64 %t126, i64* %t19
  %t127 = load i64, i64* %t32
  %t128 = add i64 %t127, 32
  %t129 = inttoptr i64 %t128 to i64*
  %t130 = load i64, i64* %t129, align 1
  store i64 %t130, i64* %t18
  %t131 = load i64, i64* %t32
  %t132 = add i64 %t131, 40
  %t133 = inttoptr i64 %t132 to i64*
  %t134 = load i64, i64* %t133, align 1
  store i64 %t134, i64* %t17
  %t135 = load i64, i64* %t32
  %t136 = add i64 %t135, 48
  %t137 = inttoptr i64 %t136 to i64*
  %t138 = load i64, i64* %t137, align 1
  store i64 %t138, i64* %t16
  %t139 = load i64, i64* %t32
  %t140 = add i64 %t139, 56
  %t141 = inttoptr i64 %t140 to i64*
  %t142 = load i64, i64* %t141, align 1
  store i64 %t142, i64* %t15
  store i64 0, i64* %t29
  br label %hmir_normalized_6
hmir_normalized_6:
  %t143 = load i64, i64* %t29
  %t144 = icmp ult i64 %t143, 64
  br i1 %t144, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t145 = load i64, i64* %t18
  %t146 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t145, i64 6)
  %t147 = load i64, i64* %t18
  %t148 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t147, i64 11)
  %t149 = xor i64 %t146, %t148
  %t150 = load i64, i64* %t18
  %t151 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t150, i64 25)
  %t152 = xor i64 %t149, %t151
  store i64 %t152, i64* %t14
  %t153 = load i64, i64* %t18
  %t154 = load i64, i64* %t17
  %t155 = and i64 %t153, %t154
  %t156 = load i64, i64* %t18
  %t157 = xor i64 %t156, 4294967295
  %t158 = load i64, i64* %t16
  %t159 = and i64 %t157, %t158
  %t160 = xor i64 %t155, %t159
  store i64 %t160, i64* %t13
  %t161 = load i64, i64* %t30
  %t162 = load i64, i64* %t29
  %t163 = call i64 @__hmje_checked_mul_u64(i64 %t162, i64 8)
  %t164 = add i64 %t161, %t163
  %t165 = inttoptr i64 %t164 to i64*
  %t166 = load i64, i64* %t165, align 1
  store i64 %t166, i64* %t12
  %t167 = load i64, i64* %t15
  %t168 = load i64, i64* %t14
  %t169 = call i64 @__hmje_checked_add_u64(i64 %t167, i64 %t168)
  %t170 = load i64, i64* %t13
  %t171 = call i64 @__hmje_checked_add_u64(i64 %t169, i64 %t170)
  %t172 = load i64, i64* %t29
  %t173 = icmp ult i64 %t172, 64
  call void @__hmje_numeric_guard(i1 %t173)
  %t174 = getelementptr inbounds [64 x i64], [64 x i64]* @hmje_global_h_m_j_e___s_h_a_2_5_6___k, i64 0, i64 %t172
  %t175 = load i64, i64* %t174
  %t176 = call i64 @__hmje_checked_add_u64(i64 %t171, i64 %t175)
  %t177 = load i64, i64* %t12
  %t178 = call i64 @__hmje_checked_add_u64(i64 %t176, i64 %t177)
  %t179 = and i64 %t178, 4294967295
  store i64 %t179, i64* %t11
  %t180 = load i64, i64* %t22
  %t181 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t180, i64 2)
  %t182 = load i64, i64* %t22
  %t183 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t182, i64 13)
  %t184 = xor i64 %t181, %t183
  %t185 = load i64, i64* %t22
  %t186 = call i64 @hmje_fn_S_H_A_2_5_6_uc624_ub978_ucabd_ud68c_uc804__u_6_4_u_6_4(i64 %t185, i64 22)
  %t187 = xor i64 %t184, %t186
  store i64 %t187, i64* %t10
  %t188 = load i64, i64* %t22
  %t189 = load i64, i64* %t21
  %t190 = and i64 %t188, %t189
  %t191 = load i64, i64* %t22
  %t192 = load i64, i64* %t20
  %t193 = and i64 %t191, %t192
  %t194 = xor i64 %t190, %t193
  %t195 = load i64, i64* %t21
  %t196 = load i64, i64* %t20
  %t197 = and i64 %t195, %t196
  %t198 = xor i64 %t194, %t197
  store i64 %t198, i64* %t9
  %t199 = load i64, i64* %t10
  %t200 = load i64, i64* %t9
  %t201 = call i64 @__hmje_checked_add_u64(i64 %t199, i64 %t200)
  %t202 = and i64 %t201, 4294967295
  store i64 %t202, i64* %t8
  %t203 = load i64, i64* %t16
  store i64 %t203, i64* %t15
  %t204 = load i64, i64* %t17
  store i64 %t204, i64* %t16
  %t205 = load i64, i64* %t18
  store i64 %t205, i64* %t17
  %t206 = load i64, i64* %t19
  %t207 = load i64, i64* %t11
  %t208 = call i64 @__hmje_checked_add_u64(i64 %t206, i64 %t207)
  %t209 = and i64 %t208, 4294967295
  store i64 %t209, i64* %t18
  %t210 = load i64, i64* %t20
  store i64 %t210, i64* %t19
  %t211 = load i64, i64* %t21
  store i64 %t211, i64* %t20
  %t212 = load i64, i64* %t22
  store i64 %t212, i64* %t21
  %t213 = load i64, i64* %t11
  %t214 = load i64, i64* %t8
  %t215 = call i64 @__hmje_checked_add_u64(i64 %t213, i64 %t214)
  %t216 = and i64 %t215, 4294967295
  store i64 %t216, i64* %t22
  %t217 = load i64, i64* %t29
  %t218 = call i64 @__hmje_checked_add_u64(i64 %t217, i64 1)
  store i64 %t218, i64* %t29
  br label %hmir_normalized_6
hmir_normalized_8:
  %t219 = load i64, i64* %t32
  %t220 = add i64 %t219, 0
  %t221 = inttoptr i64 %t220 to i64*
  %t222 = load i64, i64* %t221, align 1
  store i64 %t222, i64* %t7
  %t223 = load i64, i64* %t32
  %t224 = add i64 %t223, 8
  %t225 = inttoptr i64 %t224 to i64*
  %t226 = load i64, i64* %t225, align 1
  store i64 %t226, i64* %t6
  %t227 = load i64, i64* %t32
  %t228 = add i64 %t227, 16
  %t229 = inttoptr i64 %t228 to i64*
  %t230 = load i64, i64* %t229, align 1
  store i64 %t230, i64* %t5
  %t231 = load i64, i64* %t32
  %t232 = add i64 %t231, 24
  %t233 = inttoptr i64 %t232 to i64*
  %t234 = load i64, i64* %t233, align 1
  store i64 %t234, i64* %t4
  %t235 = load i64, i64* %t32
  %t236 = add i64 %t235, 32
  %t237 = inttoptr i64 %t236 to i64*
  %t238 = load i64, i64* %t237, align 1
  store i64 %t238, i64* %t3
  %t239 = load i64, i64* %t32
  %t240 = add i64 %t239, 40
  %t241 = inttoptr i64 %t240 to i64*
  %t242 = load i64, i64* %t241, align 1
  store i64 %t242, i64* %t2
  %t243 = load i64, i64* %t32
  %t244 = add i64 %t243, 48
  %t245 = inttoptr i64 %t244 to i64*
  %t246 = load i64, i64* %t245, align 1
  store i64 %t246, i64* %t1
  %t247 = load i64, i64* %t32
  %t248 = add i64 %t247, 56
  %t249 = inttoptr i64 %t248 to i64*
  %t250 = load i64, i64* %t249, align 1
  store i64 %t250, i64* %t0
  %t251 = load i64, i64* %t32
  %t252 = add i64 %t251, 0
  %t253 = load i64, i64* %t7
  %t254 = load i64, i64* %t22
  %t255 = call i64 @__hmje_checked_add_u64(i64 %t253, i64 %t254)
  %t256 = and i64 %t255, 4294967295
  %t257 = inttoptr i64 %t252 to i64*
  store i64 %t256, i64* %t257, align 1
  %t258 = load i64, i64* %t32
  %t259 = add i64 %t258, 8
  %t260 = load i64, i64* %t6
  %t261 = load i64, i64* %t21
  %t262 = call i64 @__hmje_checked_add_u64(i64 %t260, i64 %t261)
  %t263 = and i64 %t262, 4294967295
  %t264 = inttoptr i64 %t259 to i64*
  store i64 %t263, i64* %t264, align 1
  %t265 = load i64, i64* %t32
  %t266 = add i64 %t265, 16
  %t267 = load i64, i64* %t5
  %t268 = load i64, i64* %t20
  %t269 = call i64 @__hmje_checked_add_u64(i64 %t267, i64 %t268)
  %t270 = and i64 %t269, 4294967295
  %t271 = inttoptr i64 %t266 to i64*
  store i64 %t270, i64* %t271, align 1
  %t272 = load i64, i64* %t32
  %t273 = add i64 %t272, 24
  %t274 = load i64, i64* %t4
  %t275 = load i64, i64* %t19
  %t276 = call i64 @__hmje_checked_add_u64(i64 %t274, i64 %t275)
  %t277 = and i64 %t276, 4294967295
  %t278 = inttoptr i64 %t273 to i64*
  store i64 %t277, i64* %t278, align 1
  %t279 = load i64, i64* %t32
  %t280 = add i64 %t279, 32
  %t281 = load i64, i64* %t3
  %t282 = load i64, i64* %t18
  %t283 = call i64 @__hmje_checked_add_u64(i64 %t281, i64 %t282)
  %t284 = and i64 %t283, 4294967295
  %t285 = inttoptr i64 %t280 to i64*
  store i64 %t284, i64* %t285, align 1
  %t286 = load i64, i64* %t32
  %t287 = add i64 %t286, 40
  %t288 = load i64, i64* %t2
  %t289 = load i64, i64* %t17
  %t290 = call i64 @__hmje_checked_add_u64(i64 %t288, i64 %t289)
  %t291 = and i64 %t290, 4294967295
  %t292 = inttoptr i64 %t287 to i64*
  store i64 %t291, i64* %t292, align 1
  %t293 = load i64, i64* %t32
  %t294 = add i64 %t293, 48
  %t295 = load i64, i64* %t1
  %t296 = load i64, i64* %t16
  %t297 = call i64 @__hmje_checked_add_u64(i64 %t295, i64 %t296)
  %t298 = and i64 %t297, 4294967295
  %t299 = inttoptr i64 %t294 to i64*
  store i64 %t298, i64* %t299, align 1
  %t300 = load i64, i64* %t32
  %t301 = add i64 %t300, 56
  %t302 = load i64, i64* %t0
  %t303 = load i64, i64* %t15
  %t304 = call i64 @__hmje_checked_add_u64(i64 %t302, i64 %t303)
  %t305 = and i64 %t304, 4294967295
  %t306 = inttoptr i64 %t301 to i64*
  store i64 %t305, i64* %t306, align 1
  ret void
}
define weak i64 @hmje_fn_S_H_A_2_5_6_ucd08_uae30_ud654__a_d_d_r_e_s_s(i64 %uc0c1_ud0dc) noredzone {
entry:
  %t0 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = icmp eq i64 %t1, 0
  br i1 %t2, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret i64 0
hmir_normalized_1:
  %t3 = load i64, i64* %t0
  %t4 = add i64 %t3, 0
  %t5 = inttoptr i64 %t4 to i64*
  store i64 1779033703, i64* %t5, align 1
  %t6 = load i64, i64* %t0
  %t7 = add i64 %t6, 8
  %t8 = inttoptr i64 %t7 to i64*
  store i64 3144134277, i64* %t8, align 1
  %t9 = load i64, i64* %t0
  %t10 = add i64 %t9, 16
  %t11 = inttoptr i64 %t10 to i64*
  store i64 1013904242, i64* %t11, align 1
  %t12 = load i64, i64* %t0
  %t13 = add i64 %t12, 24
  %t14 = inttoptr i64 %t13 to i64*
  store i64 2773480762, i64* %t14, align 1
  %t15 = load i64, i64* %t0
  %t16 = add i64 %t15, 32
  %t17 = inttoptr i64 %t16 to i64*
  store i64 1359893119, i64* %t17, align 1
  %t18 = load i64, i64* %t0
  %t19 = add i64 %t18, 40
  %t20 = inttoptr i64 %t19 to i64*
  store i64 2600822924, i64* %t20, align 1
  %t21 = load i64, i64* %t0
  %t22 = add i64 %t21, 48
  %t23 = inttoptr i64 %t22 to i64*
  store i64 528734635, i64* %t23, align 1
  %t24 = load i64, i64* %t0
  %t25 = add i64 %t24, 56
  %t26 = inttoptr i64 %t25 to i64*
  store i64 1541459225, i64* %t26, align 1
  %t27 = load i64, i64* %t0
  %t28 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc804_uccb4_uae38_uc774
  %t29 = add i64 %t27, %t28
  %t30 = inttoptr i64 %t29 to i64*
  store i64 0, i64* %t30, align 1
  %t31 = load i64, i64* %t0
  %t32 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c_uae38_uc774
  %t33 = add i64 %t31, %t32
  %t34 = inttoptr i64 %t33 to i64*
  store i64 0, i64* %t34, align 1
  ret i64 1
}
define weak i64 @hmje_fn_S_H_A_2_5_6_uac31_uc2e0__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %uc0c1_ud0dc, i64 %uc790_ub8cc, i64 %uae38_uc774) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i1
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t7
  store i64 %uc790_ub8cc, i64* %t6
  store i64 %uae38_uc774, i64* %t5
  %t8 = load i64, i64* %t7
  %t9 = icmp eq i64 %t8, 0
  store i1 %t9, i1* %t4
  br i1 %t9, label %hmir_normalized_3, label %hmir_normalized_0
hmir_normalized_0:
  %t10 = load i64, i64* %t6
  %t11 = icmp eq i64 %t10, 0
  store i1 %t11, i1* %t3
  br i1 %t11, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t12 = load i64, i64* %t5
  %t13 = icmp ne i64 %t12, 0
  store i1 %t13, i1* %t3
  br label %hmir_normalized_2
hmir_normalized_2:
  %t14 = load i1, i1* %t3
  store i1 %t14, i1* %t4
  br label %hmir_normalized_3
hmir_normalized_3:
  %t15 = load i1, i1* %t4
  br i1 %t15, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i64 0
hmir_normalized_5:
  %t16 = load i64, i64* %t7
  %t17 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc804_uccb4_uae38_uc774
  %t18 = add i64 %t16, %t17
  %t19 = inttoptr i64 %t18 to i64*
  %t20 = load i64, i64* %t19, align 1
  store i64 %t20, i64* %t2
  %t21 = load i64, i64* %t7
  %t22 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc804_uccb4_uae38_uc774
  %t23 = add i64 %t21, %t22
  %t24 = load i64, i64* %t2
  %t25 = load i64, i64* %t5
  %t26 = call i64 @__hmje_checked_add_u64(i64 %t24, i64 %t25)
  %t27 = inttoptr i64 %t23 to i64*
  store i64 %t26, i64* %t27, align 1
  %t28 = load i64, i64* %t7
  %t29 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c_uae38_uc774
  %t30 = add i64 %t28, %t29
  %t31 = inttoptr i64 %t30 to i64*
  %t32 = load i64, i64* %t31, align 1
  store i64 %t32, i64* %t1
  store i64 0, i64* %t0
  br label %hmir_normalized_6
hmir_normalized_6:
  %t33 = load i64, i64* %t0
  %t34 = load i64, i64* %t5
  %t35 = icmp ult i64 %t33, %t34
  br i1 %t35, label %hmir_normalized_7, label %hmir_normalized_10
hmir_normalized_7:
  %t36 = load i64, i64* %t7
  %t37 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t38 = add i64 %t36, %t37
  %t39 = load i64, i64* %t1
  %t40 = add i64 %t38, %t39
  %t41 = load i64, i64* %t6
  %t42 = load i64, i64* %t0
  %t43 = add i64 %t41, %t42
  %t44 = inttoptr i64 %t43 to i8*
  %t45 = load i8, i8* %t44, align 1
  %t46 = inttoptr i64 %t40 to i8*
  store i8 %t45, i8* %t46, align 1
  %t47 = load i64, i64* %t1
  %t48 = call i64 @__hmje_checked_add_u64(i64 %t47, i64 1)
  store i64 %t48, i64* %t1
  %t49 = load i64, i64* %t0
  %t50 = call i64 @__hmje_checked_add_u64(i64 %t49, i64 1)
  store i64 %t50, i64* %t0
  %t51 = load i64, i64* %t1
  %t52 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_ube14_ub85d_ud06c_uae30
  %t53 = icmp eq i64 %t51, %t52
  br i1 %t53, label %hmir_normalized_8, label %hmir_normalized_9
hmir_normalized_8:
  %t54 = load i64, i64* %t7
  %t55 = load i64, i64* %t7
  %t56 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t57 = add i64 %t55, %t56
  call void @hmje_fn_S_H_A_2_5_6_uc555_ucd95__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t54, i64 %t57)
  store i64 0, i64* %t1
  br label %hmir_normalized_9
hmir_normalized_9:
  br label %hmir_normalized_6
hmir_normalized_10:
  %t58 = load i64, i64* %t7
  %t59 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c_uae38_uc774
  %t60 = add i64 %t58, %t59
  %t61 = load i64, i64* %t1
  %t62 = inttoptr i64 %t60 to i64*
  store i64 %t61, i64* %t62, align 1
  ret i64 1
}
define weak i64 @hmje_fn_S_H_A_2_5_6_ub9c8_ubb34_ub9ac__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t5
  store i64 %ucd9c_ub825, i64* %t4
  %t6 = load i64, i64* %t5
  %t7 = icmp eq i64 %t6, 0
  store i1 %t7, i1* %t3
  br i1 %t7, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t8 = load i64, i64* %t4
  %t9 = icmp eq i64 %t8, 0
  store i1 %t9, i1* %t3
  br label %hmir_normalized_1
hmir_normalized_1:
  %t10 = load i1, i1* %t3
  br i1 %t10, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 0
hmir_normalized_3:
  %t11 = load i64, i64* %t5
  %t12 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc804_uccb4_uae38_uc774
  %t13 = add i64 %t11, %t12
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  store i64 %t15, i64* %t2
  %t16 = load i64, i64* %t5
  %t17 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c_uae38_uc774
  %t18 = add i64 %t16, %t17
  %t19 = inttoptr i64 %t18 to i64*
  %t20 = load i64, i64* %t19, align 1
  store i64 %t20, i64* %t1
  %t21 = load i64, i64* %t5
  %t22 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t23 = add i64 %t21, %t22
  %t24 = load i64, i64* %t1
  %t25 = add i64 %t23, %t24
  %t26 = inttoptr i64 %t25 to i8*
  store i8 -128, i8* %t26, align 1
  %t27 = load i64, i64* %t1
  %t28 = call i64 @__hmje_checked_add_u64(i64 %t27, i64 1)
  store i64 %t28, i64* %t1
  %t29 = load i64, i64* %t1
  %t30 = icmp ugt i64 %t29, 56
  br i1 %t30, label %hmir_normalized_4, label %hmir_normalized_8
hmir_normalized_4:
  br label %hmir_normalized_5
hmir_normalized_5:
  %t31 = load i64, i64* %t1
  %t32 = icmp ult i64 %t31, 64
  br i1 %t32, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t33 = load i64, i64* %t5
  %t34 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t35 = add i64 %t33, %t34
  %t36 = load i64, i64* %t1
  %t37 = add i64 %t35, %t36
  %t38 = inttoptr i64 %t37 to i8*
  store i8 0, i8* %t38, align 1
  %t39 = load i64, i64* %t1
  %t40 = call i64 @__hmje_checked_add_u64(i64 %t39, i64 1)
  store i64 %t40, i64* %t1
  br label %hmir_normalized_5
hmir_normalized_7:
  %t41 = load i64, i64* %t5
  %t42 = load i64, i64* %t5
  %t43 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t44 = add i64 %t42, %t43
  call void @hmje_fn_S_H_A_2_5_6_uc555_ucd95__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t41, i64 %t44)
  store i64 0, i64* %t1
  br label %hmir_normalized_8
hmir_normalized_8:
  br label %hmir_normalized_9
hmir_normalized_9:
  %t45 = load i64, i64* %t1
  %t46 = icmp ult i64 %t45, 56
  br i1 %t46, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t47 = load i64, i64* %t5
  %t48 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t49 = add i64 %t47, %t48
  %t50 = load i64, i64* %t1
  %t51 = add i64 %t49, %t50
  %t52 = inttoptr i64 %t51 to i8*
  store i8 0, i8* %t52, align 1
  %t53 = load i64, i64* %t1
  %t54 = call i64 @__hmje_checked_add_u64(i64 %t53, i64 1)
  store i64 %t54, i64* %t1
  br label %hmir_normalized_9
hmir_normalized_11:
  %t55 = load i64, i64* %t5
  %t56 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t57 = add i64 %t55, %t56
  %t58 = add i64 %t57, 56
  %t59 = load i64, i64* %t2
  %t60 = lshr i64 %t59, 29
  %t61 = and i64 %t60, 4294967295
  call void @hmje_fn_T_L_S_ud070_3_2_uc4f0_uae30__a_d_d_r_e_s_s_u_6_4(i64 %t58, i64 %t61)
  %t62 = load i64, i64* %t5
  %t63 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t64 = add i64 %t62, %t63
  %t65 = add i64 %t64, 60
  %t66 = load i64, i64* %t2
  %t67 = shl i64 %t66, 3
  %t68 = and i64 %t67, 4294967295
  call void @hmje_fn_T_L_S_ud070_3_2_uc4f0_uae30__a_d_d_r_e_s_s_u_6_4(i64 %t65, i64 %t68)
  %t69 = load i64, i64* %t5
  %t70 = load i64, i64* %t5
  %t71 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___ubc84_ud37c
  %t72 = add i64 %t70, %t71
  call void @hmje_fn_S_H_A_2_5_6_uc555_ucd95__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t69, i64 %t72)
  store i64 0, i64* %t0
  br label %hmir_normalized_12
hmir_normalized_12:
  %t73 = load i64, i64* %t0
  %t74 = icmp ult i64 %t73, 8
  br i1 %t74, label %hmir_normalized_13, label %hmir_normalized_14
hmir_normalized_13:
  %t75 = load i64, i64* %t4
  %t76 = load i64, i64* %t0
  %t77 = call i64 @__hmje_checked_mul_u64(i64 %t76, i64 4)
  %t78 = add i64 %t75, %t77
  %t79 = load i64, i64* %t5
  %t80 = load i64, i64* %t0
  %t81 = call i64 @__hmje_checked_mul_u64(i64 %t80, i64 8)
  %t82 = add i64 %t79, %t81
  %t83 = inttoptr i64 %t82 to i64*
  %t84 = load i64, i64* %t83, align 1
  call void @hmje_fn_T_L_S_ud070_3_2_uc4f0_uae30__a_d_d_r_e_s_s_u_6_4(i64 %t78, i64 %t84)
  %t85 = load i64, i64* %t0
  %t86 = call i64 @__hmje_checked_add_u64(i64 %t85, i64 1)
  store i64 %t86, i64* %t0
  br label %hmir_normalized_12
hmir_normalized_14:
  %t87 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_ucd9c_ub825_ud06c_uae30
  ret i64 %t87
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_S_H_A_2_5_6_B_l_o_c_k__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %ube14_ub85d) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca [82 x i64]
  %t3 = alloca i64
  %t4 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t4
  store i64 %ube14_ub85d, i64* %t3
  %t5 = insertvalue [82 x i64] undef, i64 0, 0
  %t6 = insertvalue [82 x i64] %t5, i64 0, 1
  %t7 = insertvalue [82 x i64] %t6, i64 0, 2
  %t8 = insertvalue [82 x i64] %t7, i64 0, 3
  %t9 = insertvalue [82 x i64] %t8, i64 0, 4
  %t10 = insertvalue [82 x i64] %t9, i64 0, 5
  %t11 = insertvalue [82 x i64] %t10, i64 0, 6
  %t12 = insertvalue [82 x i64] %t11, i64 0, 7
  %t13 = insertvalue [82 x i64] %t12, i64 0, 8
  %t14 = insertvalue [82 x i64] %t13, i64 0, 9
  %t15 = insertvalue [82 x i64] %t14, i64 0, 10
  %t16 = insertvalue [82 x i64] %t15, i64 0, 11
  %t17 = insertvalue [82 x i64] %t16, i64 0, 12
  %t18 = insertvalue [82 x i64] %t17, i64 0, 13
  %t19 = insertvalue [82 x i64] %t18, i64 0, 14
  %t20 = insertvalue [82 x i64] %t19, i64 0, 15
  %t21 = insertvalue [82 x i64] %t20, i64 0, 16
  %t22 = insertvalue [82 x i64] %t21, i64 0, 17
  %t23 = insertvalue [82 x i64] %t22, i64 0, 18
  %t24 = insertvalue [82 x i64] %t23, i64 0, 19
  %t25 = insertvalue [82 x i64] %t24, i64 0, 20
  %t26 = insertvalue [82 x i64] %t25, i64 0, 21
  %t27 = insertvalue [82 x i64] %t26, i64 0, 22
  %t28 = insertvalue [82 x i64] %t27, i64 0, 23
  %t29 = insertvalue [82 x i64] %t28, i64 0, 24
  %t30 = insertvalue [82 x i64] %t29, i64 0, 25
  %t31 = insertvalue [82 x i64] %t30, i64 0, 26
  %t32 = insertvalue [82 x i64] %t31, i64 0, 27
  %t33 = insertvalue [82 x i64] %t32, i64 0, 28
  %t34 = insertvalue [82 x i64] %t33, i64 0, 29
  %t35 = insertvalue [82 x i64] %t34, i64 0, 30
  %t36 = insertvalue [82 x i64] %t35, i64 0, 31
  %t37 = insertvalue [82 x i64] %t36, i64 0, 32
  %t38 = insertvalue [82 x i64] %t37, i64 0, 33
  %t39 = insertvalue [82 x i64] %t38, i64 0, 34
  %t40 = insertvalue [82 x i64] %t39, i64 0, 35
  %t41 = insertvalue [82 x i64] %t40, i64 0, 36
  %t42 = insertvalue [82 x i64] %t41, i64 0, 37
  %t43 = insertvalue [82 x i64] %t42, i64 0, 38
  %t44 = insertvalue [82 x i64] %t43, i64 0, 39
  %t45 = insertvalue [82 x i64] %t44, i64 0, 40
  %t46 = insertvalue [82 x i64] %t45, i64 0, 41
  %t47 = insertvalue [82 x i64] %t46, i64 0, 42
  %t48 = insertvalue [82 x i64] %t47, i64 0, 43
  %t49 = insertvalue [82 x i64] %t48, i64 0, 44
  %t50 = insertvalue [82 x i64] %t49, i64 0, 45
  %t51 = insertvalue [82 x i64] %t50, i64 0, 46
  %t52 = insertvalue [82 x i64] %t51, i64 0, 47
  %t53 = insertvalue [82 x i64] %t52, i64 0, 48
  %t54 = insertvalue [82 x i64] %t53, i64 0, 49
  %t55 = insertvalue [82 x i64] %t54, i64 0, 50
  %t56 = insertvalue [82 x i64] %t55, i64 0, 51
  %t57 = insertvalue [82 x i64] %t56, i64 0, 52
  %t58 = insertvalue [82 x i64] %t57, i64 0, 53
  %t59 = insertvalue [82 x i64] %t58, i64 0, 54
  %t60 = insertvalue [82 x i64] %t59, i64 0, 55
  %t61 = insertvalue [82 x i64] %t60, i64 0, 56
  %t62 = insertvalue [82 x i64] %t61, i64 0, 57
  %t63 = insertvalue [82 x i64] %t62, i64 0, 58
  %t64 = insertvalue [82 x i64] %t63, i64 0, 59
  %t65 = insertvalue [82 x i64] %t64, i64 0, 60
  %t66 = insertvalue [82 x i64] %t65, i64 0, 61
  %t67 = insertvalue [82 x i64] %t66, i64 0, 62
  %t68 = insertvalue [82 x i64] %t67, i64 0, 63
  %t69 = insertvalue [82 x i64] %t68, i64 0, 64
  %t70 = insertvalue [82 x i64] %t69, i64 0, 65
  %t71 = insertvalue [82 x i64] %t70, i64 0, 66
  %t72 = insertvalue [82 x i64] %t71, i64 0, 67
  %t73 = insertvalue [82 x i64] %t72, i64 0, 68
  %t74 = insertvalue [82 x i64] %t73, i64 0, 69
  %t75 = insertvalue [82 x i64] %t74, i64 0, 70
  %t76 = insertvalue [82 x i64] %t75, i64 0, 71
  %t77 = insertvalue [82 x i64] %t76, i64 0, 72
  %t78 = insertvalue [82 x i64] %t77, i64 0, 73
  %t79 = insertvalue [82 x i64] %t78, i64 0, 74
  %t80 = insertvalue [82 x i64] %t79, i64 0, 75
  %t81 = insertvalue [82 x i64] %t80, i64 0, 76
  %t82 = insertvalue [82 x i64] %t81, i64 0, 77
  %t83 = insertvalue [82 x i64] %t82, i64 0, 78
  %t84 = insertvalue [82 x i64] %t83, i64 0, 79
  %t85 = insertvalue [82 x i64] %t84, i64 0, 80
  %t86 = insertvalue [82 x i64] %t85, i64 0, 81
  store [82 x i64] %t86, [82 x i64]* %t2
  %t87 = ptrtoint [82 x i64]* %t2 to i64
  store i64 %t87, i64* %t1
  store i64 0, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_0:
  %t88 = load i64, i64* %t0
  %t89 = icmp ult i64 %t88, 8
  br i1 %t89, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t90 = load i64, i64* %t1
  %t91 = load i64, i64* %t0
  %t92 = call i64 @__hmje_checked_mul_u64(i64 %t91, i64 8)
  %t93 = add i64 %t90, %t92
  %t94 = load i64, i64* %t4
  %t95 = load i64, i64* %t0
  %t96 = call i64 @__hmje_checked_mul_u64(i64 %t95, i64 4)
  %t97 = add i64 %t94, %t96
  %t98 = inttoptr i64 %t97 to i32*
  %t99 = load i32, i32* %t98, align 1
  %t100 = zext i32 %t99 to i64
  %t101 = inttoptr i64 %t93 to i64*
  store i64 %t100, i64* %t101, align 1
  %t102 = load i64, i64* %t0
  %t103 = call i64 @__hmje_checked_add_u64(i64 %t102, i64 1)
  store i64 %t103, i64* %t0
  br label %hmir_normalized_0
hmir_normalized_2:
  %t104 = load i64, i64* %t1
  %t105 = load i64, i64* %t3
  call void @hmje_fn_S_H_A_2_5_6_uc555_ucd95__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t104, i64 %t105)
  store i64 0, i64* %t0
  br label %hmir_normalized_3
hmir_normalized_3:
  %t106 = load i64, i64* %t0
  %t107 = icmp ult i64 %t106, 8
  br i1 %t107, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t108 = load i64, i64* %t4
  %t109 = load i64, i64* %t0
  %t110 = call i64 @__hmje_checked_mul_u64(i64 %t109, i64 4)
  %t111 = add i64 %t108, %t110
  %t112 = load i64, i64* %t1
  %t113 = load i64, i64* %t0
  %t114 = call i64 @__hmje_checked_mul_u64(i64 %t113, i64 8)
  %t115 = add i64 %t112, %t114
  %t116 = inttoptr i64 %t115 to i64*
  %t117 = load i64, i64* %t116, align 1
  call void @__hmje_range_u64_u32(i64 %t117)
  %t118 = trunc i64 %t117 to i32
  %t119 = inttoptr i64 %t111 to i32*
  store i32 %t118, i32* %t119, align 1
  %t120 = load i64, i64* %t0
  %t121 = call i64 @__hmje_checked_add_u64(i64 %t120, i64 1)
  store i64 %t121, i64* %t0
  br label %hmir_normalized_3
hmir_normalized_5:
  ret void
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_S_H_A_2_5_6_I_n_i_t__a_d_d_r_e_s_s(i64 %uc0c1_ud0dc) noredzone {
entry:
  %t0 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t0
  %t1 = load i64, i64* %t0
  %t2 = call i64 @hmje_fn_S_H_A_2_5_6_ucd08_uae30_ud654__a_d_d_r_e_s_s(i64 %t1)
  ret i64 %t2
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_S_H_A_2_5_6_U_p_d_a_t_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %uc0c1_ud0dc, i64 %uc790_ub8cc, i64 %uae38_uc774) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i1
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t5
  store i64 %uc790_ub8cc, i64* %t4
  store i64 %uae38_uc774, i64* %t3
  %t6 = load i64, i64* %t5
  %t7 = icmp eq i64 %t6, 0
  store i1 %t7, i1* %t2
  br i1 %t7, label %hmir_normalized_3, label %hmir_normalized_0
hmir_normalized_0:
  %t8 = load i64, i64* %t4
  %t9 = icmp eq i64 %t8, 0
  store i1 %t9, i1* %t1
  br i1 %t9, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t10 = load i64, i64* %t3
  %t11 = icmp ne i64 %t10, 0
  store i1 %t11, i1* %t1
  br label %hmir_normalized_2
hmir_normalized_2:
  %t12 = load i1, i1* %t1
  store i1 %t12, i1* %t2
  br label %hmir_normalized_3
hmir_normalized_3:
  %t13 = load i1, i1* %t2
  br i1 %t13, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i64 18
hmir_normalized_5:
  %t14 = load i64, i64* %t5
  %t15 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc804_uccb4_uae38_uc774
  %t16 = add i64 %t14, %t15
  %t17 = inttoptr i64 %t16 to i64*
  %t18 = load i64, i64* %t17, align 1
  store i64 %t18, i64* %t0
  %t19 = load i64, i64* %t3
  %t20 = load i64, i64* %t0
  %t21 = call i64 @__hmje_checked_sub_u64(i64 -1, i64 %t20)
  %t22 = icmp ugt i64 %t19, %t21
  br i1 %t22, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i64 18
hmir_normalized_7:
  %t23 = load i64, i64* %t5
  %t24 = load i64, i64* %t4
  %t25 = load i64, i64* %t3
  %t26 = call i64 @hmje_fn_S_H_A_2_5_6_uac31_uc2e0__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4(i64 %t23, i64 %t24, i64 %t25)
  ret i64 0
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_S_H_A_2_5_6_F_i_n_i_s_h__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uc0c1_ud0dc, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %uc0c1_ud0dc, i64* %t2
  store i64 %ucd9c_ub825, i64* %t1
  %t3 = load i64, i64* %t2
  %t4 = icmp eq i64 %t3, 0
  store i1 %t4, i1* %t0
  br i1 %t4, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t5 = load i64, i64* %t1
  %t6 = icmp eq i64 %t5, 0
  store i1 %t6, i1* %t0
  br label %hmir_normalized_1
hmir_normalized_1:
  %t7 = load i1, i1* %t0
  br i1 %t7, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  ret i64 18
hmir_normalized_3:
  %t8 = load i64, i64* %t2
  %t9 = load i64, i64* @hmje_global_____h_m_j_e___m_o_d_u_l_e___1_2_1_9_7_4_2_7_9_1_7_4_6_6_5_0_3_1_0_4___S_H_A_2_5_6_uc0c1_ud0dc___uc804_uccb4_uae38_uc774
  %t10 = add i64 %t8, %t9
  %t11 = inttoptr i64 %t10 to i64*
  %t12 = load i64, i64* %t11, align 1
  %t13 = icmp ugt i64 %t12, 2305843009213693951
  br i1 %t13, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i64 18
hmir_normalized_5:
  %t14 = load i64, i64* %t2
  %t15 = load i64, i64* %t1
  %t16 = call i64 @hmje_fn_S_H_A_2_5_6_ub9c8_ubb34_ub9ac__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t14, i64 %t15)
  ret i64 0
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_E_q_u_a_l__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %uc0ac_ubcf8, i64 %uc6d0_ubcf8, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ud53c_uce58) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  store i64 %uc0ac_ubcf8, i64* %t5
  store i64 %uc6d0_ubcf8, i64* %t4
  store i64 %ub108_ube44, i64* %t3
  store i64 %ub192_uc774, i64* %t2
  store i64 %ud53c_uce58, i64* %t1
  %t6 = load i64, i64* %t1
  %t7 = load i64, i64* %t3
  %t8 = icmp eq i64 %t6, %t7
  br i1 %t8, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t9 = load i64, i64* %t5
  %t10 = load i64, i64* %t4
  %t11 = load i64, i64* %t3
  %t12 = load i64, i64* %t2
  %t13 = mul i64 %t11, %t12
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 15, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t14 = call i32 @memcmp(i64 %t9, i64 %t10, i64 %t13)
  %t15 = icmp eq i32 %t14, 0
  ret i1 %t15
hmir_normalized_1:
  store i64 0, i64* %t0
  br label %hmir_normalized_2
hmir_normalized_2:
  %t16 = load i64, i64* %t0
  %t17 = load i64, i64* %t2
  %t18 = icmp ult i64 %t16, %t17
  br i1 %t18, label %hmir_normalized_3, label %hmir_normalized_6
hmir_normalized_3:
  %t19 = load i64, i64* %t5
  %t20 = load i64, i64* %t0
  %t21 = load i64, i64* %t3
  %t22 = mul i64 %t20, %t21
  %t23 = add i64 %t19, %t22
  %t24 = load i64, i64* %t4
  %t25 = load i64, i64* %t0
  %t26 = load i64, i64* %t1
  %t27 = mul i64 %t25, %t26
  %t28 = add i64 %t24, %t27
  %t29 = load i64, i64* %t3
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 18, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t30 = call i32 @memcmp(i64 %t23, i64 %t28, i64 %t29)
  %t31 = icmp ne i32 %t30, 0
  br i1 %t31, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i1 0
hmir_normalized_5:
  %t32 = load i64, i64* %t0
  %t33 = add i64 %t32, 1
  store i64 %t33, i64* %t0
  br label %hmir_normalized_2
hmir_normalized_6:
  ret i1 1
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_D_r_o_p__a_d_d_r_e_s_s_u_3_2_a_d_d_r_e_s_s(i64 %uce90_uc2dc, i32 %uc2ac_ub86f, i64 %ud574_uc81c_uc8fc_uc18c) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i32
  %t6 = alloca i64
  store i64 %uce90_uc2dc, i64* %t6
  store i32 %uc2ac_ub86f, i32* %t5
  store i64 %ud574_uc81c_uc8fc_uc18c, i64* %t4
  %t7 = load i64, i64* %t6
  %t8 = load i32, i32* %t5
  %t9 = zext i32 %t8 to i64
  %t10 = mul i64 %t9, 40
  %t11 = add i64 %t7, %t10
  store i64 %t11, i64* %t3
  %t12 = load i64, i64* %t3
  %t13 = add i64 %t12, 32
  %t14 = inttoptr i64 %t13 to i64*
  %t15 = load i64, i64* %t14, align 1
  store i64 %t15, i64* %t2
  %t16 = load i64, i64* %t2
  %t17 = icmp eq i64 %t16, 0
  br i1 %t17, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret void
hmir_normalized_1:
  %t18 = load i64, i64* %t6
  %t19 = add i64 %t18, 40968
  %t20 = load i64, i64* %t6
  %t21 = add i64 %t20, 40968
  %t22 = inttoptr i64 %t21 to i64*
  %t23 = load i64, i64* %t22, align 1
  %t24 = load i64, i64* %t3
  %t25 = add i64 %t24, 8
  %t26 = inttoptr i64 %t25 to i64*
  %t27 = load i64, i64* %t26, align 1
  %t28 = load i64, i64* %t3
  %t29 = add i64 %t28, 16
  %t30 = inttoptr i64 %t29 to i64*
  %t31 = load i64, i64* %t30, align 1
  %t32 = mul i64 %t27, %t31
  %t33 = sub i64 %t23, %t32
  %t34 = inttoptr i64 %t19 to i64*
  store i64 %t33, i64* %t34, align 1
  %t35 = load i64, i64* %t2
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 30, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @free(i64 %t35)
  %t36 = load i64, i64* %t3
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 31, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t37 = call i64 @memset(i64 %t36, i32 0, i64 40)
  store i64 %t37, i64* %t1
  %t38 = load i64, i64* %t4
  %t39 = icmp ne i64 %t38, 0
  br i1 %t39, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t40 = load i64, i64* %t4
  store i64 %t40, i64* %t0
  %t41 = load i64, i64* %t0
  %t42 = load i32, i32* %t5
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 34, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @hmje_cfn_call__void__u32(i64 %t41, i32 %t42)
  br label %hmir_normalized_3
hmir_normalized_3:
  ret void
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_C_l_e_a_r__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uce90_uc2dc, i64 %ud574_uc81c_uc8fc_uc18c) noredzone {
entry:
  %t0 = alloca i32
  %t1 = alloca i64
  %t2 = alloca i64
  store i64 %uce90_uc2dc, i64* %t2
  store i64 %ud574_uc81c_uc8fc_uc18c, i64* %t1
  store i32 0, i32* %t0
  br label %hmir_normalized_0
hmir_normalized_0:
  %t3 = load i32, i32* %t0
  %t4 = icmp ult i32 %t3, 1024
  br i1 %t4, label %hmir_normalized_1, label %hmir_normalized_2
hmir_normalized_1:
  %t5 = load i64, i64* %t2
  %t6 = load i32, i32* %t0
  %t7 = load i64, i64* %t1
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 40, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_D_r_o_p__a_d_d_r_e_s_s_u_3_2_a_d_d_r_e_s_s(i64 %t5, i32 %t6, i64 %t7)
  %t8 = load i32, i32* %t0
  %t9 = add i32 %t8, 1
  store i32 %t9, i32* %t0
  br label %hmir_normalized_0
hmir_normalized_2:
  %t10 = load i64, i64* %t2
  %t11 = add i64 %t10, 40960
  %t12 = inttoptr i64 %t11 to i64*
  store i64 0, i64* %t12, align 1
  ret void
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_T_o_u_c_h__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %uce90_uc2dc, i64 %ud56d_ubaa9) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  store i64 %uce90_uc2dc, i64* %t5
  store i64 %ud56d_ubaa9, i64* %t4
  %t6 = load i64, i64* %t5
  %t7 = add i64 %t6, 40960
  %t8 = inttoptr i64 %t7 to i64*
  %t9 = load i64, i64* %t8, align 1
  store i64 0, i64* %t3
  store i64 %t9, i64* %t2
  store i64 1, i64* %t1
  %t10 = load i64, i64* %t2
  %t11 = load i64, i64* %t1
  %t12 = add i64 %t10, %t11
  store i64 %t12, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_0:
  %t13 = load i64, i64* %t3
  store i64 %t13, i64* %t0
  %t14 = load i64, i64* %t5
  %t15 = add i64 %t14, 40960
  %t16 = load i64, i64* %t0
  %t17 = inttoptr i64 %t15 to i64*
  store i64 %t16, i64* %t17, align 1
  %t18 = load i64, i64* %t4
  %t19 = add i64 %t18, 24
  %t20 = load i64, i64* %t0
  %t21 = inttoptr i64 %t19 to i64*
  store i64 %t20, i64* %t21, align 1
  ret void
}
define weak i32 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_G_e_t__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4_a_d_d_r_e_s_s(i64 %uce90_uc2dc, i64 %uc6d0_ubcf8, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ud53c_uce58, i64 %ud574_uc81c_uc8fc_uc18c) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i1
  %t7 = alloca i1
  %t8 = alloca i1
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i64
  %t15 = alloca i64
  %t16 = alloca i64
  %t17 = alloca i64
  %t18 = alloca i64
  %t19 = alloca i64
  %t20 = alloca i64
  %t21 = alloca i64
  %t22 = alloca i64
  %t23 = alloca i64
  %t24 = alloca i64
  %t25 = alloca i64
  %t26 = alloca i64
  %t27 = alloca i64
  %t28 = alloca i64
  %t29 = alloca i64
  %t30 = alloca i64
  %t31 = alloca i64
  %t32 = alloca i64
  %t33 = alloca i64
  %t34 = alloca i64
  %t35 = alloca i64
  %t36 = alloca i64
  %t37 = alloca i64
  %t38 = alloca i1
  %t39 = alloca i1
  %t40 = alloca i1
  %t41 = alloca i1
  %t42 = alloca i64
  %t43 = alloca i64
  %t44 = alloca i64
  %t45 = alloca i64
  %t46 = alloca i64
  %t47 = alloca i64
  store i64 %uce90_uc2dc, i64* %t47
  store i64 %uc6d0_ubcf8, i64* %t46
  store i64 %ub108_ube44, i64* %t45
  store i64 %ub192_uc774, i64* %t44
  store i64 %ud53c_uce58, i64* %t43
  store i64 %ud574_uc81c_uc8fc_uc18c, i64* %t42
  %t48 = load i64, i64* %t46
  %t49 = icmp eq i64 %t48, 0
  store i1 %t49, i1* %t41
  br i1 %t49, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t50 = load i64, i64* %t45
  %t51 = icmp eq i64 %t50, 0
  store i1 %t51, i1* %t41
  br label %hmir_normalized_1
hmir_normalized_1:
  %t52 = load i1, i1* %t41
  store i1 %t52, i1* %t40
  br i1 %t52, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t53 = load i64, i64* %t44
  %t54 = icmp eq i64 %t53, 0
  store i1 %t54, i1* %t40
  br label %hmir_normalized_3
hmir_normalized_3:
  %t55 = load i1, i1* %t40
  store i1 %t55, i1* %t39
  br i1 %t55, label %hmir_normalized_5, label %hmir_normalized_4
hmir_normalized_4:
  %t56 = load i64, i64* %t43
  %t57 = load i64, i64* %t45
  %t58 = icmp ult i64 %t56, %t57
  store i1 %t58, i1* %t39
  br label %hmir_normalized_5
hmir_normalized_5:
  %t59 = load i1, i1* %t39
  br i1 %t59, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  %t60 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t60, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 53)
  %t61 = trunc i64 %t60 to i32
  ret i32 %t61
hmir_normalized_7:
  %t62 = load i64, i64* %t45
  %t63 = load i64, i64* %t44
  %t64 = call i64 @__hmje_at_checked_div_u64(i64 -1, i64 %t63, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 54)
  %t65 = icmp ugt i64 %t62, %t64
  store i1 %t65, i1* %t38
  br i1 %t65, label %hmir_normalized_9, label %hmir_normalized_8
hmir_normalized_8:
  %t66 = load i64, i64* %t43
  %t67 = load i64, i64* %t44
  %t68 = call i64 @__hmje_at_checked_div_u64(i64 -1, i64 %t67, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 54)
  %t69 = icmp ugt i64 %t66, %t68
  store i1 %t69, i1* %t38
  br label %hmir_normalized_9
hmir_normalized_9:
  %t70 = load i1, i1* %t38
  br i1 %t70, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t71 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t71, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 55)
  %t72 = trunc i64 %t71 to i32
  ret i32 %t72
hmir_normalized_11:
  %t73 = load i64, i64* %t45
  %t74 = load i64, i64* %t44
  %t75 = mul i64 %t73, %t74
  store i64 %t75, i64* %t37
  %t76 = load i64, i64* %t37
  %t77 = icmp ugt i64 %t76, 8388608
  br i1 %t77, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t78 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t78, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 58)
  %t79 = trunc i64 %t78 to i32
  ret i32 %t79
hmir_normalized_13:
  %t80 = load i64, i64* %t45
  %t81 = xor i64 -3750763034362895579, %t80
  store i64 0, i64* %t36
  store i64 %t81, i64* %t35
  store i64 1099511628211, i64* %t34
  %t82 = load i64, i64* %t35
  %t83 = load i64, i64* %t34
  %t84 = mul i64 %t82, %t83
  store i64 %t84, i64* %t36
  br label %hmir_normalized_14
hmir_normalized_14:
  %t85 = load i64, i64* %t36
  store i64 %t85, i64* %t33
  %t86 = load i64, i64* %t33
  %t87 = load i64, i64* %t44
  %t88 = xor i64 %t86, %t87
  store i64 0, i64* %t32
  store i64 %t88, i64* %t31
  store i64 1099511628211, i64* %t30
  %t89 = load i64, i64* %t31
  %t90 = load i64, i64* %t30
  %t91 = mul i64 %t89, %t90
  store i64 %t91, i64* %t32
  br label %hmir_normalized_15
hmir_normalized_15:
  %t92 = load i64, i64* %t32
  store i64 %t92, i64* %t33
  store i64 0, i64* %t29
  br label %hmir_normalized_16
hmir_normalized_16:
  %t93 = load i64, i64* %t29
  %t94 = load i64, i64* %t44
  %t95 = icmp ult i64 %t93, %t94
  br i1 %t95, label %hmir_normalized_17, label %hmir_normalized_26
hmir_normalized_17:
  %t96 = load i64, i64* %t46
  %t97 = load i64, i64* %t29
  %t98 = load i64, i64* %t43
  %t99 = mul i64 %t97, %t98
  %t100 = add i64 %t96, %t99
  store i64 %t100, i64* %t28
  store i64 0, i64* %t27
  br label %hmir_normalized_18
hmir_normalized_18:
  %t101 = load i64, i64* %t45
  %t102 = load i64, i64* %t27
  %t103 = sub i64 %t101, %t102
  %t104 = icmp uge i64 %t103, 8
  br i1 %t104, label %hmir_normalized_19, label %hmir_normalized_21
hmir_normalized_19:
  %t105 = load i64, i64* %t28
  %t106 = load i64, i64* %t27
  %t107 = add i64 %t105, %t106
  %t108 = inttoptr i64 %t107 to i64*
  %t109 = load i64, i64* %t108, align 1
  store i64 %t109, i64* %t26
  %t110 = load i64, i64* %t33
  %t111 = load i64, i64* %t26
  %t112 = xor i64 %t110, %t111
  store i64 0, i64* %t25
  store i64 %t112, i64* %t24
  store i64 1099511628211, i64* %t23
  %t113 = load i64, i64* %t24
  %t114 = load i64, i64* %t23
  %t115 = mul i64 %t113, %t114
  store i64 %t115, i64* %t25
  br label %hmir_normalized_20
hmir_normalized_20:
  %t116 = load i64, i64* %t25
  store i64 %t116, i64* %t33
  %t117 = load i64, i64* %t27
  %t118 = add i64 %t117, 8
  store i64 %t118, i64* %t27
  br label %hmir_normalized_18
hmir_normalized_21:
  br label %hmir_normalized_22
hmir_normalized_22:
  %t119 = load i64, i64* %t27
  %t120 = load i64, i64* %t45
  %t121 = icmp ult i64 %t119, %t120
  br i1 %t121, label %hmir_normalized_23, label %hmir_normalized_25
hmir_normalized_23:
  %t122 = load i64, i64* %t33
  %t123 = load i64, i64* %t28
  %t124 = load i64, i64* %t27
  %t125 = add i64 %t123, %t124
  %t126 = inttoptr i64 %t125 to i8*
  %t127 = load i8, i8* %t126, align 1
  %t128 = zext i8 %t127 to i64
  %t129 = xor i64 %t122, %t128
  store i64 0, i64* %t22
  store i64 %t129, i64* %t21
  store i64 1099511628211, i64* %t20
  %t130 = load i64, i64* %t21
  %t131 = load i64, i64* %t20
  %t132 = mul i64 %t130, %t131
  store i64 %t132, i64* %t22
  br label %hmir_normalized_24
hmir_normalized_24:
  %t133 = load i64, i64* %t22
  store i64 %t133, i64* %t33
  %t134 = load i64, i64* %t27
  %t135 = add i64 %t134, 1
  store i64 %t135, i64* %t27
  br label %hmir_normalized_22
hmir_normalized_25:
  %t136 = load i64, i64* %t29
  %t137 = add i64 %t136, 1
  store i64 %t137, i64* %t29
  br label %hmir_normalized_16
hmir_normalized_26:
  %t138 = load i64, i64* %t33
  %t139 = load i64, i64* %t33
  %t140 = lshr i64 %t139, 33
  %t141 = xor i64 %t138, %t140
  store i64 0, i64* %t19
  store i64 %t141, i64* %t18
  store i64 -49064778989728563, i64* %t17
  %t142 = load i64, i64* %t18
  %t143 = load i64, i64* %t17
  %t144 = mul i64 %t142, %t143
  store i64 %t144, i64* %t19
  br label %hmir_normalized_27
hmir_normalized_27:
  %t145 = load i64, i64* %t19
  store i64 %t145, i64* %t33
  %t146 = load i64, i64* %t33
  %t147 = load i64, i64* %t33
  %t148 = lshr i64 %t147, 33
  %t149 = xor i64 %t146, %t148
  store i64 0, i64* %t16
  store i64 %t149, i64* %t15
  store i64 -4265267296055464877, i64* %t14
  %t150 = load i64, i64* %t15
  %t151 = load i64, i64* %t14
  %t152 = mul i64 %t150, %t151
  store i64 %t152, i64* %t16
  br label %hmir_normalized_28
hmir_normalized_28:
  %t153 = load i64, i64* %t16
  store i64 %t153, i64* %t33
  %t154 = load i64, i64* %t33
  %t155 = load i64, i64* %t33
  %t156 = lshr i64 %t155, 33
  %t157 = xor i64 %t154, %t156
  store i64 %t157, i64* %t33
  %t158 = load i64, i64* %t33
  %t159 = and i64 %t158, 127
  %t160 = mul i64 %t159, 8
  store i64 %t160, i64* %t13
  %t161 = load i64, i64* %t13
  store i64 %t161, i64* %t12
  %t162 = load i64, i64* %t13
  store i64 %t162, i64* %t11
  br label %hmir_normalized_29
hmir_normalized_29:
  %t163 = load i64, i64* %t11
  %t164 = load i64, i64* %t13
  %t165 = add i64 %t164, 8
  %t166 = icmp ult i64 %t163, %t165
  br i1 %t166, label %hmir_normalized_30, label %hmir_normalized_43
hmir_normalized_30:
  %t167 = load i64, i64* %t47
  %t168 = load i64, i64* %t11
  %t169 = mul i64 %t168, 40
  %t170 = add i64 %t167, %t169
  store i64 %t170, i64* %t10
  %t171 = load i64, i64* %t10
  %t172 = add i64 %t171, 32
  %t173 = inttoptr i64 %t172 to i64*
  %t174 = load i64, i64* %t173, align 1
  store i64 %t174, i64* %t9
  %t175 = load i64, i64* %t9
  %t176 = icmp ne i64 %t175, 0
  store i1 %t176, i1* %t8
  br i1 %t176, label %hmir_normalized_31, label %hmir_normalized_32
hmir_normalized_31:
  %t177 = load i64, i64* %t10
  %t178 = inttoptr i64 %t177 to i64*
  %t179 = load i64, i64* %t178, align 1
  %t180 = load i64, i64* %t33
  %t181 = icmp eq i64 %t179, %t180
  store i1 %t181, i1* %t8
  br label %hmir_normalized_32
hmir_normalized_32:
  %t182 = load i1, i1* %t8
  store i1 %t182, i1* %t7
  br i1 %t182, label %hmir_normalized_33, label %hmir_normalized_34
hmir_normalized_33:
  %t183 = load i64, i64* %t10
  %t184 = add i64 %t183, 8
  %t185 = inttoptr i64 %t184 to i64*
  %t186 = load i64, i64* %t185, align 1
  %t187 = load i64, i64* %t45
  %t188 = icmp eq i64 %t186, %t187
  store i1 %t188, i1* %t7
  br label %hmir_normalized_34
hmir_normalized_34:
  %t189 = load i1, i1* %t7
  store i1 %t189, i1* %t6
  br i1 %t189, label %hmir_normalized_35, label %hmir_normalized_36
hmir_normalized_35:
  %t190 = load i64, i64* %t10
  %t191 = add i64 %t190, 16
  %t192 = inttoptr i64 %t191 to i64*
  %t193 = load i64, i64* %t192, align 1
  %t194 = load i64, i64* %t44
  %t195 = icmp eq i64 %t193, %t194
  store i1 %t195, i1* %t6
  br label %hmir_normalized_36
hmir_normalized_36:
  %t196 = load i1, i1* %t6
  br i1 %t196, label %hmir_normalized_37, label %hmir_normalized_40
hmir_normalized_37:
  %t197 = load i64, i64* %t9
  %t198 = load i64, i64* %t46
  %t199 = load i64, i64* %t45
  %t200 = load i64, i64* %t44
  %t201 = load i64, i64* %t43
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 84, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t202 = call i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_E_q_u_a_l__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %t197, i64 %t198, i64 %t199, i64 %t200, i64 %t201)
  br i1 %t202, label %hmir_normalized_38, label %hmir_normalized_39
hmir_normalized_38:
  %t203 = load i64, i64* %t47
  %t204 = load i64, i64* %t10
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 85, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_T_o_u_c_h__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t203, i64 %t204)
  %t205 = load i64, i64* %t11
  call void @__hmje_at_range_u64_i32(i64 %t205, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 86)
  %t206 = trunc i64 %t205 to i32
  ret i32 %t206
hmir_normalized_39:
  br label %hmir_normalized_40
hmir_normalized_40:
  %t207 = load i64, i64* %t10
  %t208 = add i64 %t207, 24
  %t209 = inttoptr i64 %t208 to i64*
  %t210 = load i64, i64* %t209, align 1
  %t211 = load i64, i64* %t47
  %t212 = load i64, i64* %t12
  %t213 = mul i64 %t212, 40
  %t214 = add i64 %t211, %t213
  %t215 = add i64 %t214, 24
  %t216 = inttoptr i64 %t215 to i64*
  %t217 = load i64, i64* %t216, align 1
  %t218 = icmp ult i64 %t210, %t217
  br i1 %t218, label %hmir_normalized_41, label %hmir_normalized_42
hmir_normalized_41:
  %t219 = load i64, i64* %t11
  store i64 %t219, i64* %t12
  br label %hmir_normalized_42
hmir_normalized_42:
  %t220 = load i64, i64* %t11
  %t221 = add i64 %t220, 1
  store i64 %t221, i64* %t11
  br label %hmir_normalized_29
hmir_normalized_43:
  %t222 = load i64, i64* %t37
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 90, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t223 = call i64 @malloc(i64 %t222)
  store i64 %t223, i64* %t5
  %t224 = load i64, i64* %t5
  %t225 = icmp eq i64 %t224, 0
  br i1 %t225, label %hmir_normalized_44, label %hmir_normalized_45
hmir_normalized_44:
  %t226 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t226, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 92)
  %t227 = trunc i64 %t226 to i32
  ret i32 %t227
hmir_normalized_45:
  store i64 0, i64* %t29
  br label %hmir_normalized_46
hmir_normalized_46:
  %t228 = load i64, i64* %t29
  %t229 = load i64, i64* %t44
  %t230 = icmp ult i64 %t228, %t229
  br i1 %t230, label %hmir_normalized_47, label %hmir_normalized_48
hmir_normalized_47:
  %t231 = load i64, i64* %t5
  %t232 = load i64, i64* %t29
  %t233 = load i64, i64* %t45
  %t234 = mul i64 %t232, %t233
  %t235 = add i64 %t231, %t234
  %t236 = load i64, i64* %t46
  %t237 = load i64, i64* %t29
  %t238 = load i64, i64* %t43
  %t239 = mul i64 %t237, %t238
  %t240 = add i64 %t236, %t239
  %t241 = load i64, i64* %t45
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 95, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t242 = call i64 @memcpy(i64 %t235, i64 %t240, i64 %t241)
  store i64 %t242, i64* %t4
  %t243 = load i64, i64* %t29
  %t244 = add i64 %t243, 1
  store i64 %t244, i64* %t29
  br label %hmir_normalized_46
hmir_normalized_48:
  %t245 = load i64, i64* %t47
  %t246 = load i64, i64* %t12
  call void @__hmje_at_range_u64_u32(i64 %t246, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 97)
  %t247 = trunc i64 %t246 to i32
  %t248 = load i64, i64* %t42
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 97, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_D_r_o_p__a_d_d_r_e_s_s_u_3_2_a_d_d_r_e_s_s(i64 %t245, i32 %t247, i64 %t248)
  br label %hmir_normalized_49
hmir_normalized_49:
  %t249 = load i64, i64* %t47
  %t250 = add i64 %t249, 40968
  %t251 = inttoptr i64 %t250 to i64*
  %t252 = load i64, i64* %t251, align 1
  %t253 = load i64, i64* %t37
  %t254 = sub i64 8388608, %t253
  %t255 = icmp ugt i64 %t252, %t254
  br i1 %t255, label %hmir_normalized_50, label %hmir_normalized_62
hmir_normalized_50:
  store i64 1024, i64* %t3
  store i64 0, i64* %t11
  br label %hmir_normalized_51
hmir_normalized_51:
  %t256 = load i64, i64* %t11
  %t257 = icmp ult i64 %t256, 1024
  br i1 %t257, label %hmir_normalized_52, label %hmir_normalized_59
hmir_normalized_52:
  %t258 = load i64, i64* %t47
  %t259 = load i64, i64* %t11
  %t260 = mul i64 %t259, 40
  %t261 = add i64 %t258, %t260
  store i64 %t261, i64* %t2
  %t262 = load i64, i64* %t2
  %t263 = add i64 %t262, 32
  %t264 = inttoptr i64 %t263 to i64*
  %t265 = load i64, i64* %t264, align 1
  %t266 = icmp ne i64 %t265, 0
  br i1 %t266, label %hmir_normalized_53, label %hmir_normalized_58
hmir_normalized_53:
  %t267 = load i64, i64* %t3
  %t268 = icmp eq i64 %t267, 1024
  store i1 %t268, i1* %t1
  br i1 %t268, label %hmir_normalized_55, label %hmir_normalized_54
hmir_normalized_54:
  %t269 = load i64, i64* %t2
  %t270 = add i64 %t269, 24
  %t271 = inttoptr i64 %t270 to i64*
  %t272 = load i64, i64* %t271, align 1
  %t273 = load i64, i64* %t47
  %t274 = load i64, i64* %t3
  %t275 = mul i64 %t274, 40
  %t276 = add i64 %t273, %t275
  %t277 = add i64 %t276, 24
  %t278 = inttoptr i64 %t277 to i64*
  %t279 = load i64, i64* %t278, align 1
  %t280 = icmp ult i64 %t272, %t279
  store i1 %t280, i1* %t1
  br label %hmir_normalized_55
hmir_normalized_55:
  %t281 = load i1, i1* %t1
  br i1 %t281, label %hmir_normalized_56, label %hmir_normalized_57
hmir_normalized_56:
  %t282 = load i64, i64* %t11
  store i64 %t282, i64* %t3
  br label %hmir_normalized_57
hmir_normalized_57:
  br label %hmir_normalized_58
hmir_normalized_58:
  %t283 = load i64, i64* %t11
  %t284 = add i64 %t283, 1
  store i64 %t284, i64* %t11
  br label %hmir_normalized_51
hmir_normalized_59:
  %t285 = load i64, i64* %t3
  %t286 = icmp eq i64 %t285, 1024
  br i1 %t286, label %hmir_normalized_60, label %hmir_normalized_61
hmir_normalized_60:
  br label %hmir_normalized_62
hmir_normalized_61:
  %t287 = load i64, i64* %t47
  %t288 = load i64, i64* %t3
  call void @__hmje_at_range_u64_u32(i64 %t288, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 109)
  %t289 = trunc i64 %t288 to i32
  %t290 = load i64, i64* %t42
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 109, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_D_r_o_p__a_d_d_r_e_s_s_u_3_2_a_d_d_r_e_s_s(i64 %t287, i32 %t289, i64 %t290)
  br label %hmir_normalized_49
hmir_normalized_62:
  %t291 = load i64, i64* %t47
  %t292 = load i64, i64* %t12
  %t293 = mul i64 %t292, 40
  %t294 = add i64 %t291, %t293
  store i64 %t294, i64* %t0
  %t295 = load i64, i64* %t0
  %t296 = load i64, i64* %t33
  %t297 = inttoptr i64 %t295 to i64*
  store i64 %t296, i64* %t297, align 1
  %t298 = load i64, i64* %t0
  %t299 = add i64 %t298, 8
  %t300 = load i64, i64* %t45
  %t301 = inttoptr i64 %t299 to i64*
  store i64 %t300, i64* %t301, align 1
  %t302 = load i64, i64* %t0
  %t303 = add i64 %t302, 16
  %t304 = load i64, i64* %t44
  %t305 = inttoptr i64 %t303 to i64*
  store i64 %t304, i64* %t305, align 1
  %t306 = load i64, i64* %t0
  %t307 = add i64 %t306, 32
  %t308 = load i64, i64* %t5
  %t309 = inttoptr i64 %t307 to i64*
  store i64 %t308, i64* %t309, align 1
  %t310 = load i64, i64* %t47
  %t311 = load i64, i64* %t0
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 115, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_T_o_u_c_h__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t310, i64 %t311)
  %t312 = load i64, i64* %t47
  %t313 = add i64 %t312, 40968
  %t314 = load i64, i64* %t47
  %t315 = add i64 %t314, 40968
  %t316 = inttoptr i64 %t315 to i64*
  %t317 = load i64, i64* %t316, align 1
  %t318 = load i64, i64* %t37
  %t319 = add i64 %t317, %t318
  %t320 = inttoptr i64 %t313 to i64*
  store i64 %t319, i64* %t320, align 1
  %t321 = load i64, i64* %t12
  call void @__hmje_at_range_u64_i32(i64 %t321, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 117)
  %t322 = trunc i64 %t321 to i32
  ret i32 %t322
}
define weak double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n__f_6_4_f_6_4(double %uac00, double %ub098) noredzone {
entry:
  %t0 = alloca double
  %t1 = alloca double
  store double %uac00, double* %t1
  store double %ub098, double* %t0
  %t2 = load double, double* %t1
  %t3 = load double, double* %t0
  %t4 = fcmp olt double %t2, %t3
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t5 = load double, double* %t1
  ret double %t5
hmir_normalized_1:
  %t6 = load double, double* %t0
  ret double %t6
}
define weak double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_a_x__f_6_4_f_6_4(double %uac00, double %ub098) noredzone {
entry:
  %t0 = alloca double
  %t1 = alloca double
  store double %uac00, double* %t1
  store double %ub098, double* %t0
  %t2 = load double, double* %t1
  %t3 = load double, double* %t0
  %t4 = fcmp ogt double %t2, %t3
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t5 = load double, double* %t1
  ret double %t5
hmir_normalized_1:
  %t6 = load double, double* %t0
  ret double %t6
}
define weak double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_l_o_o_r__f_6_4(double %uac12) noredzone {
entry:
  %t0 = alloca double
  %t1 = alloca i1
  %t2 = alloca double
  store double %uac12, double* %t2
  %t3 = load double, double* %t2
  %t4 = fcmp oge double %t3, 4.5035996273704960e+15
  store i1 %t4, i1* %t1
  br i1 %t4, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t5 = load double, double* %t2
  %t6 = fsub double 0.0, 4.5035996273704960e+15
  %t7 = fcmp ole double %t5, %t6
  store i1 %t7, i1* %t1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t8 = load i1, i1* %t1
  br i1 %t8, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t9 = load double, double* %t2
  ret double %t9
hmir_normalized_3:
  %t10 = load double, double* %t2
  call void @__hmje_at_range_f64_i64(double %t10, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 133)
  %t11 = fptosi double %t10 to i64
  call void @__hmje_at_range_i64_f64(i64 %t11, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 133)
  %t12 = sitofp i64 %t11 to double
  store double %t12, double* %t0
  %t13 = load double, double* %t0
  %t14 = load double, double* %t2
  %t15 = fcmp ogt double %t13, %t14
  br i1 %t15, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t16 = load double, double* %t0
  %t17 = fsub double %t16, 1.0000000000000000e+00
  ret double %t17
hmir_normalized_5:
  %t18 = load double, double* %t0
  ret double %t18
}
define weak double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_C_e_i_l__f_6_4(double %uac12) noredzone {
entry:
  %t0 = alloca double
  store double %uac12, double* %t0
  %t1 = load double, double* %t0
  %t2 = fsub double 0.0000000000000000e+00, %t1
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 139, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t3 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_l_o_o_r__f_6_4(double %t2)
  %t4 = fsub double 0.0000000000000000e+00, %t3
  ret double %t4
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %uac00, i64 %ub098) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  store i64 %uac00, i64* %t1
  store i64 %ub098, i64* %t0
  %t2 = load i64, i64* %t1
  %t3 = load i64, i64* %t0
  %t4 = icmp ult i64 %t2, %t3
  br i1 %t4, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t5 = load i64, i64* %t1
  ret i64 %t5
hmir_normalized_1:
  %t6 = load i64, i64* %t0
  ret i64 %t6
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_D_r_a_w__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4_u_6_4_a_d_d_r_e_s_s(i64 %uc694_uccad, i64 %ud074_ub9bd, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i1
  %t6 = alloca double
  %t7 = alloca double
  %t8 = alloca double
  %t9 = alloca double
  %t10 = alloca double
  %t11 = alloca double
  %t12 = alloca double
  %t13 = alloca double
  %t14 = alloca double
  %t15 = alloca i64
  %t16 = alloca i1
  %t17 = alloca i1
  %t18 = alloca i1
  %t19 = alloca i64
  %t20 = alloca i64
  %t21 = alloca i64
  %t22 = alloca i1
  %t23 = alloca i1
  %t24 = alloca i32
  %t25 = alloca i64
  %t26 = alloca i64
  %t27 = alloca i64
  %t28 = alloca i64
  %t29 = alloca i64
  store i64 %uc694_uccad, i64* %t29
  store i64 %ud074_ub9bd, i64* %t28
  store i64 %ub108_ube44, i64* %t27
  store i64 %ub192_uc774, i64* %t26
  store i64 %ucd9c_ub825, i64* %t25
  %t30 = load i64, i64* %t29
  %t31 = inttoptr i64 %t30 to i32*
  %t32 = load i32, i32* %t31, align 1
  store i32 %t32, i32* %t24
  %t33 = load i32, i32* %t24
  %t34 = icmp slt i32 %t33, 0
  store i1 %t34, i1* %t23
  br i1 %t34, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t35 = load i32, i32* %t24
  %t36 = icmp sgt i32 %t35, 5
  store i1 %t36, i1* %t23
  br label %hmir_normalized_1
hmir_normalized_1:
  %t37 = load i1, i1* %t23
  br i1 %t37, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t38 = sub i64 0, 38
  ret i64 %t38
hmir_normalized_3:
  %t39 = load i64, i64* %t28
  %t40 = add i64 %t39, 16
  %t41 = inttoptr i64 %t40 to i64*
  %t42 = load i64, i64* %t41, align 1
  %t43 = icmp eq i64 %t42, 0
  store i1 %t43, i1* %t22
  br i1 %t43, label %hmir_normalized_5, label %hmir_normalized_4
hmir_normalized_4:
  %t44 = load i64, i64* %t28
  %t45 = add i64 %t44, 24
  %t46 = inttoptr i64 %t45 to i64*
  %t47 = load i64, i64* %t46, align 1
  %t48 = icmp eq i64 %t47, 0
  store i1 %t48, i1* %t22
  br label %hmir_normalized_5
hmir_normalized_5:
  %t49 = load i1, i1* %t22
  br i1 %t49, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i64 0
hmir_normalized_7:
  %t50 = load i64, i64* %t29
  %t51 = add i64 %t50, 24
  %t52 = inttoptr i64 %t51 to i64*
  %t53 = load i64, i64* %t52, align 1
  store i64 %t53, i64* %t21
  %t54 = load i64, i64* %t29
  %t55 = add i64 %t54, 32
  %t56 = inttoptr i64 %t55 to i64*
  %t57 = load i64, i64* %t56, align 1
  store i64 %t57, i64* %t20
  %t58 = load i64, i64* %t29
  %t59 = add i64 %t58, 56
  %t60 = inttoptr i64 %t59 to i64*
  %t61 = load i64, i64* %t60, align 1
  store i64 %t61, i64* %t19
  %t62 = load i32, i32* %t24
  %t63 = icmp ne i32 %t62, 3
  store i1 %t63, i1* %t18
  br i1 %t63, label %hmir_normalized_8, label %hmir_normalized_11
hmir_normalized_8:
  %t64 = load i64, i64* %t21
  %t65 = icmp eq i64 %t64, 0
  store i1 %t65, i1* %t17
  br i1 %t65, label %hmir_normalized_10, label %hmir_normalized_9
hmir_normalized_9:
  %t66 = load i64, i64* %t20
  %t67 = icmp eq i64 %t66, 0
  store i1 %t67, i1* %t17
  br label %hmir_normalized_10
hmir_normalized_10:
  %t68 = load i1, i1* %t17
  store i1 %t68, i1* %t18
  br label %hmir_normalized_11
hmir_normalized_11:
  %t69 = load i1, i1* %t18
  br i1 %t69, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  ret i64 0
hmir_normalized_13:
  %t70 = load i32, i32* %t24
  %t71 = icmp eq i32 %t70, 3
  store i1 %t71, i1* %t16
  br i1 %t71, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t72 = load i64, i64* %t19
  %t73 = icmp eq i64 %t72, 0
  store i1 %t73, i1* %t16
  br label %hmir_normalized_15
hmir_normalized_15:
  %t74 = load i1, i1* %t16
  br i1 %t74, label %hmir_normalized_16, label %hmir_normalized_17
hmir_normalized_16:
  ret i64 0
hmir_normalized_17:
  %t75 = load i64, i64* %t25
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 162, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t76 = call i64 @memset(i64 %t75, i32 0, i64 80)
  store i64 %t76, i64* %t15
  %t77 = load i32, i32* %t24
  %t78 = icmp eq i32 %t77, 3
  br i1 %t78, label %hmir_normalized_18, label %hmir_normalized_25
hmir_normalized_18:
  %t79 = load i64, i64* %t19
  %t80 = icmp ugt i64 %t79, 16777216
  br i1 %t80, label %hmir_normalized_19, label %hmir_normalized_20
hmir_normalized_19:
  %t81 = sub i64 0, 38
  ret i64 %t81
hmir_normalized_20:
  %t82 = load i64, i64* %t29
  %t83 = add i64 %t82, 8
  %t84 = inttoptr i64 %t83 to i64*
  %t85 = load i64, i64* %t84, align 1
  call void @__hmje_at_range_i64_f64(i64 %t85, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 166)
  %t86 = sitofp i64 %t85 to double
  store double %t86, double* %t14
  %t87 = load i64, i64* %t29
  %t88 = add i64 %t87, 16
  %t89 = inttoptr i64 %t88 to i64*
  %t90 = load i64, i64* %t89, align 1
  call void @__hmje_at_range_i64_f64(i64 %t90, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 167)
  %t91 = sitofp i64 %t90 to double
  store double %t91, double* %t13
  %t92 = load i64, i64* %t29
  %t93 = add i64 %t92, 24
  %t94 = inttoptr i64 %t93 to i64*
  %t95 = load i64, i64* %t94, align 1
  call void @__hmje_at_range_i64_f64(i64 %t95, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 168)
  %t96 = sitofp i64 %t95 to double
  store double %t96, double* %t12
  %t97 = load i64, i64* %t29
  %t98 = add i64 %t97, 32
  %t99 = inttoptr i64 %t98 to i64*
  %t100 = load i64, i64* %t99, align 1
  call void @__hmje_at_range_i64_f64(i64 %t100, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 169)
  %t101 = sitofp i64 %t100 to double
  store double %t101, double* %t11
  %t102 = load i64, i64* %t19
  call void @__hmje_at_range_u64_f64(i64 %t102, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 170)
  %t103 = uitofp i64 %t102 to double
  %t104 = fmul double %t103, 5.0000000000000000e-01
  store double %t104, double* %t10
  %t105 = load double, double* %t14
  %t106 = load double, double* %t12
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 171, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t107 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n__f_6_4_f_6_4(double %t105, double %t106)
  %t108 = load double, double* %t10
  %t109 = fsub double %t107, %t108
  %t110 = fsub double %t109, 1.0000000000000000e+00
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 171, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t111 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_l_o_o_r__f_6_4(double %t110)
  %t112 = load i64, i64* %t28
  %t113 = inttoptr i64 %t112 to i64*
  %t114 = load i64, i64* %t113, align 1
  call void @__hmje_at_range_u64_f64(i64 %t114, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 171)
  %t115 = uitofp i64 %t114 to double
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 171, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t116 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_a_x__f_6_4_f_6_4(double %t111, double %t115)
  store double %t116, double* %t9
  %t117 = load double, double* %t13
  %t118 = load double, double* %t11
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 172, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t119 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n__f_6_4_f_6_4(double %t117, double %t118)
  %t120 = load double, double* %t10
  %t121 = fsub double %t119, %t120
  %t122 = fsub double %t121, 1.0000000000000000e+00
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 172, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t123 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_l_o_o_r__f_6_4(double %t122)
  %t124 = load i64, i64* %t28
  %t125 = add i64 %t124, 8
  %t126 = inttoptr i64 %t125 to i64*
  %t127 = load i64, i64* %t126, align 1
  call void @__hmje_at_range_u64_f64(i64 %t127, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 172)
  %t128 = uitofp i64 %t127 to double
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 172, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t129 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_a_x__f_6_4_f_6_4(double %t123, double %t128)
  store double %t129, double* %t8
  %t130 = load double, double* %t14
  %t131 = load double, double* %t12
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 173, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t132 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_a_x__f_6_4_f_6_4(double %t130, double %t131)
  %t133 = load double, double* %t10
  %t134 = fadd double %t132, %t133
  %t135 = fadd double %t134, 1.0000000000000000e+00
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 173, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t136 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_C_e_i_l__f_6_4(double %t135)
  %t137 = load i64, i64* %t28
  %t138 = inttoptr i64 %t137 to i64*
  %t139 = load i64, i64* %t138, align 1
  call void @__hmje_at_range_u64_f64(i64 %t139, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 173)
  %t140 = uitofp i64 %t139 to double
  %t141 = load i64, i64* %t28
  %t142 = add i64 %t141, 16
  %t143 = inttoptr i64 %t142 to i64*
  %t144 = load i64, i64* %t143, align 1
  call void @__hmje_at_range_u64_f64(i64 %t144, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 173)
  %t145 = uitofp i64 %t144 to double
  %t146 = fadd double %t140, %t145
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 173, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t147 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n__f_6_4_f_6_4(double %t136, double %t146)
  store double %t147, double* %t7
  %t148 = load double, double* %t13
  %t149 = load double, double* %t11
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 174, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t150 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_a_x__f_6_4_f_6_4(double %t148, double %t149)
  %t151 = load double, double* %t10
  %t152 = fadd double %t150, %t151
  %t153 = fadd double %t152, 1.0000000000000000e+00
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 174, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t154 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_C_e_i_l__f_6_4(double %t153)
  %t155 = load i64, i64* %t28
  %t156 = add i64 %t155, 8
  %t157 = inttoptr i64 %t156 to i64*
  %t158 = load i64, i64* %t157, align 1
  call void @__hmje_at_range_u64_f64(i64 %t158, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 174)
  %t159 = uitofp i64 %t158 to double
  %t160 = load i64, i64* %t28
  %t161 = add i64 %t160, 24
  %t162 = inttoptr i64 %t161 to i64*
  %t163 = load i64, i64* %t162, align 1
  call void @__hmje_at_range_u64_f64(i64 %t163, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 174)
  %t164 = uitofp i64 %t163 to double
  %t165 = fadd double %t159, %t164
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 174, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t166 = call double @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n__f_6_4_f_6_4(double %t154, double %t165)
  store double %t166, double* %t6
  %t167 = load double, double* %t7
  %t168 = load double, double* %t9
  %t169 = fcmp ole double %t167, %t168
  store i1 %t169, i1* %t5
  br i1 %t169, label %hmir_normalized_22, label %hmir_normalized_21
hmir_normalized_21:
  %t170 = load double, double* %t6
  %t171 = load double, double* %t8
  %t172 = fcmp ole double %t170, %t171
  store i1 %t172, i1* %t5
  br label %hmir_normalized_22
hmir_normalized_22:
  %t173 = load i1, i1* %t5
  br i1 %t173, label %hmir_normalized_23, label %hmir_normalized_24
hmir_normalized_23:
  ret i64 0
hmir_normalized_24:
  %t174 = load i64, i64* %t25
  %t175 = load double, double* %t9
  call void @__hmje_at_range_f64_f32(double %t175, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 177)
  %t176 = fptrunc double %t175 to float
  %t177 = inttoptr i64 %t174 to float*
  store float %t176, float* %t177, align 1
  %t178 = load i64, i64* %t25
  %t179 = add i64 %t178, 4
  %t180 = load double, double* %t8
  call void @__hmje_at_range_f64_f32(double %t180, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 178)
  %t181 = fptrunc double %t180 to float
  %t182 = inttoptr i64 %t179 to float*
  store float %t181, float* %t182, align 1
  %t183 = load i64, i64* %t25
  %t184 = add i64 %t183, 8
  %t185 = load double, double* %t7
  %t186 = load double, double* %t9
  %t187 = fsub double %t185, %t186
  call void @__hmje_at_range_f64_f32(double %t187, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 179)
  %t188 = fptrunc double %t187 to float
  %t189 = inttoptr i64 %t184 to float*
  store float %t188, float* %t189, align 1
  %t190 = load i64, i64* %t25
  %t191 = add i64 %t190, 12
  %t192 = load double, double* %t6
  %t193 = load double, double* %t8
  %t194 = fsub double %t192, %t193
  call void @__hmje_at_range_f64_f32(double %t194, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 180)
  %t195 = fptrunc double %t194 to float
  %t196 = inttoptr i64 %t191 to float*
  store float %t195, float* %t196, align 1
  %t197 = load i64, i64* %t25
  %t198 = add i64 %t197, 52
  %t199 = load double, double* %t10
  call void @__hmje_at_range_f64_f32(double %t199, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 181)
  %t200 = fptrunc double %t199 to float
  %t201 = inttoptr i64 %t198 to float*
  store float %t200, float* %t201, align 1
  %t202 = load i64, i64* %t25
  %t203 = add i64 %t202, 64
  %t204 = load double, double* %t14
  call void @__hmje_at_range_f64_f32(double %t204, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 182)
  %t205 = fptrunc double %t204 to float
  %t206 = inttoptr i64 %t203 to float*
  store float %t205, float* %t206, align 1
  %t207 = load i64, i64* %t25
  %t208 = add i64 %t207, 68
  %t209 = load double, double* %t13
  call void @__hmje_at_range_f64_f32(double %t209, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 183)
  %t210 = fptrunc double %t209 to float
  %t211 = inttoptr i64 %t208 to float*
  store float %t210, float* %t211, align 1
  %t212 = load i64, i64* %t25
  %t213 = add i64 %t212, 72
  %t214 = load double, double* %t12
  call void @__hmje_at_range_f64_f32(double %t214, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 184)
  %t215 = fptrunc double %t214 to float
  %t216 = inttoptr i64 %t213 to float*
  store float %t215, float* %t216, align 1
  %t217 = load i64, i64* %t25
  %t218 = add i64 %t217, 76
  %t219 = load double, double* %t11
  call void @__hmje_at_range_f64_f32(double %t219, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 185)
  %t220 = fptrunc double %t219 to float
  %t221 = inttoptr i64 %t218 to float*
  store float %t220, float* %t221, align 1
  br label %hmir_normalized_26
hmir_normalized_25:
  %t222 = load i64, i64* %t25
  %t223 = load i64, i64* %t29
  %t224 = add i64 %t223, 8
  %t225 = inttoptr i64 %t224 to i64*
  %t226 = load i64, i64* %t225, align 1
  call void @__hmje_at_range_i64_f32(i64 %t226, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 187)
  %t227 = sitofp i64 %t226 to float
  %t228 = inttoptr i64 %t222 to float*
  store float %t227, float* %t228, align 1
  %t229 = load i64, i64* %t25
  %t230 = add i64 %t229, 4
  %t231 = load i64, i64* %t29
  %t232 = add i64 %t231, 16
  %t233 = inttoptr i64 %t232 to i64*
  %t234 = load i64, i64* %t233, align 1
  call void @__hmje_at_range_i64_f32(i64 %t234, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 188)
  %t235 = sitofp i64 %t234 to float
  %t236 = inttoptr i64 %t230 to float*
  store float %t235, float* %t236, align 1
  %t237 = load i64, i64* %t25
  %t238 = add i64 %t237, 8
  %t239 = load i64, i64* %t21
  call void @__hmje_at_range_u64_f32(i64 %t239, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 189)
  %t240 = uitofp i64 %t239 to float
  %t241 = inttoptr i64 %t238 to float*
  store float %t240, float* %t241, align 1
  %t242 = load i64, i64* %t25
  %t243 = add i64 %t242, 12
  %t244 = load i64, i64* %t20
  call void @__hmje_at_range_u64_f32(i64 %t244, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 190)
  %t245 = uitofp i64 %t244 to float
  %t246 = inttoptr i64 %t243 to float*
  store float %t245, float* %t246, align 1
  %t247 = load i64, i64* %t25
  %t248 = add i64 %t247, 52
  %t249 = load i64, i64* %t29
  %t250 = add i64 %t249, 40
  %t251 = inttoptr i64 %t250 to i64*
  %t252 = load i64, i64* %t251, align 1
  call void @__hmje_at_range_u64_f32(i64 %t252, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 191)
  %t253 = uitofp i64 %t252 to float
  %t254 = inttoptr i64 %t248 to float*
  store float %t253, float* %t254, align 1
  %t255 = load i64, i64* %t25
  %t256 = add i64 %t255, 64
  %t257 = load i64, i64* %t29
  %t258 = add i64 %t257, 72
  %t259 = inttoptr i64 %t258 to i64*
  %t260 = load i64, i64* %t259, align 1
  call void @__hmje_at_range_i64_f32(i64 %t260, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 192)
  %t261 = sitofp i64 %t260 to float
  %t262 = inttoptr i64 %t256 to float*
  store float %t261, float* %t262, align 1
  %t263 = load i64, i64* %t25
  %t264 = add i64 %t263, 68
  %t265 = load i64, i64* %t29
  %t266 = add i64 %t265, 80
  %t267 = inttoptr i64 %t266 to i64*
  %t268 = load i64, i64* %t267, align 1
  call void @__hmje_at_range_i64_f32(i64 %t268, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 193)
  %t269 = sitofp i64 %t268 to float
  %t270 = inttoptr i64 %t264 to float*
  store float %t269, float* %t270, align 1
  %t271 = load i64, i64* %t25
  %t272 = add i64 %t271, 72
  %t273 = load i64, i64* %t29
  %t274 = add i64 %t273, 88
  %t275 = inttoptr i64 %t274 to i64*
  %t276 = load i64, i64* %t275, align 1
  call void @__hmje_at_range_u64_f32(i64 %t276, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 194)
  %t277 = uitofp i64 %t276 to float
  %t278 = inttoptr i64 %t272 to float*
  store float %t277, float* %t278, align 1
  %t279 = load i64, i64* %t25
  %t280 = add i64 %t279, 76
  %t281 = load i64, i64* %t29
  %t282 = add i64 %t281, 96
  %t283 = inttoptr i64 %t282 to i64*
  %t284 = load i64, i64* %t283, align 1
  call void @__hmje_at_range_u64_f32(i64 %t284, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 195)
  %t285 = uitofp i64 %t284 to float
  %t286 = inttoptr i64 %t280 to float*
  store float %t285, float* %t286, align 1
  br label %hmir_normalized_26
hmir_normalized_26:
  %t287 = load i64, i64* %t29
  %t288 = add i64 %t287, 64
  %t289 = inttoptr i64 %t288 to i64*
  %t290 = load i64, i64* %t289, align 1
  store i64 %t290, i64* %t4
  %t291 = load i64, i64* %t25
  %t292 = add i64 %t291, 16
  %t293 = load i64, i64* %t4
  %t294 = lshr i64 %t293, 16
  %t295 = and i64 %t294, 255
  call void @__hmje_at_range_u64_f32(i64 %t295, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 197)
  %t296 = uitofp i64 %t295 to float
  %t297 = fdiv float %t296, 2.5500000000000000e+02
  %t298 = inttoptr i64 %t292 to float*
  store float %t297, float* %t298, align 1
  %t299 = load i64, i64* %t25
  %t300 = add i64 %t299, 20
  %t301 = load i64, i64* %t4
  %t302 = lshr i64 %t301, 8
  %t303 = and i64 %t302, 255
  call void @__hmje_at_range_u64_f32(i64 %t303, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 198)
  %t304 = uitofp i64 %t303 to float
  %t305 = fdiv float %t304, 2.5500000000000000e+02
  %t306 = inttoptr i64 %t300 to float*
  store float %t305, float* %t306, align 1
  %t307 = load i64, i64* %t25
  %t308 = add i64 %t307, 24
  %t309 = load i64, i64* %t4
  %t310 = and i64 %t309, 255
  call void @__hmje_at_range_u64_f32(i64 %t310, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 199)
  %t311 = uitofp i64 %t310 to float
  %t312 = fdiv float %t311, 2.5500000000000000e+02
  %t313 = inttoptr i64 %t308 to float*
  store float %t312, float* %t313, align 1
  %t314 = load i64, i64* %t25
  %t315 = add i64 %t314, 28
  %t316 = load i64, i64* %t4
  %t317 = lshr i64 %t316, 24
  %t318 = and i64 %t317, 255
  call void @__hmje_at_range_u64_f32(i64 %t318, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 200)
  %t319 = uitofp i64 %t318 to float
  %t320 = fdiv float %t319, 2.5500000000000000e+02
  %t321 = inttoptr i64 %t315 to float*
  store float %t320, float* %t321, align 1
  %t322 = load i64, i64* %t25
  %t323 = add i64 %t322, 32
  %t324 = load i64, i64* %t27
  call void @__hmje_at_range_u64_f32(i64 %t324, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 201)
  %t325 = uitofp i64 %t324 to float
  %t326 = inttoptr i64 %t323 to float*
  store float %t325, float* %t326, align 1
  %t327 = load i64, i64* %t25
  %t328 = add i64 %t327, 36
  %t329 = load i64, i64* %t26
  call void @__hmje_at_range_u64_f32(i64 %t329, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 202)
  %t330 = uitofp i64 %t329 to float
  %t331 = inttoptr i64 %t328 to float*
  store float %t330, float* %t331, align 1
  %t332 = load i64, i64* %t25
  %t333 = add i64 %t332, 48
  %t334 = load i32, i32* %t24
  call void @__hmje_at_range_i32_f32(i32 %t334, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 203)
  %t335 = sitofp i32 %t334 to float
  %t336 = inttoptr i64 %t333 to float*
  store float %t335, float* %t336, align 1
  %t337 = load i64, i64* %t25
  %t338 = add i64 %t337, 56
  %t339 = load i64, i64* %t29
  %t340 = add i64 %t339, 48
  %t341 = inttoptr i64 %t340 to i64*
  %t342 = load i64, i64* %t341, align 1
  call void @__hmje_at_range_u64_f32(i64 %t342, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 204)
  %t343 = uitofp i64 %t342 to float
  %t344 = inttoptr i64 %t338 to float*
  store float %t343, float* %t344, align 1
  %t345 = load i64, i64* %t25
  %t346 = add i64 %t345, 60
  %t347 = load i64, i64* %t19
  call void @__hmje_at_range_u64_f32(i64 %t347, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 205)
  %t348 = uitofp i64 %t347 to float
  %t349 = inttoptr i64 %t346 to float*
  store float %t348, float* %t349, align 1
  %t350 = load i32, i32* %t24
  %t351 = icmp eq i32 %t350, 1
  store i1 %t351, i1* %t3
  br i1 %t351, label %hmir_normalized_28, label %hmir_normalized_27
hmir_normalized_27:
  %t352 = load i32, i32* %t24
  %t353 = icmp eq i32 %t352, 2
  store i1 %t353, i1* %t3
  br label %hmir_normalized_28
hmir_normalized_28:
  %t354 = load i1, i1* %t3
  br i1 %t354, label %hmir_normalized_29, label %hmir_normalized_36
hmir_normalized_29:
  %t355 = load i64, i64* %t29
  %t356 = add i64 %t355, 40
  %t357 = inttoptr i64 %t356 to i64*
  %t358 = load i64, i64* %t357, align 1
  %t359 = load i64, i64* %t21
  %t360 = call i64 @__hmje_at_checked_div_u64(i64 %t359, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 207)
  %t361 = load i64, i64* %t20
  %t362 = call i64 @__hmje_at_checked_div_u64(i64 %t361, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 207)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 207, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t363 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t360, i64 %t362)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 207, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t364 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t358, i64 %t363)
  store i64 %t364, i64* %t2
  %t365 = load i64, i64* %t25
  %t366 = add i64 %t365, 52
  %t367 = load i64, i64* %t2
  call void @__hmje_at_range_u64_f32(i64 %t367, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 208)
  %t368 = uitofp i64 %t367 to float
  %t369 = inttoptr i64 %t366 to float*
  store float %t368, float* %t369, align 1
  %t370 = load i32, i32* %t24
  %t371 = icmp eq i32 %t370, 2
  br i1 %t371, label %hmir_normalized_30, label %hmir_normalized_35
hmir_normalized_30:
  store i64 0, i64* %t1
  store i64 0, i64* %t0
  %t372 = load i64, i64* %t19
  %t373 = load i64, i64* %t21
  %t374 = call i64 @__hmje_at_checked_div_u64(i64 %t373, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 212)
  %t375 = icmp ule i64 %t372, %t374
  br i1 %t375, label %hmir_normalized_31, label %hmir_normalized_32
hmir_normalized_31:
  %t376 = load i64, i64* %t21
  %t377 = load i64, i64* %t19
  %t378 = mul i64 2, %t377
  %t379 = sub i64 %t376, %t378
  store i64 %t379, i64* %t1
  br label %hmir_normalized_32
hmir_normalized_32:
  %t380 = load i64, i64* %t19
  %t381 = load i64, i64* %t20
  %t382 = call i64 @__hmje_at_checked_div_u64(i64 %t381, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 214)
  %t383 = icmp ule i64 %t380, %t382
  br i1 %t383, label %hmir_normalized_33, label %hmir_normalized_34
hmir_normalized_33:
  %t384 = load i64, i64* %t20
  %t385 = load i64, i64* %t19
  %t386 = mul i64 2, %t385
  %t387 = sub i64 %t384, %t386
  store i64 %t387, i64* %t0
  br label %hmir_normalized_34
hmir_normalized_34:
  %t388 = load i64, i64* %t25
  %t389 = add i64 %t388, 56
  %t390 = load i64, i64* %t29
  %t391 = add i64 %t390, 48
  %t392 = inttoptr i64 %t391 to i64*
  %t393 = load i64, i64* %t392, align 1
  %t394 = load i64, i64* %t1
  %t395 = call i64 @__hmje_at_checked_div_u64(i64 %t394, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 216)
  %t396 = load i64, i64* %t0
  %t397 = call i64 @__hmje_at_checked_div_u64(i64 %t396, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 216)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 216, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t398 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t395, i64 %t397)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 216, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t399 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t393, i64 %t398)
  call void @__hmje_at_range_u64_f32(i64 %t399, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 216)
  %t400 = uitofp i64 %t399 to float
  %t401 = inttoptr i64 %t389 to float*
  store float %t400, float* %t401, align 1
  br label %hmir_normalized_35
hmir_normalized_35:
  br label %hmir_normalized_36
hmir_normalized_36:
  ret i64 1
}
define weak i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_r_o_n_t_I_n_d_e_x__a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %uc6d0_ubcf8, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ud53c_uce58) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  store i64 %uc6d0_ubcf8, i64* %t7
  store i64 %ub108_ube44, i64* %t6
  store i64 %ub192_uc774, i64* %t5
  store i64 %ud53c_uce58, i64* %t4
  %t8 = load i64, i64* %t7
  store i64 0, i64* %t3
  store i64 %t8, i64* %t2
  store i64 -7046029254386353131, i64* %t1
  %t9 = load i64, i64* %t2
  %t10 = load i64, i64* %t1
  %t11 = mul i64 %t9, %t10
  store i64 %t11, i64* %t3
  br label %hmir_normalized_0
hmir_normalized_0:
  %t12 = load i64, i64* %t3
  store i64 %t12, i64* %t0
  %t13 = load i64, i64* %t0
  %t14 = load i64, i64* %t6
  %t15 = shl i64 %t14, 1
  %t16 = xor i64 %t13, %t15
  %t17 = load i64, i64* %t5
  %t18 = shl i64 %t17, 17
  %t19 = xor i64 %t16, %t18
  %t20 = load i64, i64* %t4
  %t21 = shl i64 %t20, 33
  %t22 = xor i64 %t19, %t21
  store i64 %t22, i64* %t0
  %t23 = load i64, i64* %t0
  %t24 = load i64, i64* %t0
  %t25 = lshr i64 %t24, 29
  %t26 = xor i64 %t23, %t25
  %t27 = and i64 %t26, 4095
  ret i64 %t27
}
define weak i32 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_r_o_n_t_L_o_o_k_u_p__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %uc55e_ub2e8, i64 %uc77c_ub828_ubc88_ud638_ub4e4, i64 %uce90_uc2dc, i64 %uc6d0_ubcf8, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ud53c_uce58) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i1
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i1
  %t5 = alloca i1
  %t6 = alloca i1
  %t7 = alloca i1
  %t8 = alloca i1
  %t9 = alloca i32
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i64
  %t15 = alloca i64
  %t16 = alloca i64
  %t17 = alloca i64
  store i64 %uc55e_ub2e8, i64* %t17
  store i64 %uc77c_ub828_ubc88_ud638_ub4e4, i64* %t16
  store i64 %uce90_uc2dc, i64* %t15
  store i64 %uc6d0_ubcf8, i64* %t14
  store i64 %ub108_ube44, i64* %t13
  store i64 %ub192_uc774, i64* %t12
  store i64 %ud53c_uce58, i64* %t11
  %t18 = load i64, i64* %t17
  %t19 = load i64, i64* %t14
  %t20 = load i64, i64* %t13
  %t21 = load i64, i64* %t12
  %t22 = load i64, i64* %t11
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 226, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t23 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_r_o_n_t_I_n_d_e_x__a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %t19, i64 %t20, i64 %t21, i64 %t22)
  %t24 = mul i64 %t23, 48
  %t25 = add i64 %t18, %t24
  store i64 %t25, i64* %t10
  %t26 = load i64, i64* %t10
  %t27 = add i64 %t26, 40
  %t28 = inttoptr i64 %t27 to i32*
  %t29 = load i32, i32* %t28, align 1
  store i32 %t29, i32* %t9
  %t30 = load i64, i64* %t10
  %t31 = inttoptr i64 %t30 to i64*
  %t32 = load i64, i64* %t31, align 1
  %t33 = load i64, i64* %t14
  %t34 = icmp ne i64 %t32, %t33
  store i1 %t34, i1* %t8
  br i1 %t34, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t35 = load i64, i64* %t10
  %t36 = add i64 %t35, 8
  %t37 = inttoptr i64 %t36 to i64*
  %t38 = load i64, i64* %t37, align 1
  %t39 = load i64, i64* %t13
  %t40 = icmp ne i64 %t38, %t39
  store i1 %t40, i1* %t8
  br label %hmir_normalized_1
hmir_normalized_1:
  %t41 = load i1, i1* %t8
  store i1 %t41, i1* %t7
  br i1 %t41, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t42 = load i64, i64* %t10
  %t43 = add i64 %t42, 16
  %t44 = inttoptr i64 %t43 to i64*
  %t45 = load i64, i64* %t44, align 1
  %t46 = load i64, i64* %t12
  %t47 = icmp ne i64 %t45, %t46
  store i1 %t47, i1* %t7
  br label %hmir_normalized_3
hmir_normalized_3:
  %t48 = load i1, i1* %t7
  store i1 %t48, i1* %t6
  br i1 %t48, label %hmir_normalized_5, label %hmir_normalized_4
hmir_normalized_4:
  %t49 = load i64, i64* %t10
  %t50 = add i64 %t49, 24
  %t51 = inttoptr i64 %t50 to i64*
  %t52 = load i64, i64* %t51, align 1
  %t53 = load i64, i64* %t11
  %t54 = icmp ne i64 %t52, %t53
  store i1 %t54, i1* %t6
  br label %hmir_normalized_5
hmir_normalized_5:
  %t55 = load i1, i1* %t6
  store i1 %t55, i1* %t5
  br i1 %t55, label %hmir_normalized_7, label %hmir_normalized_6
hmir_normalized_6:
  %t56 = load i32, i32* %t9
  %t57 = icmp slt i32 %t56, 0
  store i1 %t57, i1* %t5
  br label %hmir_normalized_7
hmir_normalized_7:
  %t58 = load i1, i1* %t5
  store i1 %t58, i1* %t4
  br i1 %t58, label %hmir_normalized_9, label %hmir_normalized_8
hmir_normalized_8:
  %t59 = load i32, i32* %t9
  %t60 = icmp sge i32 %t59, 1024
  store i1 %t60, i1* %t4
  br label %hmir_normalized_9
hmir_normalized_9:
  %t61 = load i1, i1* %t4
  br i1 %t61, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  %t62 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t62, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 229)
  %t63 = trunc i64 %t62 to i32
  ret i32 %t63
hmir_normalized_11:
  %t64 = load i64, i64* %t16
  %t65 = load i32, i32* %t9
  call void @__hmje_at_range_i32_u64(i32 %t65, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 230)
  %t66 = sext i32 %t65 to i64
  %t67 = mul i64 %t66, 8
  %t68 = add i64 %t64, %t67
  %t69 = inttoptr i64 %t68 to i64*
  %t70 = load i64, i64* %t69, align 1
  %t71 = load i64, i64* %t10
  %t72 = add i64 %t71, 32
  %t73 = inttoptr i64 %t72 to i64*
  %t74 = load i64, i64* %t73, align 1
  %t75 = icmp ne i64 %t70, %t74
  br i1 %t75, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  %t76 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t76, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 231)
  %t77 = trunc i64 %t76 to i32
  ret i32 %t77
hmir_normalized_13:
  %t78 = load i64, i64* %t15
  %t79 = load i32, i32* %t9
  call void @__hmje_at_range_i32_u64(i32 %t79, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 232)
  %t80 = sext i32 %t79 to i64
  %t81 = mul i64 %t80, 40
  %t82 = add i64 %t78, %t81
  store i64 %t82, i64* %t3
  %t83 = load i64, i64* %t3
  %t84 = add i64 %t83, 32
  %t85 = inttoptr i64 %t84 to i64*
  %t86 = load i64, i64* %t85, align 1
  store i64 %t86, i64* %t2
  %t87 = load i64, i64* %t2
  %t88 = icmp eq i64 %t87, 0
  store i1 %t88, i1* %t1
  br i1 %t88, label %hmir_normalized_15, label %hmir_normalized_14
hmir_normalized_14:
  %t89 = load i64, i64* %t3
  %t90 = add i64 %t89, 8
  %t91 = inttoptr i64 %t90 to i64*
  %t92 = load i64, i64* %t91, align 1
  %t93 = load i64, i64* %t13
  %t94 = icmp ne i64 %t92, %t93
  store i1 %t94, i1* %t1
  br label %hmir_normalized_15
hmir_normalized_15:
  %t95 = load i1, i1* %t1
  store i1 %t95, i1* %t0
  br i1 %t95, label %hmir_normalized_17, label %hmir_normalized_16
hmir_normalized_16:
  %t96 = load i64, i64* %t3
  %t97 = add i64 %t96, 16
  %t98 = inttoptr i64 %t97 to i64*
  %t99 = load i64, i64* %t98, align 1
  %t100 = load i64, i64* %t12
  %t101 = icmp ne i64 %t99, %t100
  store i1 %t101, i1* %t0
  br label %hmir_normalized_17
hmir_normalized_17:
  %t102 = load i1, i1* %t0
  br i1 %t102, label %hmir_normalized_18, label %hmir_normalized_19
hmir_normalized_18:
  %t103 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t103, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 235)
  %t104 = trunc i64 %t103 to i32
  ret i32 %t104
hmir_normalized_19:
  %t105 = load i64, i64* %t2
  %t106 = load i64, i64* %t14
  %t107 = load i64, i64* %t13
  %t108 = load i64, i64* %t12
  %t109 = load i64, i64* %t11
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 236, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t110 = call i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_E_q_u_a_l__a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %t105, i64 %t106, i64 %t107, i64 %t108, i64 %t109)
  %t111 = icmp eq i1 %t110, 0
  br i1 %t111, label %hmir_normalized_20, label %hmir_normalized_21
hmir_normalized_20:
  %t112 = sub i64 0, 1
  call void @__hmje_at_range_i64_i32(i64 %t112, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 237)
  %t113 = trunc i64 %t112 to i32
  ret i32 %t113
hmir_normalized_21:
  %t114 = load i64, i64* %t15
  %t115 = load i64, i64* %t3
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 238, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  call void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_T_o_u_c_h__a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %t114, i64 %t115)
  %t116 = load i32, i32* %t9
  ret i32 %t116
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_r_o_n_t_S_t_o_r_e__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4_i_3_2(i64 %uc55e_ub2e8, i64 %uc77c_ub828_ubc88_ud638_ub4e4, i64 %uc6d0_ubcf8, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ud53c_uce58, i32 %uc2ac_ub86f) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i32
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  store i64 %uc55e_ub2e8, i64* %t7
  store i64 %uc77c_ub828_ubc88_ud638_ub4e4, i64* %t6
  store i64 %uc6d0_ubcf8, i64* %t5
  store i64 %ub108_ube44, i64* %t4
  store i64 %ub192_uc774, i64* %t3
  store i64 %ud53c_uce58, i64* %t2
  store i32 %uc2ac_ub86f, i32* %t1
  %t8 = load i32, i32* %t1
  %t9 = icmp slt i32 %t8, 0
  br i1 %t9, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  ret void
hmir_normalized_1:
  %t10 = load i64, i64* %t7
  %t11 = load i64, i64* %t5
  %t12 = load i64, i64* %t4
  %t13 = load i64, i64* %t3
  %t14 = load i64, i64* %t2
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 245, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t15 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_F_r_o_n_t_I_n_d_e_x__a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(i64 %t11, i64 %t12, i64 %t13, i64 %t14)
  %t16 = mul i64 %t15, 48
  %t17 = add i64 %t10, %t16
  store i64 %t17, i64* %t0
  %t18 = load i64, i64* %t0
  %t19 = load i64, i64* %t5
  %t20 = inttoptr i64 %t18 to i64*
  store i64 %t19, i64* %t20, align 1
  %t21 = load i64, i64* %t0
  %t22 = add i64 %t21, 8
  %t23 = load i64, i64* %t4
  %t24 = inttoptr i64 %t22 to i64*
  store i64 %t23, i64* %t24, align 1
  %t25 = load i64, i64* %t0
  %t26 = add i64 %t25, 16
  %t27 = load i64, i64* %t3
  %t28 = inttoptr i64 %t26 to i64*
  store i64 %t27, i64* %t28, align 1
  %t29 = load i64, i64* %t0
  %t30 = add i64 %t29, 24
  %t31 = load i64, i64* %t2
  %t32 = inttoptr i64 %t30 to i64*
  store i64 %t31, i64* %t32, align 1
  %t33 = load i64, i64* %t0
  %t34 = add i64 %t33, 32
  %t35 = load i64, i64* %t6
  %t36 = load i32, i32* %t1
  call void @__hmje_at_range_i32_u64(i32 %t36, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 250)
  %t37 = sext i32 %t36 to i64
  %t38 = mul i64 %t37, 8
  %t39 = add i64 %t35, %t38
  %t40 = inttoptr i64 %t39 to i64*
  %t41 = load i64, i64* %t40, align 1
  %t42 = inttoptr i64 %t34 to i64*
  store i64 %t41, i64* %t42, align 1
  %t43 = load i64, i64* %t0
  %t44 = add i64 %t43, 40
  %t45 = load i32, i32* %t1
  %t46 = inttoptr i64 %t44 to i32*
  store i32 %t45, i32* %t46, align 1
  ret void
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_C_r_o_p__a_d_d_r_e_s_s_a_d_d_r_e_s_s_a_d_d_r_e_s_s(i64 %ubc94_uc704, i64 %ud074_ub9bd, i64 %ubcf5_uc0ac) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i1
  %t8 = alloca i1
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i64
  %t15 = alloca i64
  %t16 = alloca i64
  %t17 = alloca i64
  %t18 = alloca i64
  %t19 = alloca i64
  %t20 = alloca i64
  store i64 %ubc94_uc704, i64* %t20
  store i64 %ud074_ub9bd, i64* %t19
  store i64 %ubcf5_uc0ac, i64* %t18
  store i64 0, i64* %t17
  br label %hmir_normalized_0
hmir_normalized_0:
  %t21 = load i64, i64* %t17
  %t22 = icmp ult i64 %t21, 2
  br i1 %t22, label %hmir_normalized_1, label %hmir_normalized_23
hmir_normalized_1:
  %t23 = load i64, i64* %t17
  %t24 = mul i64 %t23, 8
  store i64 %t24, i64* %t16
  %t25 = load i64, i64* %t20
  %t26 = load i64, i64* %t16
  %t27 = add i64 %t25, %t26
  %t28 = inttoptr i64 %t27 to i64*
  %t29 = load i64, i64* %t28, align 1
  store i64 %t29, i64* %t15
  %t30 = load i64, i64* %t20
  %t31 = add i64 %t30, 16
  %t32 = load i64, i64* %t16
  %t33 = add i64 %t31, %t32
  %t34 = inttoptr i64 %t33 to i64*
  %t35 = load i64, i64* %t34, align 1
  store i64 %t35, i64* %t14
  %t36 = load i64, i64* %t18
  %t37 = load i64, i64* %t16
  %t38 = add i64 %t36, %t37
  %t39 = inttoptr i64 %t38 to i64*
  %t40 = load i64, i64* %t39, align 1
  store i64 %t40, i64* %t13
  %t41 = load i64, i64* %t18
  %t42 = add i64 %t41, 16
  %t43 = load i64, i64* %t16
  %t44 = add i64 %t42, %t43
  %t45 = inttoptr i64 %t44 to i64*
  %t46 = load i64, i64* %t45, align 1
  store i64 %t46, i64* %t12
  %t47 = load i64, i64* %t18
  %t48 = add i64 %t47, 32
  %t49 = load i64, i64* %t16
  %t50 = add i64 %t48, %t49
  %t51 = inttoptr i64 %t50 to i64*
  %t52 = load i64, i64* %t51, align 1
  store i64 %t52, i64* %t11
  %t53 = load i64, i64* %t19
  %t54 = load i64, i64* %t16
  %t55 = add i64 %t53, %t54
  %t56 = inttoptr i64 %t55 to i64*
  %t57 = load i64, i64* %t56, align 1
  store i64 %t57, i64* %t10
  %t58 = load i64, i64* %t19
  %t59 = add i64 %t58, 16
  %t60 = load i64, i64* %t16
  %t61 = add i64 %t59, %t60
  %t62 = inttoptr i64 %t61 to i64*
  %t63 = load i64, i64* %t62, align 1
  store i64 %t63, i64* %t9
  %t64 = load i64, i64* %t13
  %t65 = load i64, i64* %t15
  %t66 = icmp uge i64 %t64, %t65
  store i1 %t66, i1* %t8
  br i1 %t66, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t67 = load i64, i64* %t12
  %t68 = icmp eq i64 %t67, 0
  store i1 %t68, i1* %t8
  br label %hmir_normalized_3
hmir_normalized_3:
  %t69 = load i1, i1* %t8
  store i1 %t69, i1* %t7
  br i1 %t69, label %hmir_normalized_5, label %hmir_normalized_4
hmir_normalized_4:
  %t70 = load i64, i64* %t9
  %t71 = icmp eq i64 %t70, 0
  store i1 %t71, i1* %t7
  br label %hmir_normalized_5
hmir_normalized_5:
  %t72 = load i1, i1* %t7
  br i1 %t72, label %hmir_normalized_6, label %hmir_normalized_7
hmir_normalized_6:
  ret i1 0
hmir_normalized_7:
  %t73 = load i64, i64* %t12
  %t74 = load i64, i64* %t15
  %t75 = load i64, i64* %t13
  %t76 = sub i64 %t74, %t75
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 269, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t77 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t73, i64 %t76)
  store i64 %t77, i64* %t12
  %t78 = load i64, i64* %t11
  %t79 = icmp slt i64 %t78, 0
  br i1 %t79, label %hmir_normalized_8, label %hmir_normalized_11
hmir_normalized_8:
  %t80 = load i64, i64* %t11
  %t81 = add i64 %t80, 1
  %t82 = sub i64 0, %t81
  call void @__hmje_at_range_i64_u64(i64 %t82, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 271)
  %t83 = add i64 %t82, 1
  store i64 %t83, i64* %t6
  %t84 = load i64, i64* %t6
  %t85 = load i64, i64* %t12
  %t86 = icmp uge i64 %t84, %t85
  br i1 %t86, label %hmir_normalized_9, label %hmir_normalized_10
hmir_normalized_9:
  ret i1 0
hmir_normalized_10:
  %t87 = load i64, i64* %t13
  %t88 = load i64, i64* %t6
  %t89 = add i64 %t87, %t88
  store i64 %t89, i64* %t13
  %t90 = load i64, i64* %t12
  %t91 = load i64, i64* %t6
  %t92 = sub i64 %t90, %t91
  store i64 %t92, i64* %t12
  store i64 0, i64* %t11
  br label %hmir_normalized_11
hmir_normalized_11:
  %t93 = load i64, i64* %t11
  call void @__hmje_at_range_i64_u64(i64 %t93, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 277)
  store i64 %t93, i64* %t5
  %t94 = load i64, i64* %t5
  %t95 = load i64, i64* %t14
  %t96 = icmp uge i64 %t94, %t95
  br i1 %t96, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  ret i1 0
hmir_normalized_13:
  %t97 = load i64, i64* %t12
  %t98 = load i64, i64* %t14
  %t99 = load i64, i64* %t5
  %t100 = sub i64 %t98, %t99
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 280, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t101 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t97, i64 %t100)
  store i64 %t101, i64* %t12
  %t102 = load i64, i64* %t5
  %t103 = load i64, i64* %t10
  %t104 = icmp ult i64 %t102, %t103
  br i1 %t104, label %hmir_normalized_14, label %hmir_normalized_17
hmir_normalized_14:
  %t105 = load i64, i64* %t10
  %t106 = load i64, i64* %t5
  %t107 = sub i64 %t105, %t106
  store i64 %t107, i64* %t4
  %t108 = load i64, i64* %t4
  %t109 = load i64, i64* %t12
  %t110 = icmp uge i64 %t108, %t109
  br i1 %t110, label %hmir_normalized_15, label %hmir_normalized_16
hmir_normalized_15:
  ret i1 0
hmir_normalized_16:
  %t111 = load i64, i64* %t13
  %t112 = load i64, i64* %t4
  %t113 = add i64 %t111, %t112
  store i64 %t113, i64* %t13
  %t114 = load i64, i64* %t12
  %t115 = load i64, i64* %t4
  %t116 = sub i64 %t114, %t115
  store i64 %t116, i64* %t12
  %t117 = load i64, i64* %t10
  store i64 %t117, i64* %t5
  br label %hmir_normalized_17
hmir_normalized_17:
  %t118 = load i64, i64* %t10
  %t119 = load i64, i64* %t9
  store i64 0, i64* %t3
  store i64 %t118, i64* %t2
  store i64 %t119, i64* %t1
  %t120 = load i64, i64* %t2
  %t121 = load i64, i64* %t1
  %t122 = add i64 %t120, %t121
  store i64 %t122, i64* %t3
  br label %hmir_normalized_18
hmir_normalized_18:
  %t123 = load i64, i64* %t3
  store i64 %t123, i64* %t0
  %t124 = load i64, i64* %t5
  %t125 = load i64, i64* %t0
  %t126 = icmp uge i64 %t124, %t125
  br i1 %t126, label %hmir_normalized_19, label %hmir_normalized_20
hmir_normalized_19:
  ret i1 0
hmir_normalized_20:
  %t127 = load i64, i64* %t12
  %t128 = load i64, i64* %t0
  %t129 = load i64, i64* %t5
  %t130 = sub i64 %t128, %t129
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 291, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t131 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t127, i64 %t130)
  store i64 %t131, i64* %t12
  %t132 = load i64, i64* %t12
  %t133 = icmp eq i64 %t132, 0
  br i1 %t133, label %hmir_normalized_21, label %hmir_normalized_22
hmir_normalized_21:
  ret i1 0
hmir_normalized_22:
  %t134 = load i64, i64* %t18
  %t135 = load i64, i64* %t16
  %t136 = add i64 %t134, %t135
  %t137 = load i64, i64* %t13
  %t138 = inttoptr i64 %t136 to i64*
  store i64 %t137, i64* %t138, align 1
  %t139 = load i64, i64* %t18
  %t140 = add i64 %t139, 16
  %t141 = load i64, i64* %t16
  %t142 = add i64 %t140, %t141
  %t143 = load i64, i64* %t12
  %t144 = inttoptr i64 %t142 to i64*
  store i64 %t143, i64* %t144, align 1
  %t145 = load i64, i64* %t18
  %t146 = add i64 %t145, 32
  %t147 = load i64, i64* %t16
  %t148 = add i64 %t146, %t147
  %t149 = load i64, i64* %t5
  %t150 = inttoptr i64 %t148 to i64*
  store i64 %t149, i64* %t150, align 1
  %t151 = load i64, i64* %t17
  %t152 = add i64 %t151, 1
  store i64 %t152, i64* %t17
  br label %hmir_normalized_0
hmir_normalized_23:
  ret i1 1
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_C_l_i_p__a_d_d_r_e_s_s_u_6_4_u_6_4_a_d_d_r_e_s_s(i64 %uc694_uccad, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  store i64 %uc694_uccad, i64* %t8
  store i64 %ub108_ube44, i64* %t7
  store i64 %ub192_uc774, i64* %t6
  store i64 %ucd9c_ub825, i64* %t5
  store i64 0, i64* %t4
  br label %hmir_normalized_0
hmir_normalized_0:
  %t9 = load i64, i64* %t4
  %t10 = icmp ult i64 %t9, 2
  br i1 %t10, label %hmir_normalized_1, label %hmir_normalized_6
hmir_normalized_1:
  %t11 = load i64, i64* %t7
  store i64 %t11, i64* %t3
  %t12 = load i64, i64* %t4
  %t13 = icmp eq i64 %t12, 1
  br i1 %t13, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t14 = load i64, i64* %t6
  store i64 %t14, i64* %t3
  br label %hmir_normalized_3
hmir_normalized_3:
  %t15 = load i64, i64* %t8
  %t16 = load i64, i64* %t4
  %t17 = mul i64 %t16, 8
  %t18 = add i64 %t15, %t17
  %t19 = inttoptr i64 %t18 to i64*
  %t20 = load i64, i64* %t19, align 1
  %t21 = load i64, i64* %t3
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 307, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t22 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t20, i64 %t21)
  store i64 %t22, i64* %t2
  %t23 = load i64, i64* %t8
  %t24 = add i64 %t23, 16
  %t25 = load i64, i64* %t4
  %t26 = mul i64 %t25, 8
  %t27 = add i64 %t24, %t26
  %t28 = inttoptr i64 %t27 to i64*
  %t29 = load i64, i64* %t28, align 1
  %t30 = load i64, i64* %t3
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 308, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t31 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t29, i64 %t30)
  store i64 %t31, i64* %t1
  store i64 0, i64* %t0
  %t32 = load i64, i64* %t1
  %t33 = load i64, i64* %t2
  %t34 = icmp ugt i64 %t32, %t33
  br i1 %t34, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  %t35 = load i64, i64* %t1
  %t36 = load i64, i64* %t2
  %t37 = sub i64 %t35, %t36
  store i64 %t37, i64* %t0
  br label %hmir_normalized_5
hmir_normalized_5:
  %t38 = load i64, i64* %t5
  %t39 = load i64, i64* %t4
  %t40 = mul i64 %t39, 8
  %t41 = add i64 %t38, %t40
  %t42 = load i64, i64* %t2
  %t43 = inttoptr i64 %t41 to i64*
  store i64 %t42, i64* %t43, align 1
  %t44 = load i64, i64* %t5
  %t45 = add i64 %t44, 16
  %t46 = load i64, i64* %t4
  %t47 = mul i64 %t46, 8
  %t48 = add i64 %t45, %t47
  %t49 = load i64, i64* %t0
  %t50 = inttoptr i64 %t48 to i64*
  store i64 %t49, i64* %t50, align 1
  %t51 = load i64, i64* %t4
  %t52 = add i64 %t51, 1
  store i64 %t52, i64* %t4
  br label %hmir_normalized_0
hmir_normalized_6:
  ret void
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_G_r_a_d_i_e_n_t__a_d_d_r_e_s_s_u_6_4_u_6_4_a_d_d_r_e_s_s(i64 %uc694_uccad, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i1
  %t5 = alloca i1
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  store i64 %uc694_uccad, i64* %t12
  store i64 %ub108_ube44, i64* %t11
  store i64 %ub192_uc774, i64* %t10
  store i64 %ucd9c_ub825, i64* %t9
  %t13 = load i64, i64* %t12
  %t14 = add i64 %t13, 16
  %t15 = inttoptr i64 %t14 to i64*
  %t16 = load i64, i64* %t15, align 1
  store i64 %t16, i64* %t8
  %t17 = load i64, i64* %t12
  %t18 = add i64 %t17, 24
  %t19 = inttoptr i64 %t18 to i64*
  %t20 = load i64, i64* %t19, align 1
  store i64 %t20, i64* %t7
  %t21 = load i64, i64* %t12
  %t22 = add i64 %t21, 48
  %t23 = inttoptr i64 %t22 to i64*
  %t24 = load i64, i64* %t23, align 1
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 321, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t25 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t24, i64 8)
  store i64 %t25, i64* %t6
  %t26 = load i64, i64* %t8
  %t27 = icmp eq i64 %t26, 0
  store i1 %t27, i1* %t5
  br i1 %t27, label %hmir_normalized_1, label %hmir_normalized_0
hmir_normalized_0:
  %t28 = load i64, i64* %t7
  %t29 = icmp eq i64 %t28, 0
  store i1 %t29, i1* %t5
  br label %hmir_normalized_1
hmir_normalized_1:
  %t30 = load i1, i1* %t5
  store i1 %t30, i1* %t4
  br i1 %t30, label %hmir_normalized_3, label %hmir_normalized_2
hmir_normalized_2:
  %t31 = load i64, i64* %t6
  %t32 = icmp ult i64 %t31, 2
  store i1 %t32, i1* %t4
  br label %hmir_normalized_3
hmir_normalized_3:
  %t33 = load i1, i1* %t4
  br i1 %t33, label %hmir_normalized_4, label %hmir_normalized_5
hmir_normalized_4:
  ret i1 0
hmir_normalized_5:
  %t34 = load i64, i64* %t9
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 324, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t35 = call i64 @memset(i64 %t34, i32 0, i64 176)
  store i64 %t35, i64* %t3
  %t36 = load i64, i64* %t9
  %t37 = load i64, i64* %t12
  %t38 = inttoptr i64 %t37 to i64*
  %t39 = load i64, i64* %t38, align 1
  call void @__hmje_at_range_i64_f32(i64 %t39, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 325)
  %t40 = sitofp i64 %t39 to float
  %t41 = inttoptr i64 %t36 to float*
  store float %t40, float* %t41, align 1
  %t42 = load i64, i64* %t9
  %t43 = add i64 %t42, 4
  %t44 = load i64, i64* %t12
  %t45 = add i64 %t44, 8
  %t46 = inttoptr i64 %t45 to i64*
  %t47 = load i64, i64* %t46, align 1
  call void @__hmje_at_range_i64_f32(i64 %t47, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 326)
  %t48 = sitofp i64 %t47 to float
  %t49 = inttoptr i64 %t43 to float*
  store float %t48, float* %t49, align 1
  %t50 = load i64, i64* %t9
  %t51 = add i64 %t50, 8
  %t52 = load i64, i64* %t8
  call void @__hmje_at_range_u64_f32(i64 %t52, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 327)
  %t53 = uitofp i64 %t52 to float
  %t54 = inttoptr i64 %t51 to float*
  store float %t53, float* %t54, align 1
  %t55 = load i64, i64* %t9
  %t56 = add i64 %t55, 12
  %t57 = load i64, i64* %t7
  call void @__hmje_at_range_u64_f32(i64 %t57, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 328)
  %t58 = uitofp i64 %t57 to float
  %t59 = inttoptr i64 %t56 to float*
  store float %t58, float* %t59, align 1
  %t60 = load i64, i64* %t9
  %t61 = add i64 %t60, 16
  %t62 = load i64, i64* %t11
  call void @__hmje_at_range_u64_f32(i64 %t62, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 329)
  %t63 = uitofp i64 %t62 to float
  %t64 = inttoptr i64 %t61 to float*
  store float %t63, float* %t64, align 1
  %t65 = load i64, i64* %t9
  %t66 = add i64 %t65, 20
  %t67 = load i64, i64* %t10
  call void @__hmje_at_range_u64_f32(i64 %t67, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 330)
  %t68 = uitofp i64 %t67 to float
  %t69 = inttoptr i64 %t66 to float*
  store float %t68, float* %t69, align 1
  %t70 = load i64, i64* %t9
  %t71 = add i64 %t70, 24
  %t72 = load i64, i64* %t12
  %t73 = add i64 %t72, 40
  %t74 = inttoptr i64 %t73 to i64*
  %t75 = load i64, i64* %t74, align 1
  call void @__hmje_at_range_u64_f32(i64 %t75, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 331)
  %t76 = uitofp i64 %t75 to float
  %t77 = inttoptr i64 %t71 to float*
  store float %t76, float* %t77, align 1
  %t78 = load i64, i64* %t9
  %t79 = add i64 %t78, 28
  %t80 = load i64, i64* %t6
  call void @__hmje_at_range_u64_f32(i64 %t80, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 332)
  %t81 = uitofp i64 %t80 to float
  %t82 = inttoptr i64 %t79 to float*
  store float %t81, float* %t82, align 1
  %t83 = load i64, i64* %t9
  %t84 = add i64 %t83, 32
  %t85 = load i64, i64* %t12
  %t86 = add i64 %t85, 32
  %t87 = inttoptr i64 %t86 to i64*
  %t88 = load i64, i64* %t87, align 1
  %t89 = load i64, i64* %t8
  %t90 = call i64 @__hmje_at_checked_div_u64(i64 %t89, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 333)
  %t91 = load i64, i64* %t7
  %t92 = call i64 @__hmje_at_checked_div_u64(i64 %t91, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 333)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 333, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t93 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t90, i64 %t92)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 333, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t94 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t88, i64 %t93)
  call void @__hmje_at_range_u64_f32(i64 %t94, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 333)
  %t95 = uitofp i64 %t94 to float
  %t96 = inttoptr i64 %t84 to float*
  store float %t95, float* %t96, align 1
  store i64 0, i64* %t2
  br label %hmir_normalized_6
hmir_normalized_6:
  %t97 = load i64, i64* %t2
  %t98 = icmp ult i64 %t97, 8
  br i1 %t98, label %hmir_normalized_7, label %hmir_normalized_8
hmir_normalized_7:
  %t99 = load i64, i64* %t12
  %t100 = add i64 %t99, 56
  %t101 = load i64, i64* %t2
  %t102 = load i64, i64* %t6
  %t103 = sub i64 %t102, 1
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 336, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t104 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t101, i64 %t103)
  %t105 = mul i64 %t104, 8
  %t106 = add i64 %t100, %t105
  %t107 = inttoptr i64 %t106 to i64*
  %t108 = load i64, i64* %t107, align 1
  store i64 %t108, i64* %t1
  %t109 = load i64, i64* %t9
  %t110 = add i64 %t109, 48
  %t111 = load i64, i64* %t2
  %t112 = mul i64 %t111, 16
  %t113 = add i64 %t110, %t112
  store i64 %t113, i64* %t0
  %t114 = load i64, i64* %t0
  %t115 = load i64, i64* %t1
  %t116 = lshr i64 %t115, 16
  %t117 = and i64 %t116, 255
  call void @__hmje_at_range_u64_f32(i64 %t117, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 338)
  %t118 = uitofp i64 %t117 to float
  %t119 = inttoptr i64 %t114 to float*
  store float %t118, float* %t119, align 1
  %t120 = load i64, i64* %t0
  %t121 = add i64 %t120, 4
  %t122 = load i64, i64* %t1
  %t123 = lshr i64 %t122, 8
  %t124 = and i64 %t123, 255
  call void @__hmje_at_range_u64_f32(i64 %t124, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 339)
  %t125 = uitofp i64 %t124 to float
  %t126 = inttoptr i64 %t121 to float*
  store float %t125, float* %t126, align 1
  %t127 = load i64, i64* %t0
  %t128 = add i64 %t127, 8
  %t129 = load i64, i64* %t1
  %t130 = and i64 %t129, 255
  call void @__hmje_at_range_u64_f32(i64 %t130, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 340)
  %t131 = uitofp i64 %t130 to float
  %t132 = inttoptr i64 %t128 to float*
  store float %t131, float* %t132, align 1
  %t133 = load i64, i64* %t0
  %t134 = add i64 %t133, 12
  %t135 = load i64, i64* %t1
  %t136 = lshr i64 %t135, 24
  %t137 = and i64 %t136, 255
  call void @__hmje_at_range_u64_f32(i64 %t137, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 341)
  %t138 = uitofp i64 %t137 to float
  %t139 = inttoptr i64 %t134 to float*
  store float %t138, float* %t139, align 1
  %t140 = load i64, i64* %t2
  %t141 = add i64 %t140, 1
  store i64 %t141, i64* %t2
  br label %hmir_normalized_6
hmir_normalized_8:
  ret i1 1
}
define weak void @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_I_m_a_g_e_U_n_i_f_o_r_m__a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4_a_d_d_r_e_s_s(i64 %uc694_uccad, i64 %uae38_uc774, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i64
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i64
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  store i64 %uc694_uccad, i64* %t7
  store i64 %uae38_uc774, i64* %t6
  store i64 %ub108_ube44, i64* %t5
  store i64 %ub192_uc774, i64* %t4
  store i64 %ucd9c_ub825, i64* %t3
  %t8 = load i64, i64* %t3
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 347, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t9 = call i64 @memset(i64 %t8, i32 0, i64 80)
  store i64 %t9, i64* %t2
  %t10 = load i64, i64* %t3
  %t11 = load i64, i64* %t7
  %t12 = add i64 %t11, 64
  %t13 = inttoptr i64 %t12 to i64*
  %t14 = load i64, i64* %t13, align 1
  call void @__hmje_at_range_i64_f32(i64 %t14, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 348)
  %t15 = sitofp i64 %t14 to float
  %t16 = inttoptr i64 %t10 to float*
  store float %t15, float* %t16, align 1
  %t17 = load i64, i64* %t3
  %t18 = add i64 %t17, 4
  %t19 = load i64, i64* %t7
  %t20 = add i64 %t19, 72
  %t21 = inttoptr i64 %t20 to i64*
  %t22 = load i64, i64* %t21, align 1
  call void @__hmje_at_range_i64_f32(i64 %t22, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 349)
  %t23 = sitofp i64 %t22 to float
  %t24 = inttoptr i64 %t18 to float*
  store float %t23, float* %t24, align 1
  %t25 = load i64, i64* %t7
  %t26 = add i64 %t25, 80
  %t27 = inttoptr i64 %t26 to i64*
  %t28 = load i64, i64* %t27, align 1
  store i64 %t28, i64* %t1
  %t29 = load i64, i64* %t7
  %t30 = add i64 %t29, 88
  %t31 = inttoptr i64 %t30 to i64*
  %t32 = load i64, i64* %t31, align 1
  store i64 %t32, i64* %t0
  %t33 = load i64, i64* %t3
  %t34 = add i64 %t33, 8
  %t35 = load i64, i64* %t1
  call void @__hmje_at_range_u64_f32(i64 %t35, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 352)
  %t36 = uitofp i64 %t35 to float
  %t37 = inttoptr i64 %t34 to float*
  store float %t36, float* %t37, align 1
  %t38 = load i64, i64* %t3
  %t39 = add i64 %t38, 12
  %t40 = load i64, i64* %t0
  call void @__hmje_at_range_u64_f32(i64 %t40, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 353)
  %t41 = uitofp i64 %t40 to float
  %t42 = inttoptr i64 %t39 to float*
  store float %t41, float* %t42, align 1
  %t43 = load i64, i64* %t3
  %t44 = add i64 %t43, 32
  %t45 = load i64, i64* %t5
  call void @__hmje_at_range_u64_f32(i64 %t45, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 354)
  %t46 = uitofp i64 %t45 to float
  %t47 = inttoptr i64 %t44 to float*
  store float %t46, float* %t47, align 1
  %t48 = load i64, i64* %t3
  %t49 = add i64 %t48, 36
  %t50 = load i64, i64* %t4
  call void @__hmje_at_range_u64_f32(i64 %t50, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 355)
  %t51 = uitofp i64 %t50 to float
  %t52 = inttoptr i64 %t49 to float*
  store float %t51, float* %t52, align 1
  %t53 = load i64, i64* %t3
  %t54 = add i64 %t53, 52
  %t55 = load i64, i64* %t7
  %t56 = add i64 %t55, 96
  %t57 = inttoptr i64 %t56 to i64*
  %t58 = load i64, i64* %t57, align 1
  %t59 = load i64, i64* %t1
  %t60 = call i64 @__hmje_at_checked_div_u64(i64 %t59, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 356)
  %t61 = load i64, i64* %t0
  %t62 = call i64 @__hmje_at_checked_div_u64(i64 %t61, i64 2, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 356)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 356, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t63 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t60, i64 %t62)
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 356, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t64 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t58, i64 %t63)
  call void @__hmje_at_range_u64_f32(i64 %t64, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 356)
  %t65 = uitofp i64 %t64 to float
  %t66 = inttoptr i64 %t54 to float*
  store float %t65, float* %t66, align 1
  %t67 = load i64, i64* %t6
  %t68 = icmp eq i64 %t67, 112
  br i1 %t68, label %hmir_normalized_0, label %hmir_normalized_1
hmir_normalized_0:
  %t69 = load i64, i64* %t3
  %t70 = add i64 %t69, 56
  %t71 = inttoptr i64 %t70 to float*
  store float 1.0000000000000000e+00, float* %t71, align 1
  br label %hmir_normalized_1
hmir_normalized_1:
  %t72 = load i64, i64* %t6
  %t73 = icmp eq i64 %t72, 120
  br i1 %t73, label %hmir_normalized_2, label %hmir_normalized_7
hmir_normalized_2:
  %t74 = load i64, i64* %t7
  %t75 = add i64 %t74, 104
  %t76 = inttoptr i64 %t75 to i64*
  %t77 = load i64, i64* %t76, align 1
  %t78 = icmp eq i64 %t77, 1
  br i1 %t78, label %hmir_normalized_3, label %hmir_normalized_4
hmir_normalized_3:
  %t79 = load i64, i64* %t3
  %t80 = add i64 %t79, 56
  %t81 = inttoptr i64 %t80 to float*
  store float 1.0000000000000000e+00, float* %t81, align 1
  br label %hmir_normalized_4
hmir_normalized_4:
  %t82 = load i64, i64* %t7
  %t83 = add i64 %t82, 112
  %t84 = inttoptr i64 %t83 to i64*
  %t85 = load i64, i64* %t84, align 1
  %t86 = icmp eq i64 %t85, 1
  br i1 %t86, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  %t87 = load i64, i64* %t3
  %t88 = add i64 %t87, 60
  %t89 = inttoptr i64 %t88 to float*
  store float 1.0000000000000000e+00, float* %t89, align 1
  br label %hmir_normalized_6
hmir_normalized_6:
  br label %hmir_normalized_7
hmir_normalized_7:
  ret void
}
define weak i1 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_S_h_i_f_t__a_d_d_r_e_s_s_u_6_4_u_6_4_a_d_d_r_e_s_s(i64 %uc694_uccad, i64 %ub108_ube44, i64 %ub192_uc774, i64 %ucd9c_ub825) noredzone {
entry:
  %t0 = alloca i1
  %t1 = alloca i64
  %t2 = alloca i64
  %t3 = alloca i1
  %t4 = alloca i64
  %t5 = alloca i64
  %t6 = alloca i64
  %t7 = alloca i64
  %t8 = alloca i64
  %t9 = alloca i64
  %t10 = alloca i64
  %t11 = alloca i64
  %t12 = alloca i64
  %t13 = alloca i64
  %t14 = alloca i64
  %t15 = alloca i64
  store i64 %uc694_uccad, i64* %t15
  store i64 %ub108_ube44, i64* %t14
  store i64 %ub192_uc774, i64* %t13
  store i64 %ucd9c_ub825, i64* %t12
  store i64 0, i64* %t11
  br label %hmir_normalized_0
hmir_normalized_0:
  %t16 = load i64, i64* %t11
  %t17 = icmp ult i64 %t16, 2
  br i1 %t17, label %hmir_normalized_1, label %hmir_normalized_17
hmir_normalized_1:
  %t18 = load i64, i64* %t11
  %t19 = mul i64 %t18, 8
  store i64 %t19, i64* %t10
  %t20 = load i64, i64* %t15
  %t21 = load i64, i64* %t10
  %t22 = add i64 %t20, %t21
  %t23 = inttoptr i64 %t22 to i64*
  %t24 = load i64, i64* %t23, align 1
  store i64 %t24, i64* %t9
  %t25 = load i64, i64* %t15
  %t26 = add i64 %t25, 16
  %t27 = load i64, i64* %t10
  %t28 = add i64 %t26, %t27
  %t29 = inttoptr i64 %t28 to i64*
  %t30 = load i64, i64* %t29, align 1
  store i64 %t30, i64* %t8
  %t31 = load i64, i64* %t15
  %t32 = add i64 %t31, 32
  %t33 = load i64, i64* %t10
  %t34 = add i64 %t32, %t33
  %t35 = inttoptr i64 %t34 to i64*
  %t36 = load i64, i64* %t35, align 1
  store i64 %t36, i64* %t7
  %t37 = load i64, i64* %t14
  store i64 %t37, i64* %t6
  %t38 = load i64, i64* %t11
  %t39 = icmp eq i64 %t38, 1
  br i1 %t39, label %hmir_normalized_2, label %hmir_normalized_3
hmir_normalized_2:
  %t40 = load i64, i64* %t13
  store i64 %t40, i64* %t6
  br label %hmir_normalized_3
hmir_normalized_3:
  %t41 = load i64, i64* %t9
  %t42 = icmp slt i64 %t41, 0
  br i1 %t42, label %hmir_normalized_4, label %hmir_normalized_7
hmir_normalized_4:
  %t43 = load i64, i64* %t9
  %t44 = add i64 %t43, 1
  %t45 = sub i64 0, %t44
  call void @__hmje_at_range_i64_u64(i64 %t45, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 380)
  %t46 = add i64 %t45, 1
  store i64 %t46, i64* %t5
  %t47 = load i64, i64* %t5
  %t48 = load i64, i64* %t8
  %t49 = icmp uge i64 %t47, %t48
  br i1 %t49, label %hmir_normalized_5, label %hmir_normalized_6
hmir_normalized_5:
  ret i1 0
hmir_normalized_6:
  %t50 = load i64, i64* %t8
  %t51 = load i64, i64* %t5
  %t52 = sub i64 %t50, %t51
  store i64 %t52, i64* %t8
  store i64 0, i64* %t9
  br label %hmir_normalized_7
hmir_normalized_7:
  %t53 = load i64, i64* %t9
  call void @__hmje_at_range_i64_u64(i64 %t53, i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64 385)
  store i64 %t53, i64* %t4
  %t54 = load i64, i64* %t4
  %t55 = load i64, i64* %t6
  %t56 = icmp uge i64 %t54, %t55
  store i1 %t56, i1* %t3
  br i1 %t56, label %hmir_normalized_9, label %hmir_normalized_8
hmir_normalized_8:
  %t57 = load i64, i64* %t8
  %t58 = icmp eq i64 %t57, 0
  store i1 %t58, i1* %t3
  br label %hmir_normalized_9
hmir_normalized_9:
  %t59 = load i1, i1* %t3
  br i1 %t59, label %hmir_normalized_10, label %hmir_normalized_11
hmir_normalized_10:
  ret i1 0
hmir_normalized_11:
  %t60 = load i64, i64* %t8
  %t61 = load i64, i64* %t6
  %t62 = load i64, i64* %t4
  %t63 = sub i64 %t61, %t62
  store i64 ptrtoint ([17 x i8]* @host_policy_str.247 to i64), i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 0)
  store i64 388, i64* getelementptr ([2 x i64], [2 x i64]* @__hmje_numeric_site, i64 0, i64 1)
  %t64 = call i64 @hmje_fn_H_o_s_t_P_o_l_i_c_y_G_p_u_M_i_n_U__u_6_4_u_6_4(i64 %t60, i64 %t63)
  store i64 %t64, i64* %t8
  %t65 = load i64, i64* %t7
  %t66 = load i64, i64* %t8
  %t67 = icmp uge i64 %t65, %t66
  br i1 %t67, label %hmir_normalized_12, label %hmir_normalized_13
hmir_normalized_12:
  ret i1 0
hmir_normalized_13:
  %t68 = load i64, i64* %t4
  store i64 %t68, i64* %t2
  %t69 = load i64, i64* %t4
  store i64 %t69, i64* %t1
  %t70 = load i64, i64* %t15
  %t71 = add i64 %t70, 48
  %t72 = load i64, i64* %t10
  %t73 = add i64 %t71, %t72
  %t74 = inttoptr i64 %t73 to i64*
  %t75 = load i64, i64* %t74, align 1
  %t76 = icmp ne i64 %t75, 0
  br i1 %t76, label %hmir_normalized_14, label %hmir_normalized_15
hmir_normalized_14:
  %t77 = load i64, i64* %t1
  %t78 = load i64, i64* %t7
  %t79 = add i64 %t77, %t78
  store i64 %t79, i64* %t1
  br label %hmir_normalized_16
hmir_normalized_15:
  %t80 = load i64, i64* %t2
  %t81 = load i64, i64* %t7
  %t82 = add i64 %t80, %t81
  store i64 %t82, i64* %t2
  br label %hmir_normalized_16
hmir_normalized_16:
  %t83 = load i64, i64* %t12
  %t84 = load i64, i64* %t10
  %t85 = add i64 %t83, %t84
  %t86 = load i64, i64* %t2
  %t87 = inttoptr i64 %t85 to i64*
  store i64 %t86, i64* %t87, align 1
  %t88 = load i64, i64* %t12
  %t89 = add i64 %t88, 16
  %t90 = load i64, i64* %t10
  %t91 = add i64 %t89, %t90
  %t92 = load i64, i64* %t8
  %t93 = load i64, i64* %t7
  %t94 = sub i64 %t92, %t93
  %t95 = inttoptr i64 %t91 to i64*
  store i64 %t94, i64* %t95, align 1
  %t96 = load i64, i64* %t12
  %t97 = add i64 %t96, 32
  %t98 = load i64, i64* %t10
  %t99 = add i64 %t97, %t98
  %t100 = load i64, i64* %t1
  %t101 = inttoptr i64 %t99 to i64*
  store i64 %t100, i64* %t101, align 1
  %t102 = load i64, i64* %t11
  %t103 = add i64 %t102, 1
  store i64 %t103, i64* %t11
  br label %hmir_normalized_0
hmir_normalized_17:
  %t104 = load i64, i64* %t15
  %t105 = add i64 %t104, 32
  %t106 = inttoptr i64 %t105 to i64*
  %t107 = load i64, i64* %t106, align 1
  %t108 = icmp eq i64 %t107, 0
  store i1 %t108, i1* %t0
  br i1 %t108, label %hmir_normalized_18, label %hmir_normalized_19
hmir_normalized_18:
  %t109 = load i64, i64* %t15
  %t110 = add i64 %t109, 40
  %t111 = inttoptr i64 %t110 to i64*
  %t112 = load i64, i64* %t111, align 1
  %t113 = icmp eq i64 %t112, 0
  store i1 %t113, i1* %t0
  br label %hmir_normalized_19
hmir_normalized_19:
  %t114 = load i1, i1* %t0
  br i1 %t114, label %hmir_normalized_20, label %hmir_normalized_21
hmir_normalized_20:
  ret i1 0
hmir_normalized_21:
  ret i1 1
}
define weak i64 @hmje_window_callback2(i64 %entry, i64 %a, i64 %b) {
  %callback = inttoptr i64 %entry to i64 (i64, i64)*
  %result = call i64 %callback(i64 %a, i64 %b)
  ret i64 %result
}
