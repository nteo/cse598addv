
`include "matmul_pkg.sv"
`include "apb_top.sv"
`include "apb_if.sv"
`include "matmul_mem_if.sv"

module matmul_tb_top;

    import uvm_pkg::*;

    logic clk;
    logic rstn;
    logic pe_resetn;

    // Interface instances
    apb_if apb_vif(clk, rstn);

    matmul_mem_if a_top_mem_if(clk, rstn);
    matmul_mem_if a_bottom_mem_if(clk, rstn);
    matmul_mem_if b_left_mem_if(clk, rstn);
    matmul_mem_if b_right_mem_if(clk, rstn);
    matmul_mem_if c_top_mem_if(clk, rstn);
    matmul_mem_if c_bottom_mem_if(clk, rstn);

    // DUT
    apb_top u_top (
        .clk(clk),
        .resetn(rstn),
        .pe_resetn(pe_resetn),

        // APB interface
        .PADDR(apb_vif.PADDR),
        .PWRITE(apb_vif.PWRITE),
        .PSEL(apb_vif.PSEL),
        .PENABLE(apb_vif.PENABLE),
        .PWDATA(apb_vif.PWDATA),
        .PRDATA(apb_vif.PRDATA),
        .PREADY(apb_vif.PREADY),

        // External BRAM interfaces unused
        .bram_addr_a_top_ext('0),
        .bram_rdata_a_top_ext(),
        .bram_wdata_a_top_ext('0),
        .bram_we_a_top_ext('0),

        .bram_addr_a_bottom_ext('0),
        .bram_rdata_a_bottom_ext(),
        .bram_wdata_a_bottom_ext('0),
        .bram_we_a_bottom_ext('0),

        .bram_addr_b_left_ext('0),
        .bram_rdata_b_left_ext(),
        .bram_wdata_b_left_ext('0),
        .bram_we_b_left_ext('0),

        .bram_addr_b_right_ext('0),
        .bram_rdata_b_right_ext(),
        .bram_wdata_b_right_ext('0),
        .bram_we_b_right_ext('0),

        .bram_addr_c_top_ext('0),
        .bram_rdata_c_top_ext(),
        .bram_wdata_c_top_ext('0),
        .bram_we_c_top_ext('0),

        .bram_addr_c_bottom_ext('0),
        .bram_rdata_c_bottom_ext(),
        .bram_wdata_c_bottom_ext('0),
        .bram_we_c_bottom_ext('0),

        // Matrix A interfaces
        .a_addr_top(a_top_mem_if.addr),
        .a_addr_bottom(a_bottom_mem_if.addr),
        .a_data_top(a_top_mem_if.data),
        .a_data_bottom(a_bottom_mem_if.data),

        // Matrix B interfaces
        .b_addr_left(b_left_mem_if.addr),
        .b_addr_right(b_right_mem_if.addr),
        .b_data_left(b_left_mem_if.data),
        .b_data_right(b_right_mem_if.data),

        // Matrix C interfaces
        .c_addr_top(c_top_mem_if.addr),
        .c_addr_bottom(c_bottom_mem_if.addr),
        .c_data_top(c_top_mem_if.data),
        .c_data_bottom(c_bottom_mem_if.data)
    );

    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Reset generation
    initial begin
        rstn = 1'b0;
        pe_resetn = 1'b0;

        repeat (5) @(posedge clk);

        rstn = 1'b1;
        pe_resetn = 1'b1;
    end

    // Pass virtual interfaces to UVM
    initial begin
        uvm_config_db#(virtual apb_if)::set(
            null, "uvm_test_top.env", "apb_vif", apb_vif
        );

        uvm_resource_db#(virtual matmul_mem_if)::set(
            .scope("uvm_test_top.env.a_top_agent.driver"),
            .name("matmul_mem_if"),
            .val(a_top_mem_if)
        );
        uvm_resource_db#(virtual matmul_mem_if)::set(
            .scope("uvm_test_top.env.a_bottom_agent.driver"),
            .name("matmul_mem_if"),
            .val(a_bottom_mem_if)
        );
        uvm_resource_db#(virtual matmul_mem_if)::set(
            .scope("uvm_test_top.env.b_left_agent.driver"),
            .name("matmul_mem_if"),
            .val(b_left_mem_if)
        );
        uvm_resource_db#(virtual matmul_mem_if)::set(
            .scope("uvm_test_top.env.b_right_agent.driver"),
            .name("matmul_mem_if"),
            .val(b_right_mem_if)
        );
        uvm_resource_db#(virtual matmul_mem_if)::set(
            .scope("uvm_test_top.env.c_top_agent.driver"),
            .name("matmul_mem_if"),
            .val(c_top_mem_if)
        );
        uvm_resource_db#(virtual matmul_mem_if)::set(
            .scope("uvm_test_top.env.c_bottom_agent.driver"),
            .name("matmul_mem_if"),
            .val(c_bottom_mem_if)
        );

        run_test();
    end

    // Waveform dumping
    initial begin
        $fsdbDumpfile("novas.fsdb");
        $fsdbDumpvars(0, matmul_tb_top);
    end

endmodule
