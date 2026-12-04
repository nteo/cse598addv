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

	initial begin
		pclk=0;
	end
	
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
		run_test("apb_test");
	end
	
`ifdef VCS
	initial begin
		$fsdbDumpfile("waves.fsdb");
		$fsdbDumpvars(0, testbench);
	end
`else
	initial begin
		$dumpfile("waves.vcd");
		$dumpvars(0, testbench);
	end
`endif
endmodule