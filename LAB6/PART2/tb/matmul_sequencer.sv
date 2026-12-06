class matmul_transaction extends uvm_sequence_item;
	bit [31:0] data;
	bit [9:0] addr;
	bit enable;
    bit dir;

	function new(string name = "");
		super.new(name);
	endfunction: new

	`uvm_object_utils_begin(matmul_transaction)
		`uvm_field_int(data, UVM_ALL_ON)
		`uvm_field_int(addr, UVM_ALL_ON)
		`uvm_field_int(enable, UVM_ALL_ON)
        `uvm_field_int(dir, UVM_ALL_ON)
	`uvm_object_utils_end
endclass: matmul_transaction

class matmul_sequence extends uvm_sequence#(matmul_transaction);
	`uvm_object_utils(matmul_sequence)

    matmul_transaction tr;

	function new(string name = "");
		super.new(name);
	endfunction: new

	task body();
        forever begin
            tr = matmul_transaction::type_id::create("tr",,get_full_name());
            start_item(tr);
            finish_item(tr);
        end
	endtask: body
endclass: matmul_sequence

typedef uvm_sequencer#(matmul_transaction) matmul_sequencer;
