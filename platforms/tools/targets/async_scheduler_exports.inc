/* HMJE scheduler ABI trampoline mapping. Verified by the native contract link. */
void hmje_async_channel_wait(uint64_t channel, uint64_t operation, uint64_t token) { hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___w_a_i_t__u_6_4_u_6_4_u_6_4(channel, operation, token); }
void hmje_async_channel_notify(uint64_t channel, uint64_t operation) { hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___n_o_t_i_f_y__u_6_4_u_6_4(channel, operation); }
void hmje_async_channel_destroy(uint64_t channel) { hmje_fn_A_s_y_n_c_C_o_r_e_c_h_a_n_n_e_l___d_e_s_t_r_o_y__u_6_4(channel); }
void hmje_async_db_task_push(void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___t_a_s_k___p_u_s_h__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_db_task_pop(void) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___t_a_s_k___p_o_p__void(); }
int32_t hmje_async_db_worker_is_live(uint64_t identifier) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___i_s___l_i_v_e__u_6_4(identifier); }
void hmje_async_db_worker_set_migration_opcode(uint64_t identifier, uint64_t opcode) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___s_e_t___m_i_g_r_a_t_i_o_n___o_p_c_o_d_e__u_6_4_u_6_4(identifier, opcode); }
int32_t hmje_async_db_migration_commit_enter(void) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___m_i_g_r_a_t_i_o_n___c_o_m_m_i_t___e_n_t_e_r__void(); }
uint64_t hmje_async_db_bytes_resize(uint64_t bytes, uint64_t size) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___b_y_t_e_s___r_e_s_i_z_e__u_6_4_u_6_4(bytes, size); }
void hmje_async_db_bytes_free(uint64_t bytes) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___b_y_t_e_s___f_r_e_e__u_6_4(bytes); }
void hmje_async_db_result_free(uint64_t result) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_s_u_l_t___f_r_e_e__u_6_4(result); }
uint64_t hmje_async_db_result_data(uint64_t result) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_s_u_l_t___d_a_t_a__u_6_4(result); }
uint64_t hmje_async_db_result_length(uint64_t result) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___r_e_s_u_l_t___l_e_n_g_t_h__u_6_4(result); }
uint64_t hmje_async_db_worker_create(uint64_t state, HmjeAsyncDbBytesCallback callback) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___c_r_e_a_t_e__u_6_4_a_d_d_r_e_s_s(state, (uint64_t)(uintptr_t)callback); }
uint64_t hmje_async_db_worker_create_transactional(uint64_t state, HmjeAsyncDbBytesCallback callback, uint64_t begin_opcode, uint64_t commit_opcode, uint64_t rollback_opcode) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___c_r_e_a_t_e___t_r_a_n_s_a_c_t_i_o_n_a_l__u_6_4_a_d_d_r_e_s_s_u_6_4_u_6_4_u_6_4(state, (uint64_t)(uintptr_t)callback, begin_opcode, commit_opcode, rollback_opcode); }
int32_t hmje_async_db_worker_submit(uint64_t worker, uint64_t request, uint64_t request_length, uint64_t token) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___s_u_b_m_i_t__u_6_4_u_6_4_u_6_4_u_6_4(worker, request, request_length, token); }
void hmje_async_db_worker_execute(uint64_t worker, uint64_t request, uint64_t request_length, uint64_t token) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___e_x_e_c_u_t_e__u_6_4_u_6_4_u_6_4_u_6_4(worker, request, request_length, token); }
int32_t hmje_async_db_worker_submit_sync(uint64_t worker, uint64_t request, uint64_t request_length, uint64_t result_address) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___s_u_b_m_i_t___s_y_n_c__u_6_4_u_6_4_u_6_4_u_6_4(worker, request, request_length, result_address); }
void hmje_async_db_worker_destroy(uint64_t handle) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___d_e_s_t_r_o_y__u_6_4(handle); }
void hmje_async_db_worker_destroy_async(uint64_t worker, uint64_t token) { hmje_fn_A_s_y_n_c_C_o_r_e_d_b___w_o_r_k_e_r___d_e_s_t_r_o_y___a_s_y_n_c__u_6_4_u_6_4(worker, token); }
void hmje_async_timer_wait(uint64_t delay_milliseconds, uint64_t token) { hmje_fn_A_s_y_n_c_C_o_r_e_t_i_m_e_r___w_a_i_t__u_6_4_u_6_4(delay_milliseconds, token); }
uint64_t hmje_async_deadline_begin(uint64_t delay_milliseconds, void *handle) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___b_e_g_i_n__u_6_4_a_d_d_r_e_s_s(delay_milliseconds, (uint64_t)(uintptr_t)handle); }
void hmje_async_deadline_end(uint64_t deadline_token) { hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___e_n_d__u_6_4(deadline_token); }
void hmje_async_deadline_cancel_for_handle(void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_d_e_a_d_l_i_n_e___c_a_n_c_e_l___f_o_r___h_a_n_d_l_e__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
uint64_t hmje_async_limit_create(uint64_t capacity) { return hmje_fn_A_s_y_n_c_C_o_r_e_l_i_m_i_t___c_r_e_a_t_e__u_6_4(capacity); }
void hmje_async_limit_acquire(uint64_t identifier, uint64_t token) { hmje_fn_A_s_y_n_c_C_o_r_e_l_i_m_i_t___a_c_q_u_i_r_e__u_6_4_u_6_4(identifier, token); }
void hmje_async_permit_release(uint64_t identifier) { hmje_fn_A_s_y_n_c_C_o_r_e_p_e_r_m_i_t___r_e_l_e_a_s_e__u_6_4(identifier); }
int64_t hmje_async_limit_destroy(uint64_t identifier) { return hmje_fn_A_s_y_n_c_C_o_r_e_l_i_m_i_t___d_e_s_t_r_o_y__u_6_4(identifier); }
uint64_t hmje_async_event_create(void) { return hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___c_r_e_a_t_e__void(); }
void hmje_async_complete_owned_u64(uint64_t token, int32_t status, uint64_t value, void (*cleanup)(uint64_t)) { hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___o_w_n_e_d___u_6_4__u_6_4_i_3_2_u_6_4_a_d_d_r_e_s_s(token, status, value, (uint64_t)(uintptr_t)cleanup); }
void hmje_async_complete_u64(uint64_t token, int32_t status, uint64_t value) { hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___u_6_4__u_6_4_i_3_2_u_6_4(token, status, value); }
void hmje_async_complete_void(uint64_t token, int32_t status) { hmje_fn_A_s_y_n_c_C_o_r_e_c_o_m_p_l_e_t_e___v_o_i_d__u_6_4_i_3_2(token, status); }
int32_t hmje_async_event_is_ready(uint64_t token) { return hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___i_s___r_e_a_d_y__u_6_4(token); }
int32_t hmje_async_event_take_u64(uint64_t token, uint64_t *value, int32_t *status) { return hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___t_a_k_e___u_6_4__u_6_4_a_d_d_r_e_s_s_a_d_d_r_e_s_s(token, (uint64_t)(uintptr_t)value, (uint64_t)(uintptr_t)status); }
int32_t hmje_async_event_abandon(uint64_t token) { return hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___a_b_a_n_d_o_n__u_6_4(token); }
int32_t hmje_async_event_is_abandoned(uint64_t token) { return hmje_fn_A_s_y_n_c_C_o_r_e_e_v_e_n_t___i_s___a_b_a_n_d_o_n_e_d__u_6_4(token); }
void hmje_async_handle_set_blocked(void *handle, int32_t blocked) { hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___s_e_t___b_l_o_c_k_e_d__a_d_d_r_e_s_s_i_3_2((uint64_t)(uintptr_t)handle, blocked); }
int32_t hmje_async_handle_is_blocked(void *handle) { return hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___b_l_o_c_k_e_d__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_handle_request_cancel(void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_handle_request_cancel_address(uint64_t handle_address) { hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___r_e_q_u_e_s_t___c_a_n_c_e_l___a_d_d_r_e_s_s__u_6_4(handle_address); }
int32_t hmje_async_handle_is_cancelled(void *handle) { return hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___i_s___c_a_n_c_e_l_l_e_d__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_cancellation_shield_enter(void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_c_a_n_c_e_l_l_a_t_i_o_n___s_h_i_e_l_d___e_n_t_e_r__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_cancellation_shield_exit(void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_c_a_n_c_e_l_l_a_t_i_o_n___s_h_i_e_l_d___e_x_i_t__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_handle_set_failure(void *handle, int64_t status) { hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___s_e_t___f_a_i_l_u_r_e__a_d_d_r_e_s_s_i_6_4((uint64_t)(uintptr_t)handle, status); }
int64_t hmje_async_handle_failure(void *handle) { return hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
int64_t hmje_async_handle_take_failure(void *handle) { return hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___t_a_k_e___f_a_i_l_u_r_e__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_handle_forget(void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___f_o_r_g_e_t__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
int32_t hmje_async_handle_poll_once(void *handle) { return hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___p_o_l_l___o_n_c_e__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_handle_destroy(void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_h_a_n_d_l_e___d_e_s_t_r_o_y__a_d_d_r_e_s_s((uint64_t)(uintptr_t)handle); }
void hmje_async_unstructured_add(void *handle, uint64_t closure_context, uint64_t closure_release_address) { hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___a_d_d__a_d_d_r_e_s_s_u_6_4_u_6_4((uint64_t)(uintptr_t)handle, closure_context, closure_release_address); }
int32_t hmje_async_unstructured_poll(void) { return hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___p_o_l_l__void(); }
void hmje_async_unstructured_tick(void) { hmje_fn_A_s_y_n_c_C_o_r_e_u_n_s_t_r_u_c_t_u_r_e_d___t_i_c_k__void(); }
void *hmje_async_group_create(void) { return (void *)(uintptr_t)hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___c_r_e_a_t_e__void(); }
void hmje_async_group_add(void *opaque_group, void *handle) { hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___a_d_d__a_d_d_r_e_s_s_a_d_d_r_e_s_s((uint64_t)(uintptr_t)opaque_group, (uint64_t)(uintptr_t)handle); }
int32_t hmje_async_group_poll(void *opaque_group, void *parent_handle) { return hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___p_o_l_l__a_d_d_r_e_s_s_a_d_d_r_e_s_s((uint64_t)(uintptr_t)opaque_group, (uint64_t)(uintptr_t)parent_handle); }
void hmje_async_group_finish(void *opaque_group, void *parent_handle) { hmje_fn_A_s_y_n_c_C_o_r_e_g_r_o_u_p___f_i_n_i_s_h__a_d_d_r_e_s_s_a_d_d_r_e_s_s((uint64_t)(uintptr_t)opaque_group, (uint64_t)(uintptr_t)parent_handle); }
void hmje_async_wait_for_wake(void) { hmje_fn_A_s_y_n_c_C_o_r_e_w_a_i_t___f_o_r___w_a_k_e__void(); }
void hmje_async_notify_frame(void) { hmje_fn_A_s_y_n_c_C_o_r_e_n_o_t_i_f_y___f_r_a_m_e__void(); }
int32_t hmje_async_sleep_until_wake_ms(uint64_t timeout_ms) { return hmje_fn_A_s_y_n_c_C_o_r_e_s_l_e_e_p___u_n_t_i_l___w_a_k_e___m_s__u_6_4(timeout_ms); }
uint64_t hmje_async_debug_blocking_wait_count(void) { return hmje_fn_A_s_y_n_c_C_o_r_e_d_e_b_u_g___b_l_o_c_k_i_n_g___w_a_i_t___c_o_u_n_t__void(); }
uint64_t hmje_async_wake_generation_snapshot(void) { return hmje_fn_A_s_y_n_c_C_o_r_e_w_a_k_e___g_e_n_e_r_a_t_i_o_n___s_n_a_p_s_h_o_t__void(); }
