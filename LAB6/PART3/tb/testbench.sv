/*--------------------------------------------------------------
 *  File Name 	: testbench.sv
 *  Title 		: APB testbench 	
 *  Author		: sefaveske@gmail.com	
 *  Date		: 08/19/2018
 * 
 *               ##     ####   #    #
 *              #  #   #       #    #
 *             #    #   ####   #    #
 *             ######       #  #    #
 *             #    #  #    #   #  #
 *             #    #   ####     ##
 * ------------------------------------------------------------*/
 `timescale 1ns/1ns
 
import uvm_pkg::*;
`include "uvm_macros.svh"

 import apb_master_pkg::*;
 `include "apb_test.svh"
 
module testbench;
	logic pclk;
	logic presetn, pe_resetn;
	
	// apb interface
	apb_if  apb_if(pclk,presetn);

	// DUT
    apb_top u_top (
        .clk(pclk), .resetn(presetn), .pe_resetn(pe_resetn),
        .PADDR(apb_if.PADDR), .PWRITE(apb_if.PWRITE), .PSEL(apb_if.PSEL), .PENABLE(apb_if.PENABLE),
        .PWDATA(apb_if.PWDATA), .PRDATA(apb_if.PRDATA), .PREADY(apb_if.PREADY),
        .bram_addr_a_top_ext('0), .bram_rdata_a_top_ext(), .bram_wdata_a_top_ext('0), .bram_we_a_top_ext('0),
        .bram_addr_a_bottom_ext('0), .bram_rdata_a_bottom_ext(), .bram_wdata_a_bottom_ext('0), .bram_we_a_bottom_ext('0),
        .bram_addr_b_left_ext('0), .bram_rdata_b_left_ext(), .bram_wdata_b_left_ext('0), .bram_we_b_left_ext('0),
        .bram_addr_b_right_ext('0), .bram_rdata_b_right_ext(), .bram_wdata_b_right_ext('0), .bram_we_b_right_ext('0),
        .bram_addr_c_top_ext('0), .bram_rdata_c_top_ext(), .bram_wdata_c_top_ext('0), .bram_we_c_top_ext('0),
        .bram_addr_c_bottom_ext('0), .bram_rdata_c_bottom_ext(), .bram_wdata_c_bottom_ext('0), .bram_we_c_bottom_ext('0)
    );

	// Reset the input RAMs to 1.0 in every matrix lane
    integer k;
    initial begin
        // The input RAMs have no reset or preload; use 1.0 in every matrix lane.
        for (k = 0; k < 8; k = k + 1) begin
            u_top.u_matmul.matrix_a_top.memory[k] = {4{8'h30}};
            u_top.u_matmul.matrix_a_bottom.memory[k] = {4{8'h30}};
            u_top.u_matmul.matrix_b_left.memory[k] = {4{8'h30}};
            u_top.u_matmul.matrix_b_right.memory[k] = {4{8'h30}};
        end
    end

	// Initialize the clock at 0
	initial begin
		pclk=0;
	end
	
	// Check for a bug insertion
	initial begin
		if ($test$plusargs("INJECT_BUG_PE")) begin
			$display("[TB] %0t PE bug injection ENABLED", $time);
			@(posedge u_top.start);
			$display("[TB] %0t start seen", $time);
			repeat (5) @(posedge pclk);
			force   u_top.u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.out_a = 8'h00;
			$display("[TB] %0t FORCED pe00.out_a=0 (in_a=%h)", $time,
					u_top.u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.in_a);
			repeat (20) @(posedge pclk);
			release u_top.u_matmul.u_matmul_8x8.matmul_4x4_systolic_00.u_systolic_pe_matrix.pe00.out_a;
			$display("[TB] %0t pe00.out_a released", $time);
		end else
			$display("[TB] %0t no PE bug injection", $time);
	
		if ($test$plusargs("INJECT_BUG_TOP")) begin
			$display("[TB] %0t TOP bug injection ENABLED", $time);
			@(posedge u_top.start);
			$display("[TB] %0t start seen", $time);
			repeat (5) @(posedge pclk);
			force   u_top.u_matmul.u_matmul_8x8.c_data_available = 1'b1;
			$display("[TB] %0t FORCED c_data_available=1", $time);
			repeat (20) @(posedge pclk);
			release u_top.u_matmul.u_matmul_8x8.c_data_available;
			$display("[TB] %0t c_data_available released", $time);
		end else
			$display("[TB] %0t no TOP bug injection", $time);
	end

	// Reset the DUT and testbench
	initial begin
		presetn=0;
		pe_resetn=0;
		#55; 
		presetn=1;
		pe_resetn=1;
	end	

	//Generate a clock
	always begin
		#10 pclk = ~pclk;
	end	
	
	initial begin
		uvm_config_db#(virtual apb_if)::set( null, "", "apb_vif", apb_if);
		`uvm_info("TESTBENCH", "Simulation started (this message only appears when UVM_VERBOSITY=UVM_HIGH)", UVM_HIGH);
		run_test("apb_test");
	end
	
	`ifdef VCS
	initial begin
		$fsdbDumpfile("novas.fsdb");
		$fsdbDumpvars(0, testbench);
		$fsdbDumpSVA(0, testbench);
	end
	`endif
endmodule