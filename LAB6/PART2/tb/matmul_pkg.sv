package matmul_pkg;
    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import apb_master_pkg::*;
    import apb_common_pkg::*;
    `include "apb_matmul_seq.svh"

    // Matmul operating modes
    typedef enum bit {
        READ,
        WRITE
    } matmul_mode_t;

    `include "matmul_memory.sv"
    `include "matmul_sequencer.sv"
    `include "matmul_driver.sv"
    `include "matmul_agent.sv"
    `include "matmul_env.sv"
    `include "matmul_test.sv"

endpackage: matmul_pkg
