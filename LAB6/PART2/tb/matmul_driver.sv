class matmul_driver extends uvm_driver#(matmul_transaction);
	`uvm_component_utils(matmul_driver)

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
	matmul_transaction tr;

        bit sampled_enable;
        bit [9:0] sampled_addr;
	bit [31:0] sampled_data;

        wait(vif.rstn === 1'b1);
		
        forever begin
            @(posedge vif.clk);

	    sampled_enable = vif.enable;
	    sampled_addr = vif.addr;
	    sampled_data = vif.data;

	    if (sampled_enable === 1'b1) begin
	    tr = matmul_transaction::type_id::create("tr",,get_full_name());
            seq_item_port.get_next_item(tr);
            if (mode == WRITE) begin
		`uvm_info("C_WRITE",
	   	    $sformatf("[%s] enable=%b addr=%0d data=%08h",
	            get_full_name(),
	            sampled_enable,
	            sampled_addr,
	            sampled_data),
		    UVM_NONE)
                tr.data = sampled_data;
                tr.addr = sampled_addr;
                tr.dir = WRITE;
		memory.mem[sampled_addr] = sampled_data;
            end
            else begin
            	`uvm_info("CHECK CONTENTS",
			$sformatf("[%s] addr=0x%0h memory=0x%08h",
		        get_full_name(),
		       	sampled_addr,
	        	memory.mem[sampled_addr]),
  			UVM_MEDIUM)
                tr.data = memory.mem[sampled_addr];
                tr.addr = sampled_addr;
                tr.dir = READ;
                vif.data <= tr.data; 
            end
            `uvm_info("TRANSACTION",
		$sformatf("[%s] addr=0x%0h data=0x%08h mode=%s",
	        get_full_name(),
	       	tr.addr,
	        tr.data,
	        (mode == WRITE) ? "WRITE" : "READ"),
  		UVM_MEDIUM)
            seq_item_port.item_done();
	    end
        end    
    endtask: get_and_drive
endclass: matmul_driver
