class matmul_memory extends uvm_object;
    `uvm_object_utils(matmul_memory)

    bit [31:0] mem[*];

    function new(string name = "matmul_memory");
        super.new(name);
    endfunction

    function void write_word(bit [31:0] data, bit[9:0] addr);
        mem[addr] = data;
    endfunction

    function void randomize();
        bit [31:0] value;

        for (int unsigned addr = 0; addr < 1024; addr++) begin
            if (!std::randomize(value))
                `uvm_fatal("MATMUL_MEMORY", "Memory randomization failed")
            mem[addr] = value;
        end
    endfunction
endclass

class matmul_agent extends uvm_agent;
	`uvm_component_utils(matmul_agent)

    import matmul_pkg::*;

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
	endfunction: build_phase

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		
		drvr.seq_item_port.connect(seqr.seq_item_export);
	endfunction: connect_phase
endclass: matmul_agent
