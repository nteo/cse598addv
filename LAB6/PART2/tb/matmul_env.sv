class matmul_env extends uvm_env;
	`uvm_component_utils(matmul_env)

    import matmul_pkg::*;
    import apb_master_pkg::*;
    `include "apb_env.svh"
    `include "apb_matmul_seq.svh"

    apb_master_agent  master_agent;
	matmul_agent a_top_agent;
    matmul_agent a_bottom_agent;
    matmul_agent b_left_agent;
    matmul_agent b_right_agent;
    matmul_agent c_top_agent;
    matmul_agent c_bottom_agent;
    matmul_mode_t mode;

    virtual apb_if vif;

	function new(string name, uvm_component parent);
		super.new(name, parent);
	endfunction: new

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
        uvm_resource_db#(matmul_mode_t)::set(.scope("uvm_test_top.env.a_top_agent"), .name("mode"), .val(READ));
        uvm_resource_db#(matmul_mode_t)::set(.scope("uvm_test_top.env.a_bottom_agent"), .name("mode"), .val(READ));
        uvm_resource_db#(matmul_mode_t)::set(.scope("uvm_test_top.env.b_left_agent"), .name("mode"), .val(READ));
        uvm_resource_db#(matmul_mode_t)::set(.scope("uvm_test_top.env.b_right_agent"), .name("mode"), .val(READ));
        uvm_resource_db#(matmul_mode_t)::set(.scope("uvm_test_top.env.c_top_agent"), .name("mode"), .val(WRITE));
        uvm_resource_db#(matmul_mode_t)::set(.scope("uvm_test_top.env.c_bottom_agent"), .name("mode"), .val(WRITE));
        if (!uvm_config_db#(virtual apb_if)::get(null, "", "apb_vif", vif))
            `uvm_fatal(get_full_name(), "No virtual interface specified for env")

        master_agent = apb_master_agent::type_id::create("master_agent", this);
        a_top_agent = matmul_agent::type_id::create(.name("a_top_agent"), .parent(this));
        a_bottom_agent = matmul_agent::type_id::create(.name("a_bottom_agent"), .parent(this));
        b_left_agent = matmul_agent::type_id::create(.name("b_left_agent"), .parent(this));
        b_right_agent = matmul_agent::type_id::create(.name("b_right_agent"), .parent(this));
        c_top_agent = matmul_agent::type_id::create(.name("c_top_agent"), .parent(this));
        c_bottom_agent = matmul_agent::type_id::create(.name("c_bottom_agent"), .parent(this));
	endfunction: build_phase
endclass: serialalu_env
