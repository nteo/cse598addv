/*--------------------------------------------------------------
 *  File Name 	: apb_test.svh
 *  Title 		: Default APB test (rd, wr) 	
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


`ifndef _APB_TEST_
`define _APB_TEST_

import uvm_pkg::*;
`include "uvm_macros.svh"

import apb_master_pkg::*;
`include "apb_env.svh"
`include "apb_matmul_seq.svh"

class apb_test extends uvm_test;

	//Register with factory
	`uvm_component_utils(apb_test)
  
	apb_env  env;
	
	// configuration object
	apb_master_config 	m_apb_master_config;
	
	virtual apb_if vif;
  
	//--------------------------------------------------------------------
	//	Methods
	//--------------------------------------------------------------------
	extern function new(string name = "apb_test", uvm_component parent = null );
	extern virtual function void build_phase(uvm_phase phase);
	extern virtual task run_phase(uvm_phase phase);  
	extern function void end_of_elaboration_phase(uvm_phase phase);


endclass

// Function: new
// Definition: class constructor
function apb_test::new(string name = "apb_test", uvm_component parent = null);
	super.new(name, parent);
endfunction

// Function: build_phase
// Definition: standard uvm_phase
function void apb_test::build_phase(uvm_phase phase);
	super.build_phase(phase);
	
	env = apb_env::type_id::create("env", this);
	
	m_apb_master_config = apb_master_config::type_id::create("m_apb_master_config"); 		
		
	uvm_config_db#(apb_master_config)::set(null, "","apb_master_config", m_apb_master_config);
	
	if (!uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", vif)) begin
		`uvm_fatal(get_full_name(), "No virtual interface specified for this test instance")
	end 
endfunction

// Task: run_phase
// Definition: standard uvm_phase	
task apb_test::run_phase(uvm_phase phase);
	apb_matmul_cfg_seq cfg_seq;                 // declare before any statement
	apb_matmul_poll_seq poll_seq;
	super.run_phase(phase);
	phase.raise_objection(this, "matmul test");
	cfg_seq = apb_matmul_cfg_seq::type_id::create("cfg_seq");
	poll_seq = apb_matmul_poll_seq::type_id::create("poll_seq");
	cfg_seq.start(env.master_agent.m_sequencer);
	poll_seq.start(env.master_agent.m_sequencer);
	#100ns;
	phase.drop_objection(this, "matmul test");
endtask	

// Function: end_of_elaboration_phase
// Definition: standard uvm_phase
function void apb_test::end_of_elaboration_phase(uvm_phase phase);
	super.end_of_elaboration_phase(phase);
	uvm_top.print_topology;	// prints the UVM topology
	this.print();			// prints the component
endfunction
`endif
