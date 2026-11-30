-- pldbgapi--1.1--1.2.sql
--  This script upgrades the API from version 1.1 to 1.2.
--
-- Copyright (c) 2004-2026 EnterpriseDB Corporation. All Rights Reserved.
--
-- Licensed under the Artistic License v2.0, see
--		https://opensource.org/licenses/artistic-license-2.0
-- for full details

-- The debugger control functions allow executing code in the debug target
-- backend, so they must not be callable by everyone by default. Grant EXECUTE
-- explicitly to the roles that are meant to use the debugger.
REVOKE EXECUTE ON FUNCTION
	pldbg_oid_debug(oid),
	pldbg_abort_target(integer),
	pldbg_attach_to_port(integer),
	pldbg_continue(integer),
	pldbg_create_listener(),
	pldbg_deposit_value(integer, text, integer, text),
	pldbg_drop_breakpoint(integer, oid, integer),
	pldbg_get_breakpoints(integer),
	pldbg_get_source(integer, oid),
	pldbg_get_stack(integer),
	pldbg_get_proxy_info(),
	pldbg_get_variables(integer),
	pldbg_select_frame(integer, integer),
	pldbg_set_breakpoint(integer, oid, integer),
	pldbg_set_global_breakpoint(integer, oid, integer, integer),
	pldbg_step_into(integer),
	pldbg_step_over(integer),
	pldbg_wait_for_breakpoint(integer),
	pldbg_wait_for_target(integer)
FROM PUBLIC;
