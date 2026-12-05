class matmul_driver extends uvm_driver#(matmul_transaction);
	`uvm_component_utils(matmul_driver)

    import matmul_pkg::*;

	virtual matmul_mem_if vif;
    matmul_memory memory;
    matmul_mode_t mode;

	function new(string name, uvm_component parent);
		super.new(name, parent);
	endfunction: new

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
        memory = matmul_memory::type_id::create("memory");
	    if (!uvm_resource_db#(virtual matmul_mem_if)::read_by_name(.scope(get_full_name()), .name("matmul_mem_if"), .val(vif)))
            `uvm_fatal("MATMUL_DRIVER", "Could not find matmul interface")
	endfunction: build_phase

	task run_phase(uvm_phase phase);
        super.run_phase(phase);
		get_and_drive();
	endtask: run_phase

	task get_and_drive();
        wait(vif.rstn === 1'b1);
		matmul_transaction tr;
		
        forever begin
            @(posedge vif.enable);
            tr = matmul_transaction::type_id::create("tr",,get_full_name());
            seq_item_port.get_next_item(tr);
            if (mode == WRITE) begin
                memory.mem[vif.addr] <= vif.data;
                tr.data <= vif.data;
                tr.addr <= vif.addr;
                tr.dir <= WRITE;
            end
            else begin
                vif.data <= memory.mem[vif.addr]; 
                tr.data <= vif.data;
                tr.addr <= vif.addr;
                tr.dir <= READ;
            end
            seq_item_port.item_done();
        end    
    endtask: get_and_drive
endclass: serialalu_driver
