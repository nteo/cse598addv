// Include file list
$PROJECT_ROOT/apb_slave.sv
$PROJECT_ROOT/matmul.sv
$PROJECT_ROOT/matmul_8x8.sv
$PROJECT_ROOT/matmul_with_ram.sv
$PROJECT_ROOT/apb_top.sv

// Include UVM testbench
$PROJECT_ROOT/tb/matmul_pkg.sv
$PROJECT_ROOT/tb/matmul_sequencer.sv
$PROJECT_ROOT/tb/matmul_driver.sv
$PROJECT_ROOT/tb/matmul_agent.sv
$PROJECT_ROOT/tb/matmul_env.sv
$PROJECT_ROOT/tb/matmul_test.sv

// FP8
// + ADD
$PROJECT_ROOT/FP8/fp8_add/fp8_add_prealign.sv
$PROJECT_ROOT/FP8/fp8_add/fp8_add_align.sv
$PROJECT_ROOT/FP8/fp8_add/fp8_add_shift.sv
$PROJECT_ROOT/FP8/fp8_add/fp8_add_execute.sv
$PROJECT_ROOT/FP8/fp8_add/fp8_add_normalize.sv
$PROJECT_ROOT/FP8/fp8_add/fp8_add_round.sv
$PROJECT_ROOT/FP8/fp8_add/fp8_add_exception.sv
$PROJECT_ROOT/FP8/fp8_add/fp8_add.sv
// x MUL
$PROJECT_ROOT/FP8/fp8_mul/fp8_mul_prep.sv
$PROJECT_ROOT/FP8/fp8_mul/fp8_mul_execute.sv
$PROJECT_ROOT/FP8/fp8_mul/fp8_mul_round.sv
$PROJECT_ROOT/FP8/fp8_mul/fp8_mul.sv