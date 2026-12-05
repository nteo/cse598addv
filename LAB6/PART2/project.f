// ===== Part 1 file list. PROJECT_ROOT = the folder that holds this file. =====
// UVM_HOME = the folder holding the course's packed UVM files (the repo's UVM/ folder).

// ---- Options ----
+incdir+$PROJECT_ROOT/apb_vip/common
+incdir+$PROJECT_ROOT/apb_vip/master
+incdir+$PROJECT_ROOT/tb

// ---- APB VIP (interface, then packages; the .svh files are `included) ----
$PROJECT_ROOT/apb_vip/common/apb_if.sv
$PROJECT_ROOT/apb_vip/common/apb_common_pkg.sv
$PROJECT_ROOT/apb_vip/master/apb_master_pkg.sv

// ---- DUT ----
// apb_slave first: it defines APB_ADDRWIDTH / APB_DATAWIDTH used by apb_top
$PROJECT_ROOT/apb_slave.sv
$PROJECT_ROOT/matmul.sv
$PROJECT_ROOT/matmul_8x8.sv
$PROJECT_ROOT/matmul_with_ram.sv
$PROJECT_ROOT/apb_top.sv

// Include UVM testbench
$PROJECT_ROOT/tb/matmul_pkg.sv
$PROJECT_ROOT/tb/matmul_memory.sv
$PROJECT_ROOT/tb/matmul_sequencer.sv
$PROJECT_ROOT/tb/matmul_driver.sv
$PROJECT_ROOT/tb/matmul_agent.sv
$PROJECT_ROOT/tb/matmul_env.sv
$PROJECT_ROOT/tb/matmul_test.sv
$PROJECT_ROOT/tb/matmul_tb.sv

// FP8
// + ADD
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add_prealign.sv
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add_align.sv
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add_shift.sv
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add_execute.sv
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add_normalize.sv
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add_round.sv
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add_exception.sv
//$PROJECT_ROOT/rtl/FP8/fp8_add/fp8_add.sv
// x MUL
//$PROJECT_ROOT/rtl/FP8/fp8_mul/fp8_mul_prep.sv
//$PROJECT_ROOT/rtl/FP8/fp8_mul/fp8_mul_execute.sv
//$PROJECT_ROOT/rtl/FP8/fp8_mul/fp8_mul_round.sv
//$PROJECT_ROOT/rtl/FP8/fp8_mul/fp8_mul.sv

// ---- Testbench top (last). It `includes apb_test.svh, which includes apb_env.svh ----
//$PROJECT_ROOT/tb/testbench.sv
