class matmul_agent extends uvm_agent;
	`uvm_component_utils(matmul_agent)

	matmul_sequencer seqr;
	matmul_driver drvr;
    matmul_memory memory;
    matmul_mode_t mode;

	function new(string name, uvm_component parent);
		super.new(name, parent);
	endfunction: new

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);

        if (!uvm_resource_db#(matmul_mode_t)::read_by_name(.scope(get_full_name()), .name("mode"), .val(mode)))
            `uvm_fatal("MATMUL_AGENT", "Could not find agent mode")

        memory = matmul_memory::type_id::create("memory");
		seqr = matmul_sequencer::type_id::create(.name("seqr"), .parent(this));
		drvr = matmul_driver::type_id::create(.name("drvr"), .parent(this));
        drvr.mode = mode;
        drvr.memory = memory;
	`uvm_info("MEM_HANDLE",
	    $sformatf("[%s] memory=%p driver_memory=%p",
            get_full_name(), memory, drvr.memory),
	    UVM_LOW)
	endfunction: build_phase

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		drvr.seq_item_port.connect(seqr.seq_item_export);
	endfunction: connect_phase
endclass: matmul_agent
